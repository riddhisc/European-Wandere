# City registry refactor

Refactor only: no new cities, no new UI. All changes are in `index.html` (see `city-registry.diff`).

## What changed

- **`CITIES` registry** (search for `// ===== city registry =====`). One entry per place: `paris`, `mont`, `vill`, `rome`, `greece`, `london`.
  Each entry has:
  - `id`, `name`, `cx` (centre x), `owns(x)` (which place an x position belongs to)
  - `spawn {x,z,heading}`, `mood` (`g` golden hour, `d` daylight, `o` overcast), `arrive` (arrival toast)
  - `hud {neighbours(), shops()}` totals (Paris 11 / 22, others 0)
  - `taxi {tier,label,line}` (tier 0 home, 1 near, 2 far)
  - `routes: []` (empty for now), `enter(from, route)`, `leave(to)`
- **`switchCity(cityId, routeId?)`** replaces `travel()` and the `DEST` table. The taxi dialog's `@id` options call it.
  Same fade, 2.2 s teleport and double-trigger guard as before. Unknown city ids are ignored.
- **`placeOf(x)`** now reads `owns()` from the registry (identical boundaries).
- **`taxiMenu()`** builds the taxi dialog for the city the player is in, so every other city is offered once and the
  home entry ("Back to the boulevard") is always there. From Paris the menu is identical to the old one.
- **`hud()`** reads its totals from `CITIES.paris.hud` (still shows Paris totals everywhere, as before).
- **`leave()`** clears the click target and any pet in progress.

## Removed

`DEST`, `travel()`, the static taxi dialog tree, and the `DEST`/`DR.d` patch-up lines.

## Not changed / notes

- All six places are still built once at load. Nothing is created per switch, so there was nothing to dispose;
  hiding or lazily building whole cities would need the interleaved build code split per city first.
- The old `if(0){// SANTORINI ...}` block was left alone.
- Verified with a sandbox harness (stubbed three.js/DOM) comparing original and patched scripts; not played in a real browser.

## Taxi routes per city
- Every city in the registry has exactly three `routes` (`centre`, `cafe`, `scenic`). The taxi menu is built from the current city's routes plus "Go to another city…", so nothing sends you to the wrong city.
- `pathMaker` / `startScenic` / `endRide` are a reusable waypoint follower: smooth spline, taxi and in-cab camera, driver chat at chosen points, skippable. Any route with a `path` list uses it.
- Route points are checked at load (`checkRoutes`): three routes per city, all inside their own city.

## New York
- New city in the registry (`newyork`, x = -16000): a Midtown avenue at golden hour with brownstones and stoops, brick apartments with fire escapes and water towers, a skyline, crosswalks, working traffic lights, yellow cabs and a bus, a hot dog cart, newsstand, subway entrance, steam vent, string lights and neon.
- Six enterable shops (coffee, bodega, pizza, deli, bagels, records) reuse the Paris shop/tour code (`themed` and `startTour` now take a shop's own `th` and `ox`), ten neighbours, six pets.
- HUD counters are per city (`hudFor`): Paris and New York show their own totals, other cities show Paris's dimmed. Each city can define an `ending`; New York's is the Empire State Building.
- Graphics: neon halos are drawn only when the post-process glow is off; steam uses fewer puffs; traffic, steam and shop lights only run while you are in New York.

## Final pass
- "Travelling to <city>…" screen on the black fade (`#fdt`), the destination is pre-rendered once while the screen is black so the first visible frame does not hitch.
- Leaving a city also ends an in-progress shop tour (host returns to the counter).
- Larger touch targets on touch devices (top-bar buttons, taxi menu options, Skip ride).
- Tested: every city -> every taxi route -> every other city, rapid switching, interrupted tours/pets/taxis, skip at every point of a ride, touch on phone/tablet sizes, HUD/music/Graphics in every city, and the offline copy.

## Travel screen and New York rush
- Travel screen: the black fade is now an iris (closes over the old city, opens on the new one) with a progress bar. The destination's textures are uploaded a few per frame while it is up, every shader is compiled once at the start (the Start button waits, "Loading scenery…"), and a 9 s watchdog plus try/catch guarantees the screen always clears, even if something fails.
- New York rush hour: 16 commuters (bags, backpacks, coffee) walk fast along the sidewalks, wait at the corner while cross traffic moves, cross the avenue on the red, and go into and out of 11 office lobbies. The ambient crowd is faster in New York, cars are faster, cars stop before the crosswalk, and the light cycle is 20 s. Sidewalk furniture moved to the kerb to keep a walking lane clear.
- The main character got a styled hairstyle, stronger jaw and brows; every person got a nape hair piece; trees are denser with root flares and leaf litter.

## Vietnam
- New country group in the selector: Vietnam opens a second list (Hanoi, Ho Chi Minh City, Hoi An, Phu Quoc; Esc or Back returns). Each city has 2 enterable shops, 5 neighbours, 2 pets, motorbike traffic, wires and lanterns, a landmark ending, own HUD counters and 3 taxi routes. Cities are built on first visit (during the travel screen), so loading stays fast.

## India and a new start screen
- India added as a country with Mumbai (Colaba street, Irani café and vada pav shops, tuk-tuks and black-and-yellow taxis, marigold garlands, tricolour flags, the Gateway of India and the Arabian Sea at the end of the road).
- Renamed to European Wanderer (page title, share tags, favicon, README). New start screen: animated title, country chips, key guide cards, glowing Start button with a loading spinner, slow camera turn behind it and a fade-out. Buttons and HUD chips got a glass look, hover and focus states.

## Goa and Bangalore
- India now has three cities: Mumbai, Goa (Portuguese-style pastel lane, beach shacks, white church) and Bangalore (garden-city avenue, filter coffee, Vidhana Soudha). Same shared builder, shops, neighbours, pets, routes and endings as the other cities.
