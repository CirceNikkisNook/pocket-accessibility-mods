-- Bigger Bag: raises the bag from 20 slots to 999 through the game's own
-- mod system. Bag.capacity in src/inventory/Bag.lua reads
-- Data.constants.bagSize, and this patches that one number.
return function(mod)
  mod.content.constants:patch("bagSize", 999)
end
