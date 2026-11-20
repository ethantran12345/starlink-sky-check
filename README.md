# Starlink Sky Check

**Will a Starlink dish get a clear view of the sky from this exact spot?** Pick any location, mark what's blocking your sky (trees, a house, a tall building), and get a graded answer plus a concrete fix, like how high to mount the dish.

The official Starlink app checks obstructions with your phone camera, so you have to be standing there. This works for any place in advance: a cabin you're about to rent, a campsite, a new apartment.

**Live demo:** https://ethantran12345.github.io/starlink-sky-check/

## What it does

- **Answer first.** A result card with a grade, the share of time you'd have a usable satellite, and the one change that helps most.
- **Real orbits.** Pulls current Starlink orbit data from CelesTrak and computes every satellite's position in the browser (SGP4 via satellite.js).
- **Your sky, drawn.** A sky dome of what's overhead right now, with your obstructions cut out of it.
- **Terrain check.** Uses ground elevation data to find hills and canyon walls on your horizon before you add anything by hand.
- **3D globe.** The whole Starlink fleet over Earth, synced with your location.
- **Next 6 hours.** A coverage timeline and naked-eye sighting predictions (fresh launch "trains" are the easiest to spot).
- **Demo presets.** Clear sky, trees to the north, city street, plus Pittsburgh, Yosemite Valley, and Ouray, CO.

Line of sight only. It shows whether satellites are visible from your spot, not network capacity or outages.

## Run it

It's one static page, no build step and no API keys.

```sh
python3 -m http.server 8765
# open http://127.0.0.1:8765
```

On a Mac, double-click `Open Starlink Sky Check.command` to do the same thing. (Opening `index.html` directly as a file won't load the 3D globe.)

If every live orbit feed refuses, the app falls back to the bundled snapshot in `starlink-tle.js`, and says so.

## Built with

Plain HTML/JS · [satellite.js](https://github.com/shashwatak/satellite-js) · [CesiumJS](https://cesium.com/platform/cesiumjs/) · orbit data from [CelesTrak](https://celestrak.org) · elevation from Esri · place search from Photon and Open-Meteo

Started as a 2-hour hackathon build, then extended with terrain, the globe, and the answer-first result card.
