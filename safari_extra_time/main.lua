-- Safari Extra Time Accommodation: a Safari Zone game in Pokemon Red
-- starts with 500 usable steps. That budget quietly assumes sighted
-- navigation: a blind player spends steps orienting, checking what is
-- around them, taking wrong turns and backtracking, and the trip to
-- the Secret House crosses most of the zone. This mod raises a fresh
-- game's step counter to 5,000 so the time pressure is reasonable.
-- Nothing else changes: the 500 pokedollar fee, the 30 Safari Balls,
-- and running out of balls ending the game all work exactly as before.
--
-- How it works: the entrance script starts a game by writing
-- save.safari = { balls = 30, steps = 502 } (the counter reads 500 on
-- arrival because the two auto-walk steps through the gate are charged
-- against it), and the engine then counts steps down, one per step, on
-- the nine interior Safari maps. The mod listens for map entries and
-- steps, and the first time it sees a fresh safari game (a safari
-- table it has not already raised, still at its starting count) it
-- raises that game's counter to 5,000. It remembers the exact table
-- it raised, so walking between areas, saving and reloading mid game,
-- or counting back down through 500 later in the same game never
-- raises it twice. When the game ends and save.safari clears, the mod
-- forgets, so the next paid game is raised again.

local RAISED_STEPS = 5000
-- A fresh game starts at 502 in the script (500 usable). Anything at
-- or below that has not been raised yet; anything above it either was
-- raised by this mod or is a reloaded game already in progress.
local FRESH_MAX = 502

return function(mod)
  local raisedFor = nil

  local function check()
    local game = mod.game
    local save = game and game.save
    local safari = save and save.safari
    if not safari then
      raisedFor = nil
      return
    end
    if raisedFor ~= safari and (safari.steps or 0) <= FRESH_MAX then
      safari.steps = RAISED_STEPS
      raisedFor = safari
    end
  end

  mod.events:on("map.entered", check)
  mod.events:on("world.stepped", check)
  mod.events:on("save.loaded", check)
end
