-- Free Stuff: a FREE STUFF entry on the START menu.  Choosing it sets
-- the bag to exactly 99 of thirteen staple items and shows a result
-- list with the true count of each, so the player hears what actually
-- happened.  Choosing it again is a no-op once everything is at 99.
--
-- The menu row rides the same sanctioned route as the gallery DexNav:
-- wrap ui.start_menu.items, call next() first, then insert the row
-- before SAVE; the row pushes a screen registered in content.screens.
--
-- Counts go through the engine's real bag API (src.inventory.Bag):
-- save.inventory stores one total per item, and 99 is exactly one
-- full stack in the bag order, so the thirteen items take 13 slots
-- between them and fit in the vanilla 20-slot bag with room to
-- spare -- no Bigger Bag needed.  Bag.add is all-or-nothing per
-- item, so if the bag is somehow full an item keeps exactly what it
-- had -- nothing is ever dropped or overwritten, and items outside
-- this list are never touched.
local Bag = require("src.inventory.Bag")

local SCREEN = "FreeStuff"
local TARGET = 99

-- The list, in the order it fills.  MAX_ELIXER is the game's own
-- spelling of the all-PP restore.
local ITEMS = {
  "RARE_CANDY", "FULL_RESTORE", "MAX_REVIVE", "MAX_REPEL", "ESCAPE_ROPE",
  "MAX_ELIXER", "PP_UP", "HP_UP", "PROTEIN", "IRON", "CARBOS", "CALCIUM",
  "MASTER_BALL",
}

-- Set each listed item to exactly TARGET and build the result rows
-- from the counts the bag actually holds afterwards.
local function topUp(game)
  local save, data = game.save, game.data
  save.inventory = save.inventory or {}
  local rows, allSet = {}, true
  for _, id in ipairs(ITEMS) do
    local def = data.items and data.items[id]
    if def then
      local cur = save.inventory[id] or 0
      if cur > TARGET then
        Bag.remove(save, id, cur - TARGET, data)
      elseif cur < TARGET then
        Bag.add(save, id, TARGET - cur, data)
      end
      local now = save.inventory[id] or 0
      if now ~= TARGET then allSet = false end
      rows[#rows + 1] = { label = def.name or id, right = "x" .. now, value = id }
    else
      allSet = false
      rows[#rows + 1] = { label = id, right = "x0", value = id }
    end
  end
  if not allSet then
    rows[#rows + 1] = { label = "NOT SET: BAG FULL", value = "" }
  end
  return rows
end

return function(mod)
  mod.content.screens:register(SCREEN, {
    new = function(game)
      return mod.ui.ListMenu.new(game, "FREE STUFF", topUp(game), {
        onChoose = function(_, menu) menu:close() end,
      })
    end,
  })

  mod.hooks:wrap("ui.start_menu.items", function(next, game, items)
    local out = next(game, items)
    if type(out) ~= "table" then return out end
    return mod.ui.insertBefore(out, "SAVE", {
      label = "FREE STUFF",
      onSelect = function() mod.ui.push(game, SCREEN) end,
    })
  end)
end
