-- Fly Means Fly!: if a Pokemon is at least part Flying type, it can
-- learn HM02 Fly. Vanilla Red leaves a whole class of Flying types
-- oddly grounded (Charizard is the famous case, but Butterfree, Zubat,
-- Golbat, Scyther, Gyarados and Dragonite are missing Fly too). Rather
-- than patch one species, this fixes the rule itself.
--
-- The mod is data-driven and names no species at all: at load it walks
-- every species in the game's own data through the mod system's
-- pokemon registry, reads each species' types, and for every species
-- whose types include Flying and whose TM/HM list lacks FLY, it
-- patches the list to the identical list plus FLY appended. Species
-- that already learn Fly are left untouched, nothing that is not a
-- Flying type changes, and no list can gain FLY twice.
return function(mod)
  local pokemon = mod.content.pokemon
  for id, def in pokemon:each() do
    if type(def) == "table" and type(def.types) == "table" then
      local flying = false
      for _, t in ipairs(def.types) do
        if t == "FLYING" then flying = true break end
      end
      if flying then
        local tmhm = def.tmhm or {}
        local knows = false
        for _, move in ipairs(tmhm) do
          if move == "FLY" then knows = true break end
        end
        if not knows then
          local patched = {}
          for i, move in ipairs(tmhm) do patched[i] = move end
          patched[#patched + 1] = "FLY"
          pokemon:patch(id, { tmhm = patched })
        end
      end
    end
  end
end
