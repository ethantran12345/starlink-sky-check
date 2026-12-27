# Starlink Sky Check

See whether trees, buildings or hills will block a Starlink dish before you mount it.

**[Try it live](https://ethantran12345.github.io/starlink-sky-check/)**

[![Sky Check showing a clear result for Pittsburgh above a 3D globe of Starlink satellites](docs/screenshot.jpg)](https://ethantran12345.github.io/starlink-sky-check/)

## What it does

- Pick a spot, set the dish height, and add nearby trees or buildings.
- Get a grade for how much of the sky is blocked over the next six hours, and what would fix it.
- See every Starlink satellite around Earth on a 3D globe.

## How it works

The browser works out where each satellite will be from public orbit data, then checks it against the hills and obstacles around your spot. It is an estimate of line of sight, so check the exact mounting spot with the official Starlink app before you install.

Built with plain HTML and JavaScript, [satellite.js](https://github.com/shashwatak/satellite-js) and [CesiumJS](https://cesium.com/platform/cesiumjs/). Orbit data from [CelesTrak](https://celestrak.org), elevation from AWS Terrain Tiles, map imagery from Esri, place search from Photon and Open-Meteo.

Started as a two-hour hackathon project.
