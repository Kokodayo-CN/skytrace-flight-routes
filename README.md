# SkyTrace — Interactive Flight Route Map

**SkyTrace** is a zero-backend interactive flight route visualizer built with **D3.js**, **TopoJSON**, and **Tailwind CSS**. Log the routes you've flown and explore them on a **Flat Natural Earth** map or an interactive **3D Orthographic Globe**.

---

## Try Online & Quick Start

- **Online Preview**: [https://kokodayo.us/flight-routes](https://kokodayo.us/flight-routes)  
  *(Note: The online browser version runs without the ability to save route info.)*

### Running Locally

1. Download the latest release ZIP (or clone this repository).
2. Keep `index.html`, `airports.csv`, and the launcher scripts (`launch.bat` / `launch.sh`) together in the same folder.
3. Launch SkyTrace:
   - **Windows**: Double-click `launch.bat`.
   - **macOS / Linux**: Run `./launch.sh` in your terminal.
   - **Fallback (Local HTTP Server)**: If your browser restricts local file loading, serve the folder over HTTP (for example, `python3 -m http.server`) and open `http://localhost:8000` so `airports.csv` loads cleanly.

### GitHub Pages Deployment

Push this repository to GitHub and enable **Settings → Pages → Deploy from branch (`main`)**.

---

## Features (Included in v1.0 Stable Release)

- **Flat Natural Earth & 3D Orthographic Globe Maps**: Switch between a **Flat (Natural Earth)** projection and an interactive **3D Orthographic Globe** with drag rotation and scroll zoom.
- **High-Density Great-Circle Arcs**: Smooth great-circle flight paths color-coded by haul distance (3 tiers in v1.0):
  - **Short** (`< 1,500 km`) — Emerald
  - **Medium** (`1,500–4,000 km`) — Purple
  - **Long** (`> 4,000 km`) — Amber
- **Country & Airport Frequency Heatmaps**:
  - Countries are shaded in **blue** from *Occasional visit* to *Base* based on the number of unique routes flown through each country.
  - Airport dots and tag borders scale from **gold** (*Occasional visit*) to **coral-red** (*Hub*) based on airport frequency.
- **Smart Airport Tags**: Displays **FlagCDN `24x18`** country flags (replacing emoji flags) alongside airport codes, with dynamic collision-avoidance placement that keeps screen-pixel size constant across zoom, pan, and rotation.
- **Bidirectional Live Plane Animations**: Animated aircraft markers fly along every directional leg, including opposing planes on round-trip routes.
- **Dynamic Airport Directory, Pick on Map & Custom Airfields**:
  - Loaded from `airports.csv` (OurAirports Open Data) with **4-tier search priority**:
    1. 3-letter **IATA** code
    2. 4-letter **ICAO** code
    3. **City** name
    4. **Airport** name
  - Displays both **3- and 4-letter codes** in the **Add Route Flown** dropdown.
  - Full-width stacked **Origin / Destination** fields.
  - **Pick on Map** crosshair mode for selecting airports visually.
  - **Custom / private airfield** creation support.
- **Airport Inspector Card**: Click an airport to view its flown routes and distances in `km`.
- **Flight Log**: Clean route list showing route codes, country flags, distance (`km`), and estimated flight time.
- **Local Persistence & Import/Export**:
  - Automatic `localStorage` auto-save.
  - Support for `routes.local.json` and `routes.example.json` local route data files.
  - Direct disk sync via the **File System Access API** (`Link File` / `Save .json`).
  - Full **JSON** and **CSV** import/export.
- **Read-Only Static Map Export** (`Download HTML + JSON` under **Embed Widget**):
  - Downloads a lightweight `skytrace-static-map.html` (inline CSS/SVG, deferred **D3 7.9.0** & **TopoJSON Client 3.1.0**, `countries-110m.json`, and a zero-CORS `EMBEDDED_DATA` fallback for direct local `file://` opening) alongside `routes.json`.
  - Includes a 3-step embed guide and a copyable `<iframe>` snippet.

---

## New Features on `main` (Not Yet in v1.0 Stable Release)

> **Note:** The features below are committed on the `main` branch after **v1.0**. They are **not yet packaged** in the v1.0 stable release asset and will be included in the next release.

- **UTF-8 Document Header**: Added `<!DOCTYPE html>`, `<html lang="en">`, and `<meta charset="UTF-8" />` to fix garbled non-ASCII characters (dashes, bullets, arrows) when launched locally.
- **5-Tier Flight Length System**: Expanded haul distance classification across map arcs, `#filterHaul`, legend, and static export:
  - **Ultra-Short** (`< 750 km`) — Cyan (`#22d3ee`)
  - **Short** (`750–1,499 km`) — Emerald (`#34d399`)
  - **Medium** (`1,500–3,999 km`) — Purple (`#c084fc`)
  - **Long** (`4,000–7,999 km`) — Amber (`#fbbf24`)
  - **Ultra-Long** (`≥ 8,000 km`) — Rose (`#fb7185`)
- **Gradual Continuous Frequency Shading**: Log-scaled 5-stop continuous color ramps (`log1p` for countries, `log` for airports) with smooth CSS `linear-gradient` legend bars in both the main app and static export.
- **Performance Optimizations for Many Flight Paths**:
  - Cached great-circle coordinates and interpolators (`routeGeoCache`).
  - Eliminated per-tick arc path rebuilds during flat-map zoom and pan.
  - Removed expensive SVG `feGaussianBlur` (`#arcGlow`) filter from route arcs.
  - `requestAnimationFrame`-throttled airport tag layout.
  - Cached directional legs, direct transform updates, and tab-visibility pausing in plane animations.
- **Enhanced Flight Log Cards**: Displays a country flag and truncated airport name (with full-name hover tooltip) beside both departure and arrival airport codes.
- **Flight Log Filtering & Map Sync**: Dynamically filter routes by **Country**, **Airport**, and **5-tier Haul Scale** (synced so only filtered routes appear on the map), plus a **Reset filters** button.
- **Flight Log Ranking / Sorting**: Sort routes by **Longest First** (default), **Shortest First**, **Departure (A→Z)**, and **Arrival (A→Z)**.

---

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

---

## Data Sources & Credits

- **OurAirports Open Data** (https://ourairports.com/data/): Global airport database (`airports.csv`).
- **Natural Earth / world-atlas**: World map TopoJSON.
- **FlagCDN**: Country flag icons.

## License

This project is licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See the [LICENSE](LICENSE) file for full terms and conditions.

## Also Credits

Thank you Gemini.
