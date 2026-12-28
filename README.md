# Dungeon Crawler RPG

Welcome to my first game! This is work-in-progress dungeon crawler RPG built with the Godot Engine. This project is an opportunity to develop my skills in game development, programming, pixel art, animation, and level design while gradually building a functional 2D dungeon crawler RPG. 

Thanks for checking out the project. More updates will follow as development continues. Your feedback is always appreciated!
<img width="1124" height="619" alt="week9" src="https://github.com/user-attachments/assets/30742565-b85d-4c7d-bcad-9cf2cda8b01b" />

<!-- <img width="1124" height="619" alt="dungeonCrawlerMainWk4" src="https://github.com/user-attachments/assets/ee2c5518-ec58-4ec6-9224-15eecc663ec4" />-->




## Download and Play

A Windows build of the Dungeon Crawler RPG is available for download.

- Go to the [Latest Release](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/latest) page.
- Download the Windows .exe file from the release assets.
- Run the executable to start the game.

Note: This is an early prototype. Some features are still under development

### Controls

| Key | Action |
|---|---|
| Arrow Keys or W/A/S/D | Move the player |
| Z | Attack |
| B | Block with the shield|
| I | Opens/closes the inventory |
| Mouse | Hover over objects to see their names; click items in the world to pick them up; drag items in the inventory to equip them |
|Shift + Click | Drop an item from the inventory back into the world |


### Releases
- [v0.1.0 - Initial Release](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.1.0): Established the foundation of the game, including player movement, idle and walking animations, a state machine, custom terrain, and collision detection.
- [v0.2.0 - Combat & Exploration Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.2.0): Introduced player attacks, basic combat mechanics, destructible barrels, sound effects, improved animations and collision, expanded environments, and camera and player movement boundaries.
- [v0.3.0 - An New Enemy: The Shade](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.3.0): Introduced the first enemy, the Shade, featuring custom-designed sprites, idle and walking animations, and basic AI. The Shade can wander around the environment, detect and chase the player, and switch between wandering, chasing, and attacking states. Added enemy health, hit particle effects, and new sound effects, including a hissing sound when the Shade encounters the player. Also added a sound effect for destroying barrels.
- [v0.4.0 - Survival & World Expansion Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.4.0): The player has lost its immortality with the implementation of a health system, including a health bar with custom animation effects, damage incurred from enemies, and death animation features. The world has been expanded with a forest environment, improved terrain and collision detection.
- [v0.5.0 - Inventory, Weapons & Power-Ups Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.5.0): Introduced health potions and damage-boosting power-ups, which can randomly drop from destructible barrels. Added new collectible weapons, including a glaive, alongside the short sword. Introduced a new inventory system, allowing players to collect items by clicking on them in the environment and open their inventory using the I key.
- [v0.6.0 - Weapons, Armor, Blocking & Enchantments Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.6.0): Added weapon stats that change the damage you deal, new weapons, and an armor system that reduces incoming damage by a percentage. The player can now block with the shield using the B key, with a cooldown to keep blocking balanced. Introduced the first magical enchantment, fire, which adds extra damage and burning particle effects. Item tooltips now show damage and enchantments, with enchanted items having unique names.
- [v0.7.0 - Weapons, Armor, Blocking & Enchantments Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.7.0): The inventory now checks whether it is full, leaving items in the world and showing a fading on-screen message when there is no room. Items can be dropped from the inventory with Shift+click and reappear in the world in front of the player. Added the absorb life and ice weapon enchantments, with new particle effects, plus four new armor types: brigandine, chainmail, plate armor, and scalemail. Shades now fade out when defeated, and equipping a weapon plays a sound effect.
- [v0.8.0 - The Enemies Resist](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.8.0): Introduced a second enemy: The Orc, with its own animations, movments, and sounds. Enemies can now have their own unique resistances and weaknesses to weapon enchantments. Added WASD as an alternative to the arrow keys.
- [v0.9.0 - Levelling, Loot & Armor Enchantments Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.9.0): A levelling system advances the player as they kill more monsters. Defeating enemies and destroying barrels earns XP, shown on a new XP bar, and levelling up increases your health and damage. Enemies now drop loot based on your level. Introduced the first armor enchantments, fire resistance and thorns.
- [v0.10.0 - Skill Tree Update](https://github.com/z3r0m3110n-ctrl/dungeon-crawler/releases/tag/v0.10.0): Added a skill tree for a warrior character. Levelling up now gives you a skill to choose, using a new Level Up button that pauses the game and opens the tree. The first two skills are Rend, which adds bonus damage and a blood effect, and Cleave, which widens your attack area.
  
<!--<img width="860" height="428" alt="Screenshot 2026-11-22 191522" src="https://github.com/user-attachments/assets/1e817252-d1e6-490b-ac40-7e4649ac465e" />--><img width="1150" height="644" alt="Screenshot 2026-12-27 192956" src="https://github.com/user-attachments/assets/9e4d0747-856e-4808-8b89-3b3237bac4ce" />



## Current Status

The current version includes:
- Player movement, attacking, and blocking.
- A player health system, with a health bar and a game over sequence.
- A levelling system, with XP earned from defeating enemies, an XP bar, and increased health as you level up.
- A warrior skill tree, where you spend a skill point each level on new abilities.
- Two enemies, the Shade and the Orc, with wandering, player chasing, and attacking AI behavior.
- Level-based loot drops from enemies.
- Enemy resistances and weaknesses to weapon enchantments.
- Destructible environmental objects.
- Sound, animation, and particle effects.
- An expanded game environment for exploration.
- Health potions that restore player health, as well as damage-boosting power-ups that increase weapon damage.
- An inventory system where you can collect, equip, and drop items.
- Multiple equippable weapons, each with its own name, look, and damage stats.
- Several equippable armor types, including brigandine, chainmail, plate armor, and scalemail, which reduce the damage the player takes.
- Item enchantments, including the fire, absorb life, and ice weapon enchantments, and the fire resistance and thorns armor enchantments.

Please see the release notes for more details.

<img width="1138" height="637" alt="Screenshot 2026-12-03 130237" src="https://github.com/user-attachments/assets/f5ab83e9-d640-4575-93fb-5e4a752bc849" />




## Built With
- Godot Engine — Game engine used for development.
- GIMP — Used to create custom terrain textures.
- Blender — Used to create the 3D model for the [Shade enemy] (https://lapse.hackclub.com/timelapse/81Ign89WztEN) and prepare its sprite artwork.
- itch.io — Source of open-source sprites, tile maps, sound effects, and fonts.
- GDScript — Used to implement movement and animation state management.

<img width="555" height="548" alt="Screenshot 2026-11-03 232149" src="https://github.com/user-attachments/assets/8d567035-bafc-4f9b-834b-c47ec7ca41d9" />

<br>
<!--<img width="512" height="256" alt="grassTileset" src="https://github.com/user-attachments/assets/bcd10f96-2dbd-46d9-a8e8-8c8f23c81e88" />-->
<img width="257" height="268" alt="Screenshot 2026-11-14 230019 - Copy" src="https://github.com/user-attachments/assets/d014fd47-c53c-4ea4-b814-02c8a2a633b8" />

<!--<img width="265" height="268" alt="Screenshot 2026-12-13 193330" src="https://github.com/user-attachments/assets/b6910666-9ac3-4fed-b10f-812e320122fa" />-->
<img width="265" height="268" alt="Screenshot 2026-12-20 194627 - Copy" src="https://github.com/user-attachments/assets/199494cf-f125-4f1a-a2eb-51282b02e8f2" />

