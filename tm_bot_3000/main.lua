-- TM Bot 3000: a TMS PLEASE entry on the START menu, directly under
-- FREE STUFF (from the Free Stuff mod) when that mod is enabled and
-- directly above SAVE either way.  Choosing it sets the bag to exactly
-- 99 of every TM in the game and shows a result list with the true
-- count of each, so the player hears what actually happened.
-- Choosing it again is a no-op once everything is at 99.
--
-- The TM set is data-driven: an item is a TM exactly when its item
-- record carries machine = { kind = "TM", number = N }.  That rule
-- finds precisely the fifty Gen 1 TMs (TM01-TM50) in TM number order
-- and can never pick up an HM, whose records say kind = "HM".
--
-- The menu row rides the same sanctioned route as Free Stuff: wrap
-- ui.start_menu.items, call next() first, then place the row by
-- examining the list that comes back.  The wrap carries priority 10
-- (Free Stuff wraps at the default 0), which makes this mod the
-- outermost link of the hook chain no matter which order the two
-- mods load in -- so by the time this callback places its row, FREE
-- STUFF is already in the list whenever that mod is enabled, and the
-- row can anchor directly under it.  With Free Stuff absent the row
-- anchors directly above SAVE instead.
--
-- Counts go through the engine's real bag API (src.inventory.Bag):
-- save.inventory stores one total per item, and 99 is exactly one
-- full stack in the bag order, so each TM takes one slot and all
-- fifty take 50 slots.  That is more than the vanilla 20-slot bag
-- holds, so without Bigger Bag the TMs fill in TM number order until
-- the bag is full and the rest keep whatever they had; the result
-- list reports that honestly with a NOT SET: BAG FULL line.  Bag.add
-- is all-or-nothing per item, so nothing is ever dropped or
-- overwritten, and items outside the TM set are never touched.
local Bag = require("src.inventory.Bag")

local SCREEN = "TmsPlease"
local TARGET = 99

-- The fifty TMs of the loaded dataset, in TM number order.
local function tmList(data)
  local list = {}
  for id, def in pairs(data and data.items or {}) do
    if type(def) == "table" and type(def.machine) == "table"
      and def.machine.kind == "TM" then
      list[#list + 1] = { id = id, number = def.machine.number or 0 }
    end
  end
  table.sort(list, function(a, b)
    if a.number ~= b.number then return a.number < b.number end
    return a.id < b.id
  end)
  return list
end

-- Set each TM to exactly TARGET and build the result rows from the
-- counts the bag actually holds afterwards.
local function topUp(game)
  local save, data = game.save, game.data
  save.inventory = save.inventory or {}
  local rows, allSet = {}, true
  for _, entry in ipairs(tmList(data)) do
    local id = entry.id
    local def = data.items[id]
    local cur = save.inventory[id] or 0
    if cur > TARGET then
      Bag.remove(save, id, cur - TARGET, data)
    elseif cur < TARGET then
      Bag.add(save, id, TARGET - cur, data)
    end
    local now = save.inventory[id] or 0
    if now ~= TARGET then allSet = false end
    rows[#rows + 1] = { label = def.name or id, right = "x" .. now, value = id }
  end
  if not allSet then
    rows[#rows + 1] = { label = "NOT SET: BAG FULL", value = "" }
  end
  return rows
end

return function(mod)
  mod.content.screens:register(SCREEN, {
    new = function(game)
      return mod.ui.ListMenu.new(game, "TMS PLEASE", topUp(game), {
        onChoose = function(_, menu) menu:close() end,
      })
    end,
  })

  mod.hooks:wrap("ui.start_menu.items", function(next, game, items)
    local out = next(game, items)
    if type(out) ~= "table" then return out end
    local row = {
      label = "TMS PLEASE",
      onSelect = function() mod.ui.push(game, SCREEN) end,
    }
    -- Never appear twice, then anchor: directly under FREE STUFF
    -- when that row is in the list, directly above SAVE otherwise.
    mod.ui.removeLabel(out, "TMS PLEASE")
    for i, item in ipairs(out) do
      if item.label == "FREE STUFF" then
        table.insert(out, i + 1, row)
        return out
      end
    end
    return mod.ui.insertBefore(out, "SAVE", row)
  end, 10)
end
