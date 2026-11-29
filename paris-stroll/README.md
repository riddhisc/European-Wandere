# Paris Stroll — a calm 3D city-tour game

Walk through a golden-hour Paris boulevard, step into cafés and shops, talk to the
people you meet, pet cats and dogs, and take a taxi to Montmartre, a Provence village,
Rome, Santorini or London.

## How to run
1. Unzip the folder.
2. Open `index.html` in a modern browser (Chrome, Edge, Firefox, Safari).
3. You need an internet connection the first time, because the 3D library (three.js)
   is loaded from a CDN. For fully offline use see "Offline" below.

## Controls
- **W A S D / arrow keys** walk, **Shift** run
- **Drag** to look around
- **Click / tap** the ground to walk there, or a person / animal to go to them
- **E** talk to someone nearby, **F** pet a nearby cat or dog
- **T** (or the Taxi button) call a taxi, then pick a destination
- **Music** button toggles the calm background music
- **Graphics** button switches the post-processing effects off if it runs slowly

## What is in it
- Paris boulevard with 22 enterable shops (hosts and guides, a tour in each), a fountain,
  market stalls, the Seine, a bridge and the Eiffel Tower, plus endless city around you
- Montmartre café square, Provence village, Rome piazza, Santorini cliff village, London street
- Walking, sitting and playing people, traffic, buses, boats, scooters, a taxi with a driver
- Eight bird species, cats and dogs in many colours, many kinds of trees (with fruit, blossom,
  bougainvillea)

## Offline use (optional)
Run `get-offline-libs.sh` (Mac/Linux) or `get-offline-libs.bat` (Windows) once while online.
It downloads the 9 three.js files into a `libs/` folder and writes `index-offline.html`
that uses them. Then open `index-offline.html`.

## Files
- `index.html` — the whole game (HTML + CSS + JavaScript, no other assets)
- `get-offline-libs.sh` / `.bat` — optional offline setup
- `README.md` — this file

Built with three.js r128 (MIT licence).
