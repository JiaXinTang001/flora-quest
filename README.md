# Flora Quest

![Flora Quest](Blank%20Pixel%20Game1/sprites/spr_menu_bg/7c1cdae5-c3ce-4f06-a7e2-4fa2dbf03c53.png)

Flora Quest is a top-down plant-collecting RPG about real-world botany, made in GameMaker as a Final Year Project.

## Story

Long ago, the Valley of Verdana bloomed with plants that fed, healed and protected its people. The old botanists are gone, and their field journal lies empty. As the valley's new botanist, you explore all four seasons, record what grows there and earn the title of Master Botanist.

## How to play

1. Pick up the Botanical Journal from the desk in your cabin. You can't leave without it.
2. Explore the garden and record the season's four species. Unrecorded plants glow on the map and compass.
3. When the survey is complete, find Professor Gale Luminous and answer an exam question. A wrong answer brings a new question.
4. Pass to move on to the next season, with new plants, weather and music.
5. Pass the Winter exam to see the ending and receive your certificate.

The game saves automatically when you pick up the journal, record a new species or pass an exam, and it saves your location as you walk. Continue returns you to the same place.

## Controls

| Key | Action |
| --- | --- |
| WASD or arrow keys | Move; choose menu items |
| Shift | Sprint |
| E or Space | Interact, record a plant, talk |
| J | Open or close the journal |
| M | Open or close the map (outdoors) |
| Esc | Pause; close the map; leave an exam; skip a video |

**In the journal:** A/D changes season, W/S or 1–4 selects a plant, and R reads a recorded entry aloud. Q turns to the plant's Study Notes, which hold the answers to the professor's questions.

**In an exam:** W/S or 1–3 selects an answer, and E, Space or Enter submits it. J opens the journal to check your notes, and closing it returns you to the same question. Esc steps away from the exam. Professor Gale Luminous reads each question aloud, praises a right answer, and explains the right one after a mistake. R repeats what they said.

**After the ending:** choose Keep Exploring, then talk to Professor Gale Luminous outside to travel to Spring, Summer, Autumn or Winter, or to answer questions non-stop. The 62 non-stop questions come from all four seasons and keep going until you press Esc.

**Piano & Violin:** this appears in the main menu while your saved game is finished. Starting a new game hides it until you finish again. Listen to "Starlit Ending", a piano and violin duet, or save the music (MP3) and sheet music (PDF) to your computer.

## Plants

| Season | Species |
| --- | --- |
| Spring | Common Daisy, Primrose, Wood Anemone, Ginkgo Biloba |
| Summer | Ghost Plant, Lavender, Marigold, Sunflower |
| Autumn | Fly Agaric, Ghost Orchid, Witch Hazel, Goldenrod |
| Winter | Holly Bush, St. John's Wort, Chaga Fungus, Snowdrops |

Each journal entry covers the species' general uses, lesser-known uses and a field fact.

> The plant information is for education only. It is not medical advice, and some of these species are poisonous. Don't eat or treat yourself with wild plants or fungi based on this game.

## Open the project

You need [GameMaker](https://gamemaker.io/). The project was last saved with IDE version 2026.0.0.16.

1. Clone or download this repository.
2. Open `Blank Pixel Game1/Blank Pixel Game1.yyp` in GameMaker.
3. Select the Windows target and press F5 to run.

### Testing shortcuts

- **Ctrl + Shift + F11** completes the current season's survey.
- **Ctrl + Shift + F12** replays the ending once the game is finished.

## Project layout

| Path | Contents |
| --- | --- |
| `Blank Pixel Game1/` | The GameMaker project |
| `Blank Pixel Game1/scripts/scr_progression/` | Plant data, exams, seasons, saving and audio |
| `Blank Pixel Game1/objects/` | Player, professor, plants, HUD and menus |
| `Blank Pixel Game1/datafiles/` | Videos, music, sound effects and narration |
| `spring/`, `summer/`, `autumn/`, `winter/` | Source plant artwork |
| `RPG Starter Pack/` | GameMaker's RPG tutorial base project |

## Credits

- Narration: Kokoro TTS (Apache 2.0)
- Music and sound effects: created for this game
- Third-party material: GameMaker RPG Tutorial Base Project and the "Greenlands top down night" asset pack

Third-party assets remain under their own licences.
