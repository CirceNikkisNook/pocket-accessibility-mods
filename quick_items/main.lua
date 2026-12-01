-- Quick Items: bind bag items to Control+number keys and use them
-- from the field without opening the bag.
--
-- In the bag, focus an item and press Control with a number key (0-9):
-- the game says "Quick item 1 set to REPEL" and that key now belongs
-- to that item. Out in the field, with no menu open, pressing the same
-- Control+number uses the item exactly as if you had chosen it in the
-- bag: the game's own item routine runs, so a Repel sprays, an Escape
-- Rope warps, a rod fishes when you face water and refuses with the
-- usual "this isn't the time" message when you don't, and the Bicycle
-- mounts where cycling is allowed and refuses where it isn't.
--
-- Items that need a target work too: a quick Potion opens the party
-- menu to ask which Pokemon, exactly like the bag does, and stones,
-- vitamins, Rare Candy and TMs go through their normal picker, move
-- and evolution flows. Bindings are remembered between sessions
-- (mod.save). Quick use never fires in battle, in a menu, or while a
-- message is showing: the key only acts when the bag is open (to
-- bind) or when you are simply walking around (to use).
--
-- How it works: the input.key hook sees every key press before the
-- game does. Control is tracked from its own press and release. In
-- the bag (the stack top is the bag list, kind "bag"), the focused
-- row's item id is what gets bound. In the field (the stack top is
-- the overworld itself), the bound item runs through the same flow
-- the bag uses: ItemEffects.needsTarget decides whether the party
-- picker opens first (with the TM/HM boot-up text for machines), and
-- ItemEffects.use runs the item, with the result presented the way
-- the bag presents it, mirroring the field branches of BagMenu's own
-- use flow: messages in a text box, consumables removed at the same
-- point the bag removes them, the bicycle gate, the escape rope
-- tilesets, fishing through the overworld, the town map and
-- itemfinder screens, and the picker's heal, learn and evolution
-- sequences.

local ItemEffects = require("src.inventory.ItemEffects")
local Bag = require("src.inventory.Bag")
local TextBox = require("src.render.TextBox")
local romText = require("src.core.RomText")
local Strings = require("src.core.Strings")
local GameVersion = require("src.core.GameVersion")

local function showMessages(game, msgs, onDone, opts)
  if not msgs or #msgs == 0 then
    if onDone then onDone() end
    return
  end
  game.stack:push(TextBox.new(game, table.concat(msgs, "\f"), onDone, opts))
end

local function showUseMessages(game, msgs, onDone, extra)
  local opts = (extra and extra.useJingle)
    and TextBox.soundOpts(game, "Heal_Ailment") or nil
  local after = extra and extra.afterMessages
  if after and #after > 0 then
    showMessages(game, msgs, function()
      showMessages(game, after, onDone)
    end, opts)
  else
    showMessages(game, msgs, onDone, opts)
  end
end

local function say(game, text)
  game.stack:push(TextBox.new(game, text))
end

local function itemName(game, id)
  local def = game.data.items[id]
  return (def and def.name) or id
end

-- the bicycle mount/dismount text, the same way the bag builds it
local function bicycleText(game, on)
  local t = game.data.text
  game.stringBuffer = game.data.items.BICYCLE.name
  local first = on and t._GotOnBicycleText1 or t._GotOffBicycleText1
  local second = on and t._GotOnBicycleText2 or t._GotOffBicycleText2
  return first:gsub("{DONE}$", "") .. "\n" .. second
end

-- Run an item in the field. Mirrors the field (no battle) branches of
-- the bag's own use flow, with or without a chosen target.
local function useOnField(game, id, target, moveIndex, picker)
  local save, data = game.save, game.data
  local result, payload, extra = ItemEffects.use(
    data, save, id, target, nil, moveIndex, game.overworld)

  local function closePicker()
    if picker then picker:close() end
  end
  local function removeUsed()
    Bag.remove(save, id, 1, data)
  end

  if result == "flute_field" then
    require("src.core.Sound").play(data, "Pokeflute")
    showMessages(game, payload)
    return
  end

  if result == "flute_wake_pikachu" then
    require("src.core.Sound").play(data, "Pokeflute")
    showMessages(game, payload, function()
      game.overworld.pikachuPewterSleepScene = nil
    end)
    return
  end

  if result == "flute_wake" then
    local opts = TextBox.soundOpts(game, "Pokeflute",
      { auto = { wait = false, delay = 0, promptFirst = true } })
    showMessages(game, payload, function()
      local ow = game.overworld
      local mod = ow and require("data.scripts.init").get(extra.mapId)
      if ow and mod and mod.snorlaxWake then
        ow.runner:run(mod.snorlaxWake.script, { npc = extra.npc })
      end
    end, opts)
    return
  end

  if result == "bicycle" then
    if save.forcedBike then
      showMessages(game,
        { romText(data, "_CannotGetOffHereText", nil) })
      return
    end
    local ow = game.overworld
    local Music = require("src.core.Music")
    local function bikeAllowed()
      if not ow then return false end
      local br = data.field.bikeRiding
        or { tilesets = { "OVERWORLD", "FOREST", "UNDERGROUND",
                          "SHIP_PORT", "CAVERN" },
             maps = { "ROUTE_23", "INDIGO_PLATEAU" } }
      for _, m in ipairs(br.maps or {}) do
        if ow.map.id == m then return true end
      end
      for _, t in ipairs(br.tilesets or {}) do
        if ow.map.def.tileset == t then return true end
      end
      return false
    end
    if save.onBike then
      save.onBike = false
      Music.playMap(data, ow and ow.map.id, false)
      showMessages(game, { bicycleText(game, false) })
    elseif bikeAllowed() then
      save.onBike = true
      Music.playMap(data, ow.map.id, true)
      showMessages(game, { bicycleText(game, true) })
    else
      showMessages(game,
        { romText(data, "_NoCyclingAllowedHereText", nil) })
    end
    return
  end

  if result == "fish" then
    local ow = game.overworld
    local p = ow and ow.player
    if ow and p then
      ow:goFishing(id)
      return
    end
    showMessages(game,
      { Strings("No good! It's not\neven near water.") })
    return
  end

  if result == "ball" then
    showMessages(game, { romText(data, "_ItemUseNotTimeText",
      nil, save.player.name) })
    return
  end

  if result == "learn" or result == "learnkept" then
    local moveId = payload
    local mdef = data.moves[moveId]
    local function taught()
      local PikachuFollower = require("src.world.PikachuFollower")
      PikachuFollower.modifyHappiness(save, "USEDTMHM", target)
      PikachuFollower.onMoveLearned(save, target, moveId)
    end
    if #target.moves < 4 then
      table.insert(target.moves, { id = moveId, pp = mdef.pp })
      showMessages(game, { romText(data, "_LearnedMove1Text", nil,
        target.nickname or data.pokemon[target.species].name,
        mdef.name) }, closePicker,
        TextBox.soundOpts(game, "Get_Item1"))
      if result == "learn" then removeUsed() end
      taught()
    else
      require("src.ui.Screens").push(game, "MoveLearnMenu",
        target, moveId, function(learned)
          if learned and result == "learn" then removeUsed() end
          if learned then taught() end
          closePicker()
        end)
    end
    return
  end

  if result == "townmap" then
    local ok = pcall(function()
      require("src.ui.Screens").push(game, "TownMap")
    end)
    if not ok then
      showMessages(game,
        { Strings("The TOWN MAP is\nunreadable here.") })
    end
    return
  end

  if result == "itemfinder" then
    local ow = game.overworld
    local t = data.text
    if ow and ow:hasHiddenItemLeft() then
      local Sound = require("src.core.Sound")
      local names = {}
      for _ = 1, 4 do
        names[#names + 1] = "Healing_Machine"
        names[#names + 1] = "Purchase"
      end
      local loop = { game = game, at = 0, src = nil, isOpaque = false }
      function loop:update()
        if self.src then
          local ok, playing = pcall(self.src.isPlaying, self.src)
          if ok and playing then return end
        end
        self.at = self.at + 1
        self.src = Sound.play(data, names[self.at])
        if self.at >= #names then
          game.stack:pop()
          showMessages(game, { t._ItemfinderFoundItemText })
        end
      end
      function loop:draw() end
      game.stack:push(loop)
    else
      showMessages(game, { t._ItemfinderFoundNothingText })
    end
    return
  end

  if result == "escape_rope" then
    local ESCAPE_ROPE_TILESETS = { FOREST = true, CEMETERY = true,
                                   CAVERN = true, FACILITY = true,
                                   INTERIOR = true }
    local ow = game.overworld
    if ow and ESCAPE_ROPE_TILESETS[ow.map.def.tileset]
       and ow.map.id ~= "AGATHAS_ROOM" then
      removeUsed()
      ow:beginTeleportOut()
    else
      showMessages(game, { romText(data, "_ItemUseNotTimeText",
        nil, save.player.name) })
    end
    return
  end

  if result == "kept" then
    showMessages(game, payload, closePicker)
    return
  end

  if result == "consumed" then
    if not target and not picker then
      -- no target: the message plays, then the item is removed
      showUseMessages(game, payload, removeUsed, extra)
      return
    end
    removeUsed()
    if extra and extra.evolveTo then
      local Evolution = require("src.pokemon.Evolution")
      Evolution.evolve(game, target, extra.evolveTo, closePicker,
        "ITEM")
      return
    end
    if extra and extra.leveledTo and target then
      if picker and picker.eraseCursors then picker:eraseCursors() end
      if picker and picker.setMessage then
        picker:setMessage(payload[1])
      end
      showMessages(game, payload, function()
        local StatBox = require("src.battle.BattleState").StatBox
        local statBox
        local function dropStatBox()
          if statBox and game.stack:top() == statBox then
            game.stack:pop()
          end
          statBox = nil
        end
        statBox = StatBox.new(game, target, function()
          local Experience = require("src.battle.Experience")
          local pdef = data.pokemon[target.species]
          local moves = Experience.movesLearnedAt(pdef,
            extra.leveledTo)
          local i = 0
          local function nextStep()
            i = i + 1
            local moveId = moves[i]
            if not moveId then
              local Evolution = require("src.pokemon.Evolution")
              local evoTo, evo = Evolution.pendingFor(game, target,
                { kind = "levelup" })
              if evoTo then
                Evolution.evolve(game, target, evoTo, function()
                  dropStatBox()
                  closePicker()
                end, evo and evo.method)
              else
                dropStatBox()
                closePicker()
              end
              return
            end
            for _, mv in ipairs(target.moves) do
              if mv.id == moveId then return nextStep() end
            end
            local mdef = data.moves[moveId]
            if #target.moves < 4 then
              table.insert(target.moves,
                { id = moveId, pp = mdef.pp })
              require("src.world.PikachuFollower")
                .onMoveLearned(save, target, moveId)
              local name = target.nickname or pdef.name
              showMessages(game, { romText(data,
                "_LearnedMove1Text", nil, name, mdef.name) },
                nextStep, TextBox.soundOpts(game, "Get_Item1"))
            else
              require("src.ui.Screens").push(game, "MoveLearnMenu",
                target, moveId, nextStep)
            end
          end
          nextStep()
        end, true)
        game.stack:push(statBox)
      end, TextBox.soundOpts(game, "Get_Item1"))
      return
    end
    if picker and picker.keepOpen and extra and extra.healedFrom
       and target then
      picker:animateTo(target, extra.healedFrom, function()
        picker:eraseCursors()
        showMessages(game, payload, function()
          closePicker()
        end)
      end)
      return
    end
    if picker and picker.keepOpen and target
       and ItemEffects.isBattleMedicine(id) then
      picker:eraseCursors()
      showMessages(game, payload, function()
        closePicker()
      end)
      return
    end
    showUseMessages(game, payload, closePicker, extra)
    return
  end

  if result == "ppmaxed" then
    local menu = game.stack:top()
    if not (menu and picker and menu.owner == picker and menu.held
            and menu.ask) then
      menu = nil
    end
    showMessages(game, payload, function()
      if menu then menu:ask() else closePicker() end
    end)
    return
  end

  -- a refused TM/HM pick leaves the picker up for another try
  local machineDef = data.items[id]
  if picker and picker.keepOpen and machineDef
     and machineDef.machine then
    showMessages(game, payload)
    return
  end
  -- "failed" and anything else: the payload is the message (usually
  -- Professor Oak telling you this isn't the time or place)
  showMessages(game, payload, closePicker)
end

-- Open the party picker for an item that needs a target, the same way
-- the bag does, then run the item on the chosen Pokemon.
local function pickTargetAndUse(game, id)
  local wantsMove = id == "ETHER" or id == "MAX_ETHER" or id == "PP_UP"
  local def = game.data.items[id]
  local opts = {
    pickOnly = true,
    itemUse = true,
    battle = nil,
    keepOpen = ItemEffects.isBattleMedicine(id) or wantsMove
      or id == "ELIXER" or id == "MAX_ELIXER"
      or ItemEffects.keepsPartyMenuOpen(id)
      or (def and def.machine ~= nil),
    onSwitch = function(mon, picker)
      if not wantsMove then
        useOnField(game, id, mon, nil, picker)
        return
      end
      local prompt = (id == "PP_UP")
        and romText(game.data, "_RaisePPWhichTechniqueText", nil)
        or romText(game.data, "_RestorePPWhichTechniqueText", nil)
      require("src.ui.Screens").push(game, "MoveSelectMenu", mon,
        prompt, function(moveIndex)
          useOnField(game, id, mon, moveIndex, picker)
        end, nil, picker)
    end,
  }
  if def and def.machine then
    opts.tmhm = { move = def.machine.move, kind = def.machine.kind }
  elseif ItemEffects.isStone(id) then
    opts.evoStone = id
  end
  require("src.ui.Screens").push(game, "PartyMenu", opts)
end

-- Use a bound item from the field, starting where the bag starts:
-- target items go through their picker first.
local function quickUse(game, id)
  local save, data = game.save, game.data
  local def = data.items[id]

  if ItemEffects.needsTarget(id, def, data)
     and not ItemEffects.isBall(id) then
    -- TMs/HMs boot up and announce their move before the picker
    if def and def.machine then
      local moveDef = data.moves[def.machine.move]
      local moveName = moveDef and moveDef.name or def.machine.move
      local booted = def.machine.kind == "HM"
        and romText(data, "_BootedUpHMText", nil)
        or romText(data, "_BootedUpTMText", nil)
      showMessages(game, { booted,
        romText(data, "_TeachMachineMoveText", nil,
          moveName, moveName) },
        nil, { choice = function(yes)
          if yes then pickTargetAndUse(game, id) end
        end })
      return
    end
    if #save.party == 0 and ItemEffects.usesMedicineMenu(id) then
      local t = data.text
      showMessages(game, { GameVersion.isYellow()
        and t._DontHavePokemonText
        or t["ItemUseMedicine.emptyPartyText"] })
      return
    end
    pickTargetAndUse(game, id)
    return
  end

  useOnField(game, id, nil, nil, nil)
end

return function(mod)
  if type(mod.save) ~= "table" then mod.save = {} end
  mod.save.quickItems = mod.save.quickItems or {}
  local bindings = mod.save.quickItems
  local ctrlDown = false

  mod.hooks:wrap("input.key", function(next, game, ev)
    local key = ev.key
    if key == "lctrl" or key == "rctrl" then
      ctrlDown = (ev.phase == "pressed")
      return next(game, ev)
    end

    local digit = key and (key:match("^%d$") or key:match("^kp(%d)$"))
    if ev.phase ~= "pressed" or not ctrlDown or not digit then
      return next(game, ev)
    end

    local stack = game.stack
    local top = stack and stack:top()
    if not top then return next(game, ev) end

    -- in the bag: bind the focused item to this key
    if top.kind == "bag" then
      local row = top.items and top.items[top.index]
      if row and row.value and not row.cancel then
        bindings[digit] = row.value
        say(game, ("Quick item %s set to %s.")
          :format(digit, itemName(game, row.value)))
      else
        say(game, "That row cannot be set as a quick item.")
      end
      return -- swallow the keypress
    end

    -- walking around: use the bound item
    if game.overworld and top == game.overworld then
      local id = bindings[digit]
      if not id then
        say(game, ("Quick item %s is not set."):format(digit))
      elseif (game.save.inventory[id] or 0) <= 0 then
        say(game, ("You have no %s left.")
          :format(itemName(game, id)))
      else
        quickUse(game, id)
      end
      return -- swallow the keypress
    end

    -- anywhere else (battle, menus, messages): not ours
    return next(game, ev)
  end)
end
