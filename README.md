# Pocket Accessibility Mods

A collection of mods for [Pocket Accessibility](https://github.com/Lethal-Lawnmower/pocket-accessibility), the project that makes the Pokemon games playable with a screen reader. These mods were made by a blind player, for players.

Built for Pocket Accessibility version 0.0.4. Every mod here has been tested with Pokemon Red. They have not been tested with Blue, Yellow, or the later generation games yet.

## The mods

**Bigger Bag** — Raises your item bag from 20 slots to 999 slots.

**Charizard Can Fly** — Lets Charizard learn HM02 Fly in Pokemon Red, fixing the original game's oversight. Pokemon Yellow already allows it; Red never did. Charizard's other TM and HM moves are unchanged.

**Complete the Pokedex** — Makes all 151 Kanto Pokemon obtainable in a solo Pokemon Red game, with no trading. The missing starters and Eevee appear in the wild, the Blue version exclusives appear where Blue puts them, Kadabra, Haunter, Graveler, and Machoke evolve by leveling up, the fossils and Squirtle come from fishing, Hitmonlee and Hitmonchan spar on Victory Road, and Mew waits on Route 24 as a one-time encounter, like the legendary birds.

**Fly Means Fly!** — Every Pokemon that is at least part Flying type can learn HM02 Fly. If it has wings (or is a flying dragon, bat, or butterfly), it can fly.

**Free Stuff** — Adds a FREE STUFF option to the Start menu. Choosing it sets your bag to 99 each of Rare Candy, Full Restore, Max Revive, Max Repel, Escape Rope, Max Elixir, PP Up, HP Up, Protein, Iron, Carbos, Calcium, and Master Ball. It sets the count rather than adding to it, and nothing else in your bag is touched.

**Safari Extra Time Accommodation** — Raises the Safari Zone step limit from 500 steps to 5,000 steps per game. The 500-step budget assumes sighted navigation; a blind player spends steps orienting, exploring and backtracking. The fee and the 30 Safari Balls are unchanged, so a game ends when the balls run out or the steps finally do.

**TM Bot 3000** — Adds a TMS PLEASE option to the Start menu, under Free Stuff. Choosing it sets your bag to 99 copies of every TM in the game, TM01 through TM50. HMs are not included. All fifty TMs take 50 bag slots, so pair it with Bigger Bag, or the bot fills your bag in TM number order and reports the rest as not set.

**Quick Items** — Bind any bag item to a Control+number key and use it from the field without opening the bag. Focus an item in the bag and press Control with a number key (0-9) to bind it; out in the field, the same key uses the item exactly as if you had chosen it in the bag, refusal messages included. Items that need a target, like Potions, Revives and Rare Candies, open the party menu to ask which Pokemon. Bindings are remembered between sessions.

## How to install

1. Download this repository (the green Code button, then Download ZIP) and extract it, or download a single mod's folder.
2. Copy the mod folder you want (for example, bigger_bag) into your Pocket Accessibility mods folder, which is %APPDATA%\LOVE\pokemon-love2d\mods on Windows. The folder must sit directly inside the mods folder, so you end up with %APPDATA%\LOVE\pokemon-love2d\mods\bigger_bag\manifest.json and main.lua.
3. Fully close the game and start it again.
4. Each mod can be switched on or off for each game in the game's Mod Manager. Changes apply when the game restarts.

To remove a mod, switch it off in the Mod Manager or delete its folder from the mods folder.

## Notes

- Anything already caught, evolved, or learned while a mod was on stays that way when the mod is switched off.
- These mods are free. Pocket Accessibility itself is a separate project by its own developer, linked above; please credit him for the game that makes all of this possible.
