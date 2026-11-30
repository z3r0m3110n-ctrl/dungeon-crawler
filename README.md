# Dungeon Crawler RPG

Welcome to my first game! This is work-in-progress dungeon crawler RPG built with the Godot Engine. This project is an opportunity to develop my skills in game development, programming, pixel art, animation, and level design while gradually building a functional 2D dungeon crawler RPG. 

Thanks for checking out the project. More updates will follow as development continues. Your feedback is always appreciated!

<img width="1124" height="619" alt="dungeonCrawlerMainWk4" src="https://github.com/user-attachments/assets/ee2c5518-ec58-4ec6-9224-15eecc663ec4" />




## Download and Play

A Windows build of the Dungeon Crawler RPG is available for download.

- Go to the [Latest Release](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/latest) page.
- Download the Windows .exe file from the release assets.
- Run the executable to start the game.

Note: This is an early prototype. Some features are still under development

### Controls

| Key | Action |
|---|---|
| Arrow Keys | Move the player |
| Z | Attack |
| B | Block with the shield|
| I | Opens/closes the inventory |
| Mouse | Hover over objects to see their names; click items in the world to pick them up; drag items in the inventory to equip them |


### Releases
- [Initial Release](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.1.0): Established the foundation of the game, including player movement, idle and walking animations, a state machine, custom terrain, and collision detection.
- [Combat & Exploration Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.2.0): Introduced player attacks, basic combat mechanics, destructible barrels, sound effects, improved animations and collision, expanded environments, and camera and player movement boundaries.
- [An New Enemy: The Shade](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.3.0): Introduced the first enemy, the Shade, featuring custom-designed sprites, idle and walking animations, and basic AI. The Shade can wander around the environment, detect and chase the player, and switch between wandering, chasing, and attacking states. Added enemy health, hit particle effects, and new sound effects, including a hissing sound when the Shade encounters the player. Also added a sound effect for destroying barrels.
- [Survival & World Expansion Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.4.0): The player has lost its immortality with the implementation of a health system, including a health bar with custom animation effects, damage incurred from enemies, and death animation features. The world has been expanded with a forest environment, improved terrain and collision detection.
- [Survival & World Expansion Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.5.0): Introduced health potions and damage-boosting power-ups, which can randomly drop from destructible barrels. Added new collectible weapons, including a glaive, alongside the short sword. Introduced a new inventory system, allowing players to collect items by clicking on them in the environment and open their inventory using the I key.
- [Weapons, Armor, Blocking & Enchantments Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.6.0): Added weapon stats that change the damage you deal, new weapons, and an armor system that reduces incoming damage by a percentage. The player can now block with the shield using the B key, with a cooldown to keep blocking balanced. Introduced the first magical enchantment, fire, which adds extra damage and burning particle effects. Item tooltips now show damage and enchantments, with enchanted items having unique names.

<img width="860" height="428" alt="Screenshot 2026-11-22 191522" src="https://github.com/user-attachments/assets/1e817252-d1e6-490b-ac40-7e4649ac465e" />


## Current Status

The current version includes:
- Player movement and idle/walking animations.
- Shield blocking (B key) with a cooldown.
- Basic combat and attack detection.
- A player state machine, including idle, walking, attacking, blocking, and death states.
- The Shade enemy with wandering, chasing, and attacking AI behavior.
- Enemy detection and pursuit behavior.
- Variable enemy health.
- Enemy hit particle effects.
- Destructible environmental objects.
- Sound effects for combat, power up, and environmental interactions.
- An expanded environment for exploration, requiring the player to navigate around obstacles.
- Basic camera and player movement boundaries.
- A player health system.
- Death animation and custom game over sequence.
- A preliminary inventory system, which allows the player to add items.
- Health potions that restore player health, as well as damage-boosting power-ups that increase weapon damage.
- Interactive item labels displayed when hovering over objects.
- An inventory system that opens and closes using the I key.
- Item collection through clicking on objects in the environment.
- Multiple weapons, each with its own name, look, and damage stats.
- Equippable weapons and armor, with dedicated equipment slots in the inventory.
- An armor system that reduces the damage the player takes.
- Item enchantments, starting with the fire weapon enchantment.
- Inventory tooltips showing item damage, enchantments, and enchantment-based item names.

Please see the release notes for more details.

<img width="1147" height="636" alt="Screenshot 2026-11-22 191535" src="https://github.com/user-attachments/assets/8eaa940c-e31c-4973-95a5-cf814d4453df" />



## Built With
- Godot Engine — Game engine used for development.
- GIMP — Used to create custom terrain textures.
- Blender — Used to create the 3D model for the [Shade enemy] (https://lapse.hackclub.com/timelapse/81Ign89WztEN) and prepare its sprite artwork.
- itch.io — Source of open-source sprites, tile maps, sound effects, and fonts.
- GDScript — Used to implement movement and animation state management.

<img width="555" height="548" alt="Screenshot 2026-11-03 232149" src="https://github.com/user-attachments/assets/8d567035-bafc-4f9b-834b-c47ec7ca41d9" />


<!--<img width="512" height="256" alt="grassTileset" src="https://github.com/user-attachments/assets/bcd10f96-2dbd-46d9-a8e8-8c8f23c81e88" />-->
<img width="257" height="292" alt="Screenshot 2026-11-14 230019" src="https://github.com/user-attachments/assets/5bc96ae0-5cdb-4723-aab8-c86cd9ce5770" />
