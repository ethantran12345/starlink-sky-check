# Starlink Sky Check

**Get an idea of where to mount a Starlink dish before you visit the site.** Look up a cabin, campsite, or home, add nearby obstructions, and see how much raising the dish or finding a clearer spot could help.

[Try the live demo](https://ethantran12345.github.io/starlink-sky-check/)

## Try it in a minute

1. **Pick a location.** Search for a town, park, or address, enter latitude and longitude, or try the Yosemite Valley preset to see how the surrounding terrain affects the view.
2. **Describe the setup.** Enter the dish height above ground. Add a tree, house, or building by entering its height, distance, width, and compass direction from the dish. You can also tap the sky dome to mark a blocked patch directly.
3. **Compare your options.** Read the grade and suggested fix, then change the dish height or location to see how the estimate changes. Try the **Clear sky**, **Trees to the north**, and **City street** presets to compare obstacles at the same location.

## How to read the result

The headline percentage estimates the share of potential satellite views blocked by terrain and the obstacles you entered. The app samples every five minutes over the next six hours. At each sample, it counts satellites at least 25° above the horizon and checks how many are hidden by obstructions. A satellite can count at several points in time as it moves across the sky.

| Grade | Share of modeled satellite views blocked |
| --- | --- |
| Great | Under 2% |
| Good | 2% to under 5% |
| Fair | 5% to under 10% |
| Poor | 10% or more |

The result card shows the **weakest sampled moment**, when the fewest satellites have a clear line of sight. The **Best fix** compares higher mounting positions and can suggest a height or point out the compass direction where a clearer view would help.

Sky Check models line of sight. Actual service also depends on satellite assignments, network capacity, and outages. For an installation decision, check the exact mounting spot on site with the official Starlink app.

## What you can explore

- **Sky dome.** See which satellites are clear, blocked, or below the modeled dish elevation cutoff. The center is straight up and the outer edge is the horizon.
- **Terrain and mounting height.** The app estimates the horizon from ground elevation data. Add nearby trees and buildings yourself, then compare how the view changes with dish height.
- **Six-hour timeline and 3D globe.** Explore how satellite visibility changes through the forecast and see where the Starlink fleet is around Earth.
- **Naked-eye passes.** See when sunlit satellites may be visible against a dark sky. This is a separate prediction from dish visibility.

## How it works

The browser uses satellite.js and SGP4 to calculate satellite positions from orbital elements, then converts those positions into compass directions and angles above the horizon for the selected location. It combines the terrain horizon and manually entered obstacles to determine which directions are blocked. The app attempts to fetch current orbital elements from CelesTrak and displays a status message if it falls back to the bundled snapshot in `starlink-tle.js`.

## Run locally

Serve the repository from its root. The app is a static page with no build step or API keys.

```sh
python3 -m http.server 8765
```

Open [http://127.0.0.1:8765](http://127.0.0.1:8765). On macOS, you can also double-click `Open Starlink Sky Check.command`.

## Built with

Plain HTML and JavaScript · [satellite.js](https://github.com/shashwatak/satellite-js) · [CesiumJS](https://cesium.com/platform/cesiumjs/) · orbital elements from [CelesTrak](https://celestrak.org) · elevation data from Esri · place search from Photon and Open-Meteo

Started as a two-hour hackathon project and grew to include terrain modeling, a 3D globe, and mounting-height comparisons.
