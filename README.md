# XR-Bartending

**Name:** Justin McGarr  
**Student Number:** C23421344
**Class Group:** TU856/4
**Video:** https://youtu.be/LkWu5pgY1g4 (Please excuse the terrible gameplay its so hard using the METAXRSim camera tracking for hands, also keep in note i made it more forgiving with the pouring radius after the recording)

# Description of the project

XR-Bartending is an interactive virtual reality bartending simulator developed in Godot using OpenXR. The player is positioned behind a virtual bar and learns the basics of preparing cocktails through practical interactions with bottles, glasses and bartending equipment.

The player follows recipes displayed on an order board, measures and combines ingredients, and serves the finished drink. The game checks the quantities and ingredients used, provides feedback and awards points for correct orders.

The environment consists of a custom CSG bar, backbar, shelves, room and lighting, alongside imported bottle and glass models. The experience focuses on learning ingredient proportions and the use of common bartending equipment.

# Instructions for use

1. Open the project in OpenXR and connect the MetaXR Sim or Meta Quest to the device
2. Run the bartendings.tscn scene
4. Read the cocktail recipe displayed on the order board.
5. Grab a bottle using the fist/grip interaction and tilt it over the measuring cup, shaker or glass to pour.
6. Use the 50 ml measuring cup to measure ingredients, and you can combine them in the shaker or try pour straight into the glass if you wish, before transferring them to the 250 ml glass.
7. Use the volume labels to check the quantity of liquid in each container.
8. Place the completed cocktail upright on the green serving pad and release the glass.
9. A correct order increases the score and advances to the next recipe. You should also hear a quick success or fail sound effect depending on how you did. An incorrect order provides feedback and allows the player to retry. The glass is emptied after submission.

Bottles have an unlimited supply of liquid. Equipment dropped below the counter or outside the permitted area is returned to its original position. The user can go to the edge of the bar but not past it

## Available recipes

| Cocktail | Ingredients |
|-----------|-----------|
| Gin & Tonic | 50 ml gin, 150 ml tonic |
| Vodka Tonic | 50 ml vodka, 150 ml tonic |
| House Mix (custom game recipe) | 25 ml gin, 25 ml vodka, 150 ml tonic |

## How it works
The bar environment was made mostly with CSG shapes and some boolean operations for the counter, shelves and tools. Materials and lights helped it look decent enough. Hand tracking came from the starter kit and Godot XR Tools handled grabbing bottles and glasses. Collision stuff let things bump around like they should.

Pouring works by checking the tilt angle of a container. Once it goes past a certain point particles show the liquid. A raycast figures out if it lands in another container and volume gets moved over based on time. Each glass tracks how much is inside and what ingredients are mixed in a dictionary. The liquid height updates visually but it is not real fluid sim, just something simple that fits the project.

Recipes sit in dictionaries with amounts needed. When a glass gets placed on the pad the system checks it with some tolerance for small mistakes. Wrong items get flagged and too much extra stuff gets rejected. Score goes up on good orders and feedback shows on a label with sounds for right or wrong. A reset script pulls dropped items back so you do not have to restart everything.


## Testing and limitations
Testing passed quite a few automated checks in headless mode but those did not cover real headset use. The build still needs checking on the actual Quest and some parts like the shaker feel basic. Liquid does not move like real fluid and the tonic can is just a stand in model.

## List of classes/assets in the project
I put together scenes for the bar and bottles using original CSG work mixed with some imported meshes and scripts that were tweaked along the way. Pouring logic, receiver tracking and the order system were built to work together. Equipment recovery and serving pad also came from the same setup. A bunch of models and textures came from Poly Haven and Sketchfab with proper credits kept.

| Class/asset | Source |
|-----------|-----------|
| `table.tscn`, `backbar.tscn`, `BarEnvironment.tscn` | Original project CSG environment, with AI-assisted final integration and collision adjustments |
| `Shaker.tscn`, `measuring_cup].tscn` | Original CSG models, with AI-assisted interaction and liquid-transfer integration |
| `base_bottle.tscn`, `gin_bottle.tscn`, `vodka_bottle.tscn`, `tonic_bottle.tscn`, `glass.tscn` | Project-specific scenes using XR Tools and imported meshes; reusable equipment setup developed with AI assistance |
| `bottle_model.gd`, `model.gd` | AI-assisted mesh alignment scripts |
| `pour.gd` | Project-specific, AI-assisted pouring logic |
| `liquid_receiver.gd` | Project-specific, AI-assisted capacity, ingredient tracking and liquid visuals |
| `order_manager.gd`, `serving_station.tscn` | AI-assisted recipe and serving system |
| `equipment_reset.gd` | AI-assisted equipment recovery system |
| `bartendings.tscn` | Modified from Bryan Duggan's Hands starter kit; integrated with the custom bar and gameplay |
| `hands/`, hand pose detector, hand models and poses | Bryan Duggan's Hands starter kit and bundled dependencies; see included licenses |
| Godot XR Tools | [Bastiaan Olij and contributors](https://github.com/GodotVR/godot-xr-tools) |
| Godot OpenXR Vendors | [Godot XR community](https://github.com/GodotVR/godot_openxr_vendors) |
| CSG Blockout | [CSG Blockout](https://store.godotengine.org/asset/qwqzhanqwq/csg-blockout/) |
| Debug Draw 3D | [Debug Draw 3D](https://github.com/DmitriySalnikov/godot_debug_draw_3d), included with the project |
| Wood, plank, plaster and brick textures | [Poly Haven](https://polyhaven.com/textures), imported material maps |
| Alcohol bottle models | [Low Poly Pack Alcohol Bottles](https://sketchfab.com/3d-models/low-poly-pack-alcohol-bottles-98ffcad6a45c4a71922227bf0005590e) by DaengNu (CC BY 4.0); meshes extracted, resized and adapted |
| Crystal tumbler model | [Crystal Tumbler](https://sketchfab.com/3d-models/crystal-tumbler-2765d5a79b0147559a404d43ebb7a60a) by Dreamkissed (CC BY 4.0); resized for gameplay |
| Mixer can model | [Realistic Soda, Beer Cans Pack (+ Crushed)](https://sketchfab.com/3d-models/realistic-soda-beer-cans-pack-crushed-4e523176ab2e42aa80ced9bfe95e5c64) by My Name Is This (CC BY 4.0); mesh extracted and adapted for tonic |
| Additional glass models (imported, not used in final gameplay) | [Glass Cups Pack](https://sketchfab.com/3d-models/glass-cups-pack-0ca060d25c7b40038571ea8eb1558888) by powers28 (Sketchfab Standard license) |
| Garnish models (imported, not used in final gameplay) | [Lime Slice](https://sketchfab.com/3d-models/lime-slice-basic-low-poly-c3b4225b95374fd89b69358ab29c9986) by akacodes (Sketchfab Standard); [Ice Cube Texture](https://sketchfab.com/3d-models/ice-cube-texture-d558fa87c7f140aa9f7f738bb11ec16e) by dig_exart_TY (CC BY 4.0); [Lemon](https://sketchfab.com/3d-models/lemon-ab2625342f2c43fe8a383f8f9b4917ab) by Zacxophone (Sketchfab Standard) |
| `success.wav`, `retry.wav` | Original procedural audio tones generated with Python through AI assistance; not downloaded assets |

Model credits and license labels above are taken from the imported GLB metadata. Third-party assets and starter-kit code retain their original attribution.

## What I am most proud of in the assignment
It seems like the environment and how the systems connect into one working XR thing turned out better than expected. I constructed the counter and shelves with CSG instead of just dropping in ready assets. The pouring measurement and recipe parts made it feel more like an actual activity.


## What I learned
I learned how to set up reusable scenes with collisions and rigid bodies. OpenXR setup and the simulator were useful during development. Raycasts and particles stood in for pouring without heavy physics. Dictionaries worked fine for tracking ingredients and validating orders. Git helped keep the project from getting too messy over time.
Proposal submitted earlier can go here:
The idea started as an XR bartending simulator where you practice making drinks behind a virtual counter. It was meant to cover basic equipment recognition, measurements and following recipe steps. Godot with OpenXR tools and GDScript were the main pieces along with physics and some particle effects for visuals.
- How to construct reusable 3D scenes using CSG, imported meshes, materials and lighting.
- How to configure an OpenXR project and use the Meta XR Simulator during development.
- How to use collision shapes, rigid bodies, collision layers and masks for interactive objects.
- How to work with inherited scenes, scripts and reusable equipment configurations.
- How raycasts, Area3D nodes and particles can be used to represent pouring without full fluid simulation.
- How to use dictionaries to store ingredient quantities and validate recipes in GDScript.
- How to manage an evolving Godot project using Git and GitHub.


# References

- [Godot Engine documentation](https://docs.godotengine.org/)
- [Godot XR Tools](https://github.com/GodotVR/godot-xr-tools)
- [OpenXR](https://www.khronos.org/openxr/)
- [Bryan Duggan (@skooter500)](https://github.com/skooter500) — Hands starter kit; see `LICENSE.txt`.
- [Meta XR Simulator](https://developers.meta.com/horizon/documentation/native/pc/pc-simulator/)
- [Poly Haven](https://polyhaven.com/)
- [Sketchfab](https://sketchfab.com/) — individual model sources listed above.
- [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)

# What I am most proud of in the assignment

I am most proud of the bar environment and how the different parts of the project come together in a practical XR experience. I constructed the bar counter, shelving and equipment using CSG rather than relying entirely on pre-made environment assets. I also like how the pouring, measurement and recipe systems turn the environment into an interactive learning experience rather than just a static room.

# Proposal submitted earlier can go here:

## Project Idea

The proposed project is an interactive XR bartending simulator developed using Godot. The experience will place the learner behind the counter of a virtual bar, where they will learn the fundamentals of preparing cocktails through practical, hands-on interactions and create some of my and their favourite drinks ! There will most likely be a mix of popular cocktails as well as some of my own favourite beverages

The environment will resemble a traditional bar, with bottles, glasses, bartending equipment, and atmospheric features such as lighting, music, and potentially the user can use the bar's ashtray if they find they need a virtual break :)

## What Will the Learner Learn?

- The experience aims to teach the learner basic bartending skills such as pouring pints or mixing cocktails. By completing the experience, the learner should be able to:
- Identify common bartending equipment and understand its purpose
- Recognise the ingredients required for selected cocktails
- Understand basic measurements and ingredient proportions
- Follow the correct sequence of steps when preparing a cocktail
- Apply their knowledge to prepare any drink they like

## What technologies will I need to use:

- Godot Engine: Main game engine used to develop the XR environment
- OpenXR: Integration with XR headsets and controllers
- Godot XR Tools: Interactions such as grabbing, holding, and releasing bottles, glasses, and bartending equipment
- Godot OpenXR Vendors: Potential support for hand tracking and controller-free interactions
- GDScript: Managing cocktail recipes, user interactions, and learning progression
- Godot Physics: Interactions between physical objects within the bar
- Particles and Tweens: Visual effects for pouring liquids, mixing drinks, and environmental details
- Spatial Audio: Environmental sounds and audio feedback during interactions

