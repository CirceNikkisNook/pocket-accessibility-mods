-- Complete the Pokedex: makes every one of the 151 Kanto Pokemon
-- obtainable in a solo Pokemon Red game, where no player trading exists.
-- Built entirely on the game's own mod system:
--
-- * The four trade evolutions evolve by level instead (Kadabra at 32,
--   Haunter at 35, Graveler at 35, Machoke at 42).
-- * The missing starters and Eevee appear in the wild: Bulbasaur in
--   Viridian Forest, Charmander in Mt. Moon, Eevee on Route 7.
-- * The Blue version exclusives appear where Blue itself puts them, at
--   Blue's levels and close to Blue's rates, sharing each map with the
--   Red species that lives there: the Sandshrew line, the Vulpix line,
--   the Meowth line, the Bellsprout line, Magmar and Pinsir.
-- * Hitmonlee and Hitmonchan spar wild on Victory Road, so the dojo
--   choice in Saffron is no longer permanent.
-- * A fishing hook puts Squirtle on the Old Rod in Route 22's pond, and
--   Omanyte and Kabuto on the Super Rod in the Seafoam Islands and
--   Cerulean Cave, so the unchosen fossil is never lost.
-- * Mew waits on Route 24 as a one-time static encounter, exactly like
--   Mewtwo in Cerulean Cave: talk to it, hear its cry, and battle it at
--   level 7. Win, catch or flee and it is gone; blacking out is the
--   only way to get a second try.
return function(mod)
  ------------------------------------------------------------------
  -- Trade evolutions become level evolutions. The replacement rows
  -- keep the original record shape ({ level = 1, method = "TRADE" })
  -- with the method and level the design calls for.
  ------------------------------------------------------------------
  mod.content.pokemon:patch("KADABRA", { evolutions = {
    { level = 32, method = "LEVEL", species = "ALAKAZAM" },
  } })
  mod.content.pokemon:patch("HAUNTER", { evolutions = {
    { level = 35, method = "LEVEL", species = "GENGAR" },
  } })
  mod.content.pokemon:patch("GRAVELER", { evolutions = {
    { level = 35, method = "LEVEL", species = "GOLEM" },
  } })
  mod.content.pokemon:patch("MACHOKE", { evolutions = {
    { level = 42, method = "LEVEL", species = "MACHAMP" },
  } })

  ------------------------------------------------------------------
  -- Wild encounters. Every table below is the map's own Red table
  -- with a few slots traded to the added species: encounter slots
  -- roll on the game's fixed ten-slot probability buckets, so a
  -- patch keeps ten slots and every Red species that lived on the
  -- map still lives there.
  ------------------------------------------------------------------
  mod.content.encounters:patch("CERULEAN_CAVE_1F", { grass = { rate = 10, slots = {
    { level = 46, species = "GOLBAT" },
    { level = 46, species = "HYPNO" },
    { level = 46, species = "MAGNETON" },
    { level = 49, species = "DODRIO" },
    { level = 49, species = "VENOMOTH" },
    { level = 52, species = "SANDSLASH" },
    { level = 49, species = "KADABRA" },
    { level = 52, species = "PARASECT" },
    { level = 53, species = "RAICHU" },
    { level = 53, species = "DITTO" },
  } } })
  mod.content.encounters:patch("CERULEAN_CAVE_B1F", { grass = { rate = 25, slots = {
    { level = 55, species = "RHYDON" },
    { level = 55, species = "MAROWAK" },
    { level = 55, species = "ELECTRODE" },
    { level = 64, species = "CHANSEY" },
    { level = 64, species = "PARASECT" },
    { level = 64, species = "RAICHU" },
    { level = 57, species = "SANDSLASH" },
    { level = 65, species = "DITTO" },
    { level = 63, species = "DITTO" },
    { level = 67, species = "DITTO" },
  } } })
  mod.content.encounters:patch("MT_MOON_1F", { grass = { rate = 10, slots = {
    { level = 8, species = "ZUBAT" },
    { level = 7, species = "ZUBAT" },
    { level = 9, species = "ZUBAT" },
    { level = 8, species = "GEODUDE" },
    { level = 6, species = "ZUBAT" },
    { level = 10, species = "CHARMANDER" },
    { level = 10, species = "GEODUDE" },
    { level = 8, species = "PARAS" },
    { level = 13, species = "CHARMANDER" },
    { level = 8, species = "CLEFAIRY" },
  } } })
  mod.content.encounters:patch("MT_MOON_B1F", { grass = { rate = 10, slots = {
    { level = 8, species = "ZUBAT" },
    { level = 7, species = "ZUBAT" },
    { level = 7, species = "GEODUDE" },
    { level = 8, species = "GEODUDE" },
    { level = 9, species = "ZUBAT" },
    { level = 10, species = "PARAS" },
    { level = 12, species = "CHARMANDER" },
    { level = 14, species = "CHARMANDER" },
    { level = 9, species = "CLEFAIRY" },
    { level = 9, species = "GEODUDE" },
  } } })
  mod.content.encounters:patch("MT_MOON_B2F", { grass = { rate = 10, slots = {
    { level = 9, species = "ZUBAT" },
    { level = 9, species = "GEODUDE" },
    { level = 10, species = "ZUBAT" },
    { level = 10, species = "GEODUDE" },
    { level = 11, species = "CHARMANDER" },
    { level = 10, species = "PARAS" },
    { level = 12, species = "PARAS" },
    { level = 10, species = "CLEFAIRY" },
    { level = 12, species = "CHARMANDER" },
    { level = 12, species = "CLEFAIRY" },
  } } })
  mod.content.encounters:patch("POKEMON_MANSION_1F", { grass = { rate = 10, slots = {
    { level = 32, species = "KOFFING" },
    { level = 30, species = "KOFFING" },
    { level = 34, species = "PONYTA" },
    { level = 34, species = "VULPIX" },
    { level = 34, species = "GROWLITHE" },
    { level = 32, species = "PONYTA" },
    { level = 30, species = "GRIMER" },
    { level = 28, species = "PONYTA" },
    { level = 37, species = "WEEZING" },
    { level = 39, species = "MUK" },
  } } })
  mod.content.encounters:patch("POKEMON_MANSION_2F", { grass = { rate = 10, slots = {
    { level = 32, species = "GROWLITHE" },
    { level = 34, species = "KOFFING" },
    { level = 32, species = "VULPIX" },
    { level = 30, species = "PONYTA" },
    { level = 30, species = "KOFFING" },
    { level = 32, species = "PONYTA" },
    { level = 30, species = "GRIMER" },
    { level = 28, species = "PONYTA" },
    { level = 39, species = "WEEZING" },
    { level = 37, species = "MUK" },
  } } })
  mod.content.encounters:patch("POKEMON_MANSION_3F", { grass = { rate = 10, slots = {
    { level = 33, species = "VULPIX" },
    { level = 33, species = "GROWLITHE" },
    { level = 35, species = "KOFFING" },
    { level = 32, species = "PONYTA" },
    { level = 34, species = "MAGMAR" },
    { level = 40, species = "WEEZING" },
    { level = 34, species = "GRIMER" },
    { level = 38, species = "WEEZING" },
    { level = 36, species = "PONYTA" },
    { level = 42, species = "MUK" },
  } } })
  mod.content.encounters:patch("POKEMON_MANSION_B1F", { grass = { rate = 10, slots = {
    { level = 33, species = "KOFFING" },
    { level = 31, species = "KOFFING" },
    { level = 35, species = "GROWLITHE" },
    { level = 32, species = "PONYTA" },
    { level = 35, species = "VULPIX" },
    { level = 40, species = "WEEZING" },
    { level = 34, species = "PONYTA" },
    { level = 35, species = "GRIMER" },
    { level = 38, species = "MAGMAR" },
    { level = 42, species = "MUK" },
  } } })
  mod.content.encounters:patch("ROUTE_10", { grass = { rate = 15, slots = {
    { level = 16, species = "VOLTORB" },
    { level = 16, species = "SPEAROW" },
    { level = 14, species = "VOLTORB" },
    { level = 11, species = "SANDSHREW" },
    { level = 13, species = "SPEAROW" },
    { level = 15, species = "SANDSHREW" },
    { level = 17, species = "VOLTORB" },
    { level = 17, species = "SPEAROW" },
    { level = 13, species = "SANDSHREW" },
    { level = 17, species = "EKANS" },
  } } })
  mod.content.encounters:patch("ROUTE_11", { grass = { rate = 15, slots = {
    { level = 14, species = "SANDSHREW" },
    { level = 15, species = "SPEAROW" },
    { level = 12, species = "SANDSHREW" },
    { level = 9, species = "DROWZEE" },
    { level = 13, species = "SPEAROW" },
    { level = 13, species = "DROWZEE" },
    { level = 15, species = "EKANS" },
    { level = 17, species = "SPEAROW" },
    { level = 11, species = "DROWZEE" },
    { level = 15, species = "DROWZEE" },
  } } })
  mod.content.encounters:patch("ROUTE_12", { grass = { rate = 15, slots = {
    { level = 24, species = "ODDISH" },
    { level = 25, species = "PIDGEY" },
    { level = 23, species = "PIDGEY" },
    { level = 24, species = "VENONAT" },
    { level = 22, species = "ODDISH" },
    { level = 26, species = "VENONAT" },
    { level = 26, species = "BELLSPROUT" },
    { level = 27, species = "PIDGEY" },
    { level = 28, species = "GLOOM" },
    { level = 30, species = "WEEPINBELL" },
  } } })
  mod.content.encounters:patch("ROUTE_13", { grass = { rate = 20, slots = {
    { level = 24, species = "ODDISH" },
    { level = 25, species = "PIDGEY" },
    { level = 27, species = "PIDGEY" },
    { level = 24, species = "VENONAT" },
    { level = 22, species = "ODDISH" },
    { level = 26, species = "VENONAT" },
    { level = 26, species = "BELLSPROUT" },
    { level = 25, species = "DITTO" },
    { level = 28, species = "GLOOM" },
    { level = 30, species = "WEEPINBELL" },
  } } })
  mod.content.encounters:patch("ROUTE_14", { grass = { rate = 15, slots = {
    { level = 24, species = "ODDISH" },
    { level = 26, species = "PIDGEY" },
    { level = 23, species = "DITTO" },
    { level = 24, species = "VENONAT" },
    { level = 22, species = "ODDISH" },
    { level = 26, species = "VENONAT" },
    { level = 26, species = "BELLSPROUT" },
    { level = 30, species = "WEEPINBELL" },
    { level = 28, species = "PIDGEOTTO" },
    { level = 30, species = "PIDGEOTTO" },
  } } })
  mod.content.encounters:patch("ROUTE_15", { grass = { rate = 15, slots = {
    { level = 24, species = "ODDISH" },
    { level = 26, species = "DITTO" },
    { level = 23, species = "PIDGEY" },
    { level = 26, species = "VENONAT" },
    { level = 22, species = "ODDISH" },
    { level = 28, species = "VENONAT" },
    { level = 26, species = "BELLSPROUT" },
    { level = 30, species = "WEEPINBELL" },
    { level = 28, species = "PIDGEOTTO" },
    { level = 30, species = "PIDGEOTTO" },
  } } })
  mod.content.encounters:patch("ROUTE_23", { grass = { rate = 10, slots = {
    { level = 26, species = "SANDSHREW" },
    { level = 33, species = "DITTO" },
    { level = 26, species = "SPEAROW" },
    { level = 38, species = "FEAROW" },
    { level = 38, species = "DITTO" },
    { level = 38, species = "FEAROW" },
    { level = 41, species = "ARBOK" },
    { level = 43, species = "DITTO" },
    { level = 41, species = "FEAROW" },
    { level = 43, species = "FEAROW" },
  } } })
  mod.content.encounters:patch("ROUTE_24", { grass = { rate = 25, slots = {
    { level = 7, species = "WEEDLE" },
    { level = 8, species = "KAKUNA" },
    { level = 12, species = "PIDGEY" },
    { level = 12, species = "ODDISH" },
    { level = 13, species = "BELLSPROUT" },
    { level = 10, species = "ABRA" },
    { level = 14, species = "BELLSPROUT" },
    { level = 13, species = "PIDGEY" },
    { level = 8, species = "ABRA" },
    { level = 12, species = "ABRA" },
  } } })
  mod.content.encounters:patch("ROUTE_25", { grass = { rate = 15, slots = {
    { level = 8, species = "WEEDLE" },
    { level = 9, species = "KAKUNA" },
    { level = 13, species = "PIDGEY" },
    { level = 12, species = "ODDISH" },
    { level = 13, species = "BELLSPROUT" },
    { level = 12, species = "ABRA" },
    { level = 14, species = "BELLSPROUT" },
    { level = 10, species = "ABRA" },
    { level = 7, species = "METAPOD" },
    { level = 8, species = "CATERPIE" },
  } } })
  mod.content.encounters:patch("ROUTE_4", { grass = { rate = 20, slots = {
    { level = 10, species = "RATTATA" },
    { level = 10, species = "SPEAROW" },
    { level = 8, species = "RATTATA" },
    { level = 6, species = "SANDSHREW" },
    { level = 8, species = "SPEAROW" },
    { level = 10, species = "SANDSHREW" },
    { level = 12, species = "RATTATA" },
    { level = 12, species = "SPEAROW" },
    { level = 8, species = "SANDSHREW" },
    { level = 12, species = "EKANS" },
  } } })
  mod.content.encounters:patch("ROUTE_5", { grass = { rate = 15, slots = {
    { level = 13, species = "ODDISH" },
    { level = 13, species = "PIDGEY" },
    { level = 15, species = "PIDGEY" },
    { level = 10, species = "MANKEY" },
    { level = 12, species = "MEOWTH" },
    { level = 15, species = "BELLSPROUT" },
    { level = 16, species = "BELLSPROUT" },
    { level = 16, species = "PIDGEY" },
    { level = 14, species = "MEOWTH" },
    { level = 16, species = "MANKEY" },
  } } })
  mod.content.encounters:patch("ROUTE_6", { grass = { rate = 15, slots = {
    { level = 13, species = "ODDISH" },
    { level = 13, species = "PIDGEY" },
    { level = 15, species = "PIDGEY" },
    { level = 10, species = "MANKEY" },
    { level = 12, species = "MEOWTH" },
    { level = 15, species = "BELLSPROUT" },
    { level = 16, species = "BELLSPROUT" },
    { level = 16, species = "PIDGEY" },
    { level = 14, species = "MEOWTH" },
    { level = 16, species = "MANKEY" },
  } } })
  mod.content.encounters:patch("ROUTE_7", { grass = { rate = 15, slots = {
    { level = 19, species = "PIDGEY" },
    { level = 19, species = "ODDISH" },
    { level = 17, species = "MANKEY" },
    { level = 22, species = "BELLSPROUT" },
    { level = 22, species = "PIDGEY" },
    { level = 18, species = "MEOWTH" },
    { level = 18, species = "GROWLITHE" },
    { level = 20, species = "VULPIX" },
    { level = 20, species = "EEVEE" },
    { level = 20, species = "MANKEY" },
  } } })
  mod.content.encounters:patch("ROUTE_8", { grass = { rate = 15, slots = {
    { level = 18, species = "PIDGEY" },
    { level = 18, species = "MANKEY" },
    { level = 17, species = "SANDSHREW" },
    { level = 16, species = "GROWLITHE" },
    { level = 20, species = "PIDGEY" },
    { level = 20, species = "MEOWTH" },
    { level = 19, species = "EKANS" },
    { level = 17, species = "VULPIX" },
    { level = 15, species = "VULPIX" },
    { level = 18, species = "GROWLITHE" },
  } } })
  mod.content.encounters:patch("ROUTE_9", { grass = { rate = 15, slots = {
    { level = 16, species = "RATTATA" },
    { level = 16, species = "SPEAROW" },
    { level = 14, species = "RATTATA" },
    { level = 11, species = "SANDSHREW" },
    { level = 13, species = "SPEAROW" },
    { level = 15, species = "SANDSHREW" },
    { level = 17, species = "RATTATA" },
    { level = 17, species = "SPEAROW" },
    { level = 13, species = "SANDSHREW" },
    { level = 17, species = "EKANS" },
  } } })
  mod.content.encounters:patch("SAFARI_ZONE_CENTER", { grass = { rate = 30, slots = {
    { level = 22, species = "NIDORAN_M" },
    { level = 25, species = "RHYHORN" },
    { level = 22, species = "VENONAT" },
    { level = 24, species = "EXEGGCUTE" },
    { level = 31, species = "NIDORINO" },
    { level = 25, species = "EXEGGCUTE" },
    { level = 31, species = "NIDORINA" },
    { level = 30, species = "PARASECT" },
    { level = 23, species = "PINSIR" },
    { level = 23, species = "CHANSEY" },
  } } })
  mod.content.encounters:patch("VICTORY_ROAD_1F", { grass = { rate = 15, slots = {
    { level = 24, species = "MACHOP" },
    { level = 26, species = "GEODUDE" },
    { level = 22, species = "ZUBAT" },
    { level = 36, species = "ONIX" },
    { level = 39, species = "ONIX" },
    { level = 42, species = "ONIX" },
    { level = 41, species = "HITMONLEE" },
    { level = 41, species = "GOLBAT" },
    { level = 42, species = "HITMONCHAN" },
    { level = 43, species = "MAROWAK" },
  } } })
  mod.content.encounters:patch("VICTORY_ROAD_2F", { grass = { rate = 10, slots = {
    { level = 22, species = "MACHOP" },
    { level = 24, species = "GEODUDE" },
    { level = 26, species = "ZUBAT" },
    { level = 36, species = "ONIX" },
    { level = 39, species = "ONIX" },
    { level = 42, species = "ONIX" },
    { level = 41, species = "HITMONCHAN" },
    { level = 40, species = "HITMONLEE" },
    { level = 40, species = "MAROWAK" },
    { level = 43, species = "GRAVELER" },
  } } })
  mod.content.encounters:patch("VICTORY_ROAD_3F", { grass = { rate = 15, slots = {
    { level = 24, species = "MACHOP" },
    { level = 26, species = "GEODUDE" },
    { level = 22, species = "ZUBAT" },
    { level = 42, species = "ONIX" },
    { level = 40, species = "VENOMOTH" },
    { level = 45, species = "ONIX" },
    { level = 43, species = "HITMONCHAN" },
    { level = 42, species = "HITMONLEE" },
    { level = 42, species = "MACHOKE" },
    { level = 45, species = "MACHOKE" },
  } } })
  mod.content.encounters:patch("VIRIDIAN_FOREST", { grass = { rate = 8, slots = {
    { level = 4, species = "WEEDLE" },
    { level = 5, species = "KAKUNA" },
    { level = 3, species = "WEEDLE" },
    { level = 5, species = "WEEDLE" },
    { level = 4, species = "KAKUNA" },
    { level = 6, species = "KAKUNA" },
    { level = 4, species = "BULBASAUR" },
    { level = 3, species = "CATERPIE" },
    { level = 3, species = "PIKACHU" },
    { level = 6, species = "BULBASAUR" },
  } } })
  ------------------------------------------------------------------
  -- Fishing. The encounter.fishing hook receives the vanilla catch
  -- roll and may replace it. The Old Rod hooks a level 5 Magikarp
  -- everywhere; in Route 22's pond it hooks Squirtle instead. The
  -- Super Rod in the deep Seafoam Islands and in Cerulean Cave's
  -- basement sometimes hooks a fossil come back to life.
  ------------------------------------------------------------------
  local function randInt(a, b)
    if love and love.math and love.math.random then
      return love.math.random(a, b)
    end
    return math.random(a, b)
  end

  local FOSSIL_MAPS = {
    SEAFOAM_ISLANDS_B3F = true,
    SEAFOAM_ISLANDS_B4F = true,
    CERULEAN_CAVE_B1F = true,
  }

  if mod.hooks and mod.hooks.wrap then
    mod.hooks:wrap("encounter.fishing", function(nextFn, rod, mapId, candidates, hookCtx, ...)
      local roll = nextFn(rod, mapId, candidates, hookCtx, ...)
      if type(roll) ~= "table" or type(roll.species) ~= "string" then
        return roll
      end
      if rod == "OLD_ROD" and mapId == "ROUTE_22" then
        return { species = "SQUIRTLE", level = randInt(8, 14) }
      end
      if rod == "SUPER_ROD" and FOSSIL_MAPS[mapId] then
        local r = randInt(1, 100)
        if r <= 25 then
          return { species = "OMANYTE", level = 30 }
        elseif r <= 50 then
          return { species = "KABUTO", level = 30 }
        end
      end
      return roll
    end)
  end

  ------------------------------------------------------------------
  -- Mew on Route 24, a static encounter built the same way as the
  -- game's own Mewtwo: a figure standing in the grass strip west of
  -- Nugget Bridge (the only tall grass on the route), a battle text
  -- that is its cry written out, and a talk script that plays the
  -- cry, shows the text and starts the battle. The static_battle
  -- command sets EVENT_BEAT_MEW on any ending except a blackout and
  -- hides the figure, so the encounter happens exactly once.
  ------------------------------------------------------------------
  mod.content.text:register("_MewBattleText", "Mew!{DONE}")

  mod.content.map_scripts:register("ROUTE_24", {
    talk = {
      TEXT_ROUTE24_MEW = {
        { "check_flag", "EVENT_BEAT_MEW" },
        { "jump_if_true", "beaten" },
        { "play_cry", "MEW", true },
        { "engage_music", "Music_MeetMaleTrainer" },
        { "show_text", "_MewBattleText" },
        { "static_battle", "MEW", 7, "EVENT_BEAT_MEW" },
        { "jump", "end" },
        { "label", "beaten" },
        { "play_cry", "MEW", true },
        { "show_text", "_MewBattleText" },
      },
    },
  })

  mod.content.maps:patch("ROUTE_24", { objects = { __append = {
    {
      index = 9,
      level = 7,
      movement = "STAY",
      name = "ROUTE24_MEW",
      pokemon = "MEW",
      range = "DOWN",
      sprite = "SPRITE_MONSTER",
      text = "TEXT_ROUTE24_MEW",
      x = 4,
      y = 18,
    },
  } } })
end
