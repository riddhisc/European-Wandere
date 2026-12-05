# European Wanderer — a calm 3D world tour on foot

**Play it now: https://riddhisc.github.io/European-Wandere/**

Walk through golden-hour streets, step into cafés and shops, talk to the people you meet, pet the cats and
dogs, and hop in a taxi to somewhere new. Sixteen towns in seven countries, all built from code in a single
HTML file with three.js, no downloads or accounts:

- **France**: Paris, Montmartre, a Provence village
- **Italy**: Rome  ·  **Greece**: Santorini  ·  **United Kingdom**: London (in the rain)
- **United States**: New York (at rush hour)
- **Vietnam**: Hanoi, Ho Chi Minh City, Hoi An, Phu Quoc
- **India**: Mumbai (in the monsoon), Goa, Bangalore

## How to run
1. Unzip the folder.
2. Open `index.html` in a modern browser (Chrome, Edge, Firefox, Safari), or host the
   folder on GitHub Pages (it is one static file, no build step).
3. You need an internet connection the first time, because the 3D library (three.js)
   is loaded from a CDN. For fully offline use see "Offline" below.

## Controls
- **W A S D / arrow keys** walk, **Shift** run
- **Drag** to look around
- **Click / tap** the ground to walk there, or a person / animal to go to them
- **E** talk to someone nearby, **F** pet a nearby cat or dog
- **C** (or the **Travel** button) opens the travel list. It shows countries first (France, Italy, Greece, United Kingdom, United States, Vietnam, India); pick one to see its cities, for example Vietnam shows Hanoi, Ho Chi Minh City, Hoi An and Phu Quoc. Pick a city to travel there at once, no taxi
  needed. **Esc**, **C**, the ✕ or a tap outside closes it. Arrow keys / Tab and Enter work too.
- **T** (or the **Taxi** button) calls a taxi. Its menu shows only the city you are in:
  three routes, then **Go to another city…** (opens the city list).
  - **City centre**: drive to the main street or square and get out to walk around
  - **Café / shop**: drive to a café or shop and step out at its door
  - **Scenic ride**: a short guided drive along the best streets, with the driver chatting and the
    camera riding in the cab. **Esc**, **Space**, **Enter**, a tap anywhere or the **Skip ride** button
    ends it early and drops you at the end point
- **Music** button toggles the calm background music. It plays for a couple of minutes, fades out for a while, then returns, and it pauses when the tab is hidden
- Where it rains (London, and Mumbai in the monsoon) people put on raincoats and many carry umbrellas
- **Graphics** button switches the post-processing glow off if it runs slowly (neon signs keep a
  soft halo either way)
- While you travel, a "Travelling to…" screen closes in like an iris, shows a small progress bar while the new city is prepared, and opens again on the new city. It never stays longer than about 9 seconds

All controls work on touch screens (phones and tablets): tap the buttons, tap the ground to walk,
tap menu options, tap the screen to skip a scenic ride.

## The taxi routes
| City | City centre | Café / shop | Scenic ride |
|---|---|---|---|
| Paris | The fountain square | Café du Soleil | The boulevard, past the fountain, to the river and the tower |
| Montmartre | The square on the hill | Café de la Butte | Up the hill under the bunting to the white domes |
| Provence | The village square and well | Café du Platane | Through the square and out to the lavender fields |
| Rome | The piazza and fountain | Marco's gelato | Around the fountain and down to the Colosseum |
| Santorini | The white piazza | Taverna Ilios | Down the lane, across the piazza, out to the cliff edge |
| London | The high street | The Crown & Anchor | Down the high street to the river and the clock tower |
| Hanoi | Old Quarter street | Egg coffee | Down the Old Quarter, under the wires, to the lake and the red bridge |
| Ho Chi Minh City | Downtown street | Saigon coffee | The boulevard to the river and Landmark 81 |
| Hoi An | Lantern street | Silk tailor | The lantern street to the Japanese Covered Bridge |
| Phu Quoc | Beach road | Coconut coffee | The beach road to the pier, lighthouse and sunset |
| Mumbai | Colaba street | Irani café | Down the Colaba road to the Gateway of India and the Arabian Sea |
| Goa | Old lane | Goan bakery | The pastel lane to the white church |
| Bangalore | Main avenue | Filter coffee | The tree-lined avenue to the Vidhana Soudha |
| New York | Midtown street | Grind & Grain coffee | The avenue past the hot dog cart, subway steps and skyline to the Empire State Building |

## What is in it
- **Paris**: boulevard with 22 enterable shops (hosts and guides, a tour in each), a fountain,
  market stalls, the Seine, a bridge and the Eiffel Tower, plus endless city around you
- **Montmartre** café square, **Provence** village, **Rome** piazza, **Santorini** cliff village,
  **London** street
- **New York**: an avenue at golden hour. Brownstones with stoops, brick apartments with fire
  escapes and rooftop water towers, a skyline, crosswalks and working traffic lights, yellow cabs and
  a bus, a hot dog cart, a newsstand, a subway entrance, a steam vent, string lights and neon.
  Six enterable shops (coffee, bodega, pizza, deli, bagels, records), ten neighbours to talk to,
  six cats and dogs to pet, and the Empire State Building at the end of the street.
  It is rush hour: commuters with briefcases, backpacks, shopping bags and coffee hurry along the
  sidewalks, wait at the corners, cross the avenue when the cars stop, and go in and out of the
  office lobbies. Traffic is faster and the lights change quickly
- Each of Paris and New York has its own HUD counters (Neighbours, Shops, Pets) and its own ending
  moment when you have met everyone and reach the landmark. In other cities the Paris counters stay
  visible, dimmed
- Walking, sitting and playing people, traffic, buses, boats, scooters, a taxi with a driver
- Eight bird species, cats and dogs in many colours, many kinds of trees (with fruit, blossom,
  bougainvillea)

## Offline use (optional)
Run `get-offline-libs.sh` (Mac/Linux) or `get-offline-libs.bat` (Windows) once while online.
It downloads the 9 three.js files into a `libs/` folder and writes `index-offline.html`
that uses them. Then open `index-offline.html`. Run it again after updating `index.html`, so the
offline copy is regenerated.

## Hosting on GitHub Pages
Push `index.html` (and the README) to a repository, then turn on Pages for the branch. Nothing else is
needed: the game uses no other files, no server and no browser storage. `index-offline.html` and
`libs/` are optional and only for offline use.

## Files
- `index.html` — the whole game (HTML + CSS + JavaScript, no other assets)
- `get-offline-libs.sh` / `.bat` — optional offline setup
- `README.md` — this file
- `CHANGES.md` — notes on the city registry, taxi routes and New York

Built with three.js r128 (MIT licence).
