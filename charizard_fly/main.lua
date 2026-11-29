-- Charizard Can Fly: in Pokemon Red and Blue, Charizard cannot learn
-- HM02 Fly, an original-game oversight that Yellow fixed. The game's own
-- mod system can patch a species' TM/HM list, so this sets Charizard's
-- list to the identical list plus FLY, placed between CUT and STRENGTH
-- where the HM moves sit. Nothing else about Charizard changes.
return function(mod)
  mod.content.pokemon:patch("CHARIZARD", { tmhm = {
    "MEGA_PUNCH", "SWORDS_DANCE", "MEGA_KICK", "TOXIC", "BODY_SLAM",
    "TAKE_DOWN", "DOUBLE_EDGE", "HYPER_BEAM", "SUBMISSION", "COUNTER",
    "SEISMIC_TOSS", "RAGE", "DRAGON_RAGE", "EARTHQUAKE", "FISSURE",
    "DIG", "MIMIC", "DOUBLE_TEAM", "REFLECT", "BIDE", "FIRE_BLAST",
    "SWIFT", "SKULL_BASH", "REST", "SUBSTITUTE", "CUT", "FLY",
    "STRENGTH",
  } })
end
