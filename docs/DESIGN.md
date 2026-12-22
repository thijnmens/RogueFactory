# Rogue Factory: game design document

This is the single source of truth for what Rogue Factory is. Everyone who works on the game, human or
agent, reads it before starting and checks their work against it before calling it done.
How to do that is in [Checking your work](#checking-your-work).

## How to read this document

Every requirement has an ID that never changes, for example `BUG-07`, and three labels:

- **Status**
  - **D** (decided): Thijn asked for it or explicitly agreed to it. Do not deviate.
  - **P** (proposed): it was suggested to fill a gap and Thijn hasn't confirmed it. Build it this way, and expect it to change.
- **Check**: how to prove that it works.
  - **T**: an automated GUT test in `test/unit/`.
  - **V**: a visual check. Run the game, take a screenshot and compare.
  - **F**: a feel check. Only a person playing the game can judge it.
- **From**: the [milestone](#milestones) that first needs it. Until then, leave it out, but don't build anything that blocks it.

Numbers marked *(tune)* are starting values for playtesting. They are listed under [Starting values](#starting-values).

## The game in short

Rogue Factory is a **first-person, single-player roguelike factory builder**. You crash-land on an alien
planet full of hostile bugs. You build a small, chaotic factory that feeds your defenses and produces parts for
a new ship, and you escape before the waves overrun you. Or you stay, and see how long you last.

**The core tension is priorities.** The same parts pay for machines, defenses and the ship. If you expand, you
have more ground to defend. If you only defend, the waves outgrow you.

### Goals

- Every minute asks for a choice between expanding, defending and escaping.
- Runs differ because of the research options you are offered and the ones you pick.
- Fighting by hand is dangerous and fun, with fast movement.
- The factory is visibly chaotic, and you can still read it.

### Anti-goals: the game has failed if...

- players spend long stretches planning and optimizing a factory, as in Factorio. **The factory serves the fight.**
- turtling is a safe strategy.
- picking the right research options guarantees a quick escape.
- new technology forces players to tear down and replan what they built.
- one "correct" weapon is required to counter a common enemy.

### Not part of the game

Co-op or multiplayer (P), permanent power upgrades between runs (P), underground belts (D), and an enemy type that hunts
the player (D).

## A run from start to finish

| Time | Transport | Focus | Threat |
|---|---|---|---|
| 0 to 3 min | Hands, first belts | Take power from the wreck, build an ammo line, place turrets | None yet |
| 3 to 10 min | Belts | Automate parts, build more machines and defenses | Timed waves, scouts from wave 3 |
| 10 to 20 min | Drones, trains | Expand to richer ore, add drones | Growing, adapting waves |
| 20 to 30 min | Bus | Build the ship and leave | **Last stand:** waves plus constant spawns |
| After that | Everything | Optional: survive as long as you can | Never stops growing |

## Requirements

### RUN: run, winning and losing

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| RUN-01 | A run starts with the player at a crashed ship (the *wreck*), with a handgun and a basic turret mounted on the wreck. | D | T | M1 |
| RUN-02 | The wreck's turret is the only defense that can't be automated. Together with the handgun it is enough to survive wave 1 without building any defenses. | D | T, F | M1 |
| RUN-03 | The player wins by leaving the planet in the new ship. | D | T | M1 |
| RUN-04 | The run is lost when the player dies. There is no respawning. | D | T | M1 |
| RUN-05 | The run is lost when no ship is left. If the wreck is destroyed after the new ship is finished, the run goes on. If the new ship is destroyed while the wreck stands, it can be rebuilt. | D | T | M1 |
| RUN-06 | Building the ship needs the blueprint, which only the wreck holds. The story reason is that it is too complicated for the player's personal blueprint storage device. | D | T | M1 |
| RUN-07 | Bugs can attack and destroy the new ship. | D | T | M1 |
| RUN-08 | A normal successful run takes at most about 30 minutes. | D | F | M8 |
| RUN-09 | When the ship is finished, the player chooses when to leave. Staying is an optional second goal: how long can you last? | D | T | M1 |
| RUN-10 | An early escape is possible but hard. No time limit blocks it, and no set of research picks guarantees it. The ship's cost demands a sizeable factory and defenses that hold. | D | F | M2 |
| RUN-11 | Nothing carries over between runs except records, such as longest survival and fastest escape. | P | T | M8 |

### RES: research (the roguelike element)

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| RES-01 | The player starts a research by feeding it a random set of parts that it asks for. When it completes, they pick 1 of 3 options. | D | T | M2 |
| RES-02 | Research only asks for parts that the player can currently make. | P | T | M2 |
| RES-03 | The player chooses which machine, turret or weapon type to research, and the options are for that type. *Thijn is not sure about this one. Playtest it early, and keep target selection easy to replace.* | P | T, F | M2 |
| RES-04 | Most options improve one stat of the type, such as speed, output count or energy cost. | D | T | M2 |
| RES-05 | An upgrade applies to every building of that type, including those already placed. | P | T | M2 |
| RES-06 | When a stat reaches a set level, a specialist variant may unlock, such as the Speed Machine. It has a big bonus in that stat that would take the base type a long time to reach, and is worse in its other stats. | D | T | M2 |
| RES-07 | A variant is a separate type. Upgrading it doesn't affect the base type, and the reverse. | D | T | M2 |
| RES-08 | A regular option can be a **new part** instead of an upgrade. Only parts that the player's current machines can make are offered. | D | T | M2 |
| RES-09 | A regular option for machine X only offers parts that have X in their recipe chain. For example, a gear (smelter, then crafter) can come from researching either machine. | D | T | M2 |
| RES-10 | A machine unlocks when all the parts needed to build it have been researched. | D | T | M2 |
| RES-11 | Every 5th research gives **two** picks: the regular pick, and a separate pick with 3 new parts from any chain the player can make. | D | T | M2 |
| RES-12 | If fewer than 3 new parts are available for the parts pick, it shows those that are. If there are none, the player gets a second regular pick. | D | T | M2 |
| RES-13 | After the 20-minute mark, and **only** then, one of the options in the parts pick always leads towards the ship, as long as such a part is left. | D | T | M2 |
| RES-14 | Better defenses and personal weapons are unlocked and upgraded through research too. | D | T | M4 |

### FAC: factory, belts and logistics

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| FAC-01 | All buildings snap to one grid. | D | T | M1 |
| FAC-02 | The factory makes ammo and energy for defenses, and parts. The same parts are used for machines, defenses and the ship. | D | T | M1 |
| FAC-03 | A machine whose output touches another machine feeds it directly, without a belt. | D | T | M1 |
| FAC-04 | Belts are available from the start. The player clicks point A and point B, and gets the most direct path with **at most one turn**, as in shapez.io. | D | T | M1 |
| FAC-05 | While placing a belt, a key switches which way the turn bends. | P | T | M1 |
| FAC-06 | If something blocks the path, the preview turns red and shows where. The belt never makes a detour by itself. | P | T, V | M1 |
| FAC-07 | Belts cross over each other **above ground**. There are no underground belts, because the chaos has to stay visible. | D | T, V | M1 |
| FAC-08 | Drawing a belt across an existing one makes it hop over automatically. | P | T | M1 |
| FAC-09 | A splitter is available from the start. | P | T | M1 |
| FAC-10 | Production chains are short, there are few machine types, and an experienced player can place a small working line in under a minute. | P | F | M1 |
| FAC-11 | **Containers** can be set to provide items or to request a chosen item. | D | T | M5 |
| FAC-12 | **Drones** take requested items from any provider container that has them, and fly in a straight line over all obstacles. | D | T | M5 |
| FAC-13 | One drone carries one item, or more with capacity research. Throughput is limited by the number of drones. | D | T | M5 |
| FAC-14 | The **bus** is a pipe that connects any number of containers. It uses the same provide and request logic as drones, takes more setup, and moves many items through a single segment. It is not limited by a drone count. | D | T | M7 |
| FAC-15 | The bus works with the containers and settings that drones already use, so upgrading never means replanning the factory. | P | T | M7 |
| FAC-16 | **Trains** run on small, narrow tracks that the player places. Signals are placed automatically, and trains find their own route from station A to station B. | D | T | M6 |
| FAC-17 | Bugs ignore train tracks. They try to attack a passing train, but it is too fast for them. Stations are normal buildings and can be attacked. | D (stations: P) | T | M6 |
| FAC-18 | Bugs destroy long, undefended belts. This is the reason to build trains. | D | T, F | M1 |
| FAC-19 | Drones, trains and the bus are unlocked by researching parts, and each needs only one or two new parts, so that their target times are realistic. | D (trains, part count: P) | T | M5 |

### POW: power

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| POW-01 | The wreck provides a small amount of power. | D | T | M1 |
| POW-02 | Power poles link automatically when they are in range of another power source, and power the buildings around them. | D | T | M1 |
| POW-03 | A growing factory needs its own generators. | D | T | M2 |
| POW-04 | The first generator burns coal. | P | T | M2 |
| POW-05 | When demand is higher than supply, everything slows down in proportion instead of switching off. | P | T | M1 |

### MAP: map and ore

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| MAP-01 | The map is compact. | D | F | M1 |
| MAP-02 | Each run places ore patches in different locations, but the number of patches per ore is fixed, for example 3 coal, 5 iron and 8 copper. M1 may use one fixed map. | D | T | M2 |
| MAP-03 | A small, endless patch is close to the wreck. Richer patches and rare ores are further out. | D | T | M1 |
| MAP-04 | One patch each of iron, copper and coal is always close to the wreck. | P | T | M2 |
| MAP-05 | The ship needs at least one rare ore from far out, so escaping requires expanding. | D | T | M6 |
| MAP-06 | Ground near the wreck is open, with cliffs and rocks further out that form natural choke points. | P | V | M2 |

### WAVE: waves

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| WAVE-01 | Waves come on a fixed timer, even if the previous wave is still alive. | D | T | M1 |
| WAVE-02 | The countdown to the next wave and its direction are always visible. | D | T, V | M1 |
| WAVE-03 | Waves keep growing without a limit, in numbers and later in toughness. | D | T | M1 |
| WAVE-04 | From wave 3, scouts arrive between waves. | D | T | M3 |
| WAVE-05 | **Last stand:** after 20 minutes, waves continue and keep growing, and bugs also spawn constantly between waves. | D | T | M8 |
| WAVE-06 | The start of the last stand is unmistakable, with a change in music and sky. | P | V, F | M8 |

### BUG: enemies

All enemies are bugs. Thijn wants many types. These are the first five, relative to each other:

| Type | Damage | Speed | Defense | Role | From |
|---|---|---|---|---|---|
| Soldier | Normal | Normal | Normal | Main attacker | M1 |
| Tank | Low | Low | Very high | Absorbs fire at the front | M1 |
| Scout | Low | High | High | Maps the base | M3 |
| Sniper | High | Normal | Very low | Kills defenses from the back | M4 |
| Bomber | Very high | High | Low | Blows itself up on a defense | M4 |

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| BUG-01 | **Tanks** walk in front and try to destroy everything in their path. If the bugs know where the ship is, tanks head for it. | D | T | M1 |
| BUG-02 | **Soldiers** follow tanks. With no tank in range they attack the closest defense. While no defense attacks them, they destroy the closest machine. | D | T | M1 |
| BUG-03 | **Snipers** stay at the back and shoot defenses in range, so the main group can break through. | D | T | M4 |
| BUG-04 | **Bombers** rush to the nearest defense and explode, which kills them too. | D | T | M4 |
| BUG-05 | **Scouts** try to see every part of the base. They reveal everything within their scan range as they move, and retreat when the whole base is mapped. | D | T | M3 |
| BUG-06 | Scouts report everything instantly. Killing one stops further scouting, but the bugs keep what it already saw, for all future waves. | D | T | M3 |
| BUG-07 | Scouts attack only three things: the ship once they find it, a wall they must breach, and the player if the player attacks them. They ignore everything else. | D | T | M3 |
| BUG-08 | When a scout finds the ship, all future waves know where it is. | D | T | M3 |
| BUG-09 | **Adaptation:** the bugs counter what scouts have seen. If they saw many flame weapons, more flame-resistant bugs come. | D | T | M3 |
| BUG-10 | At most half of a wave is resistant to a damage type. Resistant means reduced damage, never immunity. | P | T | M3 |
| BUG-11 | The player sees a message when the bugs start adapting, such as "Enemy is adapting to: flame". | P | T, V | M3 |
| BUG-12 | When the player attacks a bug other than a scout, it turns on the player **unless** it is attacking a defense that is fighting back. See the table below. | D | T | M1 |
| BUG-13 | Until the bugs know where the ship is, non-scouts treat it as an ordinary building that they come across. | P | T | M1 |

Reaction of soldiers, tanks, snipers and bombers when the player attacks them (BUG-12):

| The bug is... | It... |
|---|---|
| attacking nothing | attacks the player |
| attacking a building that doesn't fight back | attacks the player |
| attacking a defense that fights back | keeps attacking the defense |

### DEF: defenses

| Defense | Runs on | Range | Damage type | Good against | From |
|---|---|---|---|---|---|
| Gun turret | Bullets | Medium | Bullet | All-round | M1 |
| Wall | Nothing | None | None | Slowing bugs, keeping scouts out | M1 |
| Flamethrower | Fuel | Short | Fire | Groups | M4 |
| Mortar | Shells | Medium, not up close | Explosive | Back rows, tanks | M4 |
| Tesla coil | Power only | Short | Electric | Bombers | M4 |
| Railgun | Rods and power | Very long | Bullet | Tanks, packed waves | M4 |

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| DEF-01 | Defenses run on ammo or power that the factory delivers automatically. The wreck's turret is the exception (RUN-02). | D | T | M1 |
| DEF-02 | The set of defenses and damage types is the table above. Thijn added the long-range weapon and likes the railgun. The rest is the starting list. | P | T | M4 |
| DEF-03 | Snipers don't outrange the gun turret, and die to one or two hits from any weapon. Their protection is the tanks in front of them. | D | T | M4 |
| DEF-04 | Turrets shoot the closest bug first. | D | T | M1 |
| DEF-05 | Snipers can be countered early on with a mortar, a turret on the flank, or by the player. The railgun is never the required answer. | D | T, F | M4 |
| DEF-06 | A railgun shot goes through every bug in a line. | D | T | M4 |

### PLR: player, movement and weapons

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| PLR-01 | The game is played in first person. | D | V | M1 |
| PLR-02 | Movement is fast, in the spirit of Ultrakill, and includes sliding. | D | T, F | M1 |
| PLR-03 | Movement also includes a dash and a jump. | P | T, F | M1 |
| PLR-04 | Belts and low machines never stop the player. They can slide, vault or jump over them. | P | T, F | M1 |
| PLR-05 | The player can place buildings while moving at full speed. | P | T, F | M1 |
| PLR-06 | Weapons start with the handgun (M1). The SMG and shotgun follow (M4), and more can be added later. | D | T | M1 |
| PLR-07 | Bugs are a real danger to the player, and killing them by hand is fun. | D | F | M1 |

### ART: art style

![The chosen style](images/art-style-reference.png)

**This image is the reference (D).** It shows the look, not final models: the shapes are placeholders.

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| ART-01 | Retro PS1 style: low-poly models, small pixelated textures without smoothing, visible dithering, and a gritty, earthy palette. | D | V | M1 |
| ART-02 | The 3D view renders at 480×270 *(tune)* and is scaled up without smoothing. Menus and text stay sharp. | D (text: P) | V | M1 |
| ART-03 | Bug eyes glow red with a **small, subtle** halo. The body must stay clearly visible. A stronger glow was tried and rejected. | D | V | M1 |
| ART-04 | Lamps and machine windows glow warm yellow with the same subtle halo. | D | V | M1 |
| ART-05 | Only bugs glow red. Nothing the player builds or carries does. | P | V | M1 |
| ART-06 | Eye patterns differ per bug type, so you can recognize a type in the dark. | P | V | M3 |

### TECH: technical rules

| ID | Requirement | Status | Check | From |
|---|---|---|---|---|
| TECH-01 | Godot 4.8 and GDScript. Tests use GUT. | P | T | M1 |
| TECH-02 | Every *(tune)* value lives in data, such as a Godot `Resource`, and never as a fixed number in the logic. | P | T | M1 |
| TECH-03 | Game rules (recipes, research, waves, targeting, power) run without rendering, so headless tests can check them. | P | T | M1 |
| TECH-04 | All randomness in a run comes from one seed, so that tests and bug reports can repeat a run. | P | T | M1 |

## Starting values

These are first guesses to tune by playtesting. Changing one needs no approval, but update this table.

| Value | Start |
|---|---|
| First wave | 3 min |
| Time between waves | 2.5 min |
| Last stand starts, and RES-13 becomes active | 20 min (D, don't tune) |
| Target length of a good run | 25 to 30 min |
| Target for an exceptional run | about 15 min |
| Time between research picks | about 90 s, so about 20 picks per run |
| Target time for drones | about 10 min |
| Target time for trains | 10 to 15 min |
| Target time for the bus | about 20 min |
| Scout scan range | 10 grid cells in every direction |
| Patches per map | 3 coal, 5 iron, 8 copper |
| Distance to far ore | about 30 s of running |

## Milestones

*The split and the order are proposed (P).* Finish one before starting the next.

| Milestone | Contains | It is done when |
|---|---|---|
| **M1 First playable** | Movement, handgun, one map with iron and copper, miner, smelter, crafter, belts, splitter, power poles, gun turret, walls, soldiers, tanks, timed waves, a simple ship | You can crash, build an ammo line, survive waves, build a ship and escape, or lose. **It answers one question: is fighting and building at the same time fun?** |
| **M2 Research** | Research, variants, new parts, coal power, generated maps | Two runs with different picks play differently |
| **M3 Scouts** | Scouts, shared knowledge, adaptation | Letting a scout roam your base visibly costs you |
| **M4 Arsenal** | Snipers, bombers, the other defenses, SMG, shotgun | Every bug type has more than one good counter |
| **M5 Drones** | Containers and drones | Drones add to a belt factory without rebuilding it |
| **M6 Trains** | Trains, rare far-away ores | A train outpost beats an undefended belt |
| **M7 Bus** | The bus | It takes over from drones using the same containers |
| **M8 Last stand** | Last stand, endless survival, records | A full run ends at about 30 minutes, or lasts as long as you dare |

## Still open

Don't settle these by yourself. Propose an answer and ask Thijn when your work reaches one.

1. The full list of parts, machines and recipes, and what the ship costs. This is needed first, for M1.
2. Whether choosing a research target (RES-03) is fun.
3. How the player collects and carries items, and what placing a building costs.
4. Player health and healing.
5. Whether ore patches other than the one at the wreck run out.
6. How bugs, machines and weapons sound, and the music.
7. More bug types and weapons.

## Tried and rejected

Don't bring these back without asking.

| Idea | Why not |
|---|---|
| Underground belts | They hide the chaos |
| An enemy that hunts the player | It would need to know where you are, and scouts already fill that role |
| Scout information only counts if the scout escapes | Scouts report instantly |
| The railgun as the answer to snipers | Snipers are glass cannons, so they need cheap, early counters |
| Guaranteeing a ship part from the start | It makes speedruns too easy |
| A minimum escape time | Speedruns should be hard, not impossible |
| Low-poly, comic, neon, brighter retro and heavy fog art styles | Thijn chose the gritty retro look with a subtle glow |
| Strong bloom on bug eyes | It hides the bug |

## Checking your work

1. **Before you start**, list the requirement IDs that your task touches. If the task conflicts with a **D** requirement, stop and ask Thijn.
2. **While you build**, name each test after its ID, for example `test_FAC_04_belt_has_at_most_one_turn`. Every requirement you implement that has a **T** needs at least one test.
3. **Before you say it's done**, check every ID on your list:
   - **T**: run the tests and make sure they pass.
   - **V**: run the game, take a screenshot and compare it with the requirement, and with the reference image for ART.
   - **F**: you can't judge this yourself. Say what Thijn should try, and what to pay attention to.
4. **Report the result** in the pull request as a table with the ID, the result (pass, fail or needs playtest) and the evidence.
   Never mark something as passed if you didn't check it.

### Changing this document

- **D** requirements and the game's goals change only when Thijn says so.
- When Thijn confirms a **P**, change it to **D**. When they change their mind, update the text and add the old idea to *Tried and rejected*.
- Never reuse an ID or renumber. If a requirement is dropped, keep its row and mark it as removed.
- Change the document in the same pull request as the code it affects.
