# SkyTrace — Interactive Flight Route Map

**SkyTrace** is a single-file, zero-backend interactive flight route visualizer built with **D3.js**, **TopoJSON**, and **Tailwind CSS**. Log the routes you've flown and explore them on a flat Natural Earth map or an interactive 3D Orthographic Globe.

## Features

- **Flat Natural Earth & 3D Orthographic Globe Maps**: Switch between a **Flat (Natural Earth)** projection and an interactive **3D Orthographic Globe** with mouse-drag rotation and scroll-wheel zooming.
- **High-Density Great-Circle Arcs**: Smooth, dynamically resampled great-circle flight paths color-coded by haul distance:
  - **Short** (`< 1,500 km`) — Emerald
  - **Medium** (`1,500 – 4,000 km`) — Purple
  - **Long** (`> 4,000 km`) — Amber
- **Country & Airport Frequency Heatmaps**:
  - Countries are shaded in **blue** from *Occasional visit* to *Base* based on the number of unique routes flown through each country.
  - Airport dots and tag borders scale from **gold** (*Occasional visit*) to **coral-red** (*Hub*) based on airport frequency.
- **Smart Airport Tags**: Displays country flag emojis alongside IATA codes (`🇭🇰 HKG`, `🇯🇵 NRT`, `🇬🇧 LHR`), with dynamic collision-avoidance placement that adapts to zoom, pan, and route angles while keeping screen-pixel size constant.
- **Bidirectional Live Planes**: Animated aircraft markers fly along every directional leg, including opposing planes on round-trip routes.
- **IATA Airport Directory, Pick on Map & Custom Airfields**: Loads the airport directory from the included `airports.csv` dataset (sourced from OurAirports) with instant type-and-search autocomplete, **Pick on Map** crosshair mode, and custom airfield support.
- **Flight Log**: Clean route list showing departure/arrival route, countries, distance (`km`), and estimated flight time.
- **Local Persistence & Import/Export**:
  - Saves routes automatically in `localStorage`.
  - Supports git-ignored `routes.local.json` alongside `routes.example.json` for local route data.
  - Supports direct disk sync via the File System Access API (`Link File` / `Save .json`).
  - Full **JSON** and **CSV** import/export.

## Sample Screenshots

```text
screenshots/
├── flat-map.png        # Natural Earth view with country & airport heatmaps
└── globe-view.png      # Interactive 3D Orthographic Globe
```

<!-- Uncomment after adding your PNGs:
![Flat Map View](screenshots/flat-map.png)
![3D Globe View](screenshots/globe-view.png)
-->

## Quick Start

Because SkyTrace is a single self-contained `index.html` file, you can run or deploy it anywhere:

1. **Browser Launchers**: Run `launch.bat` (Windows) or `launch.sh` (macOS/Linux) to open SkyTrace directly in your browser.
2. **Local Preview**: Open `index.html` directly in any modern browser.
3. **GitHub Pages**: Push this repository to GitHub and enable **Settings → Pages → Deploy from branch (`main`)**.

## Data Sources & Credits

- **OurAirports Open Data** (https://ourairports.com/data/): Global airport database (`airports.csv`).
- **Natural Earth / world-atlas**: World map TopoJSON.
- **FlagCDN**: Country flag icons.

## License

This project is licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See the [LICENSE](LICENSE) file for full terms and conditions.

## Also Credits

Thank you Gemini.
