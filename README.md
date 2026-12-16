# SkyTrace — Interactive Flight Route Map & Embeddable Widget

**SkyTrace** is a single-file, zero-backend interactive flight route visualizer and embeddable web widget built with **D3.js**, **TopoJSON**, and **Tailwind CSS**. Log the routes you've flown, explore them on a flat Natural Earth map or an interactive 3D Globe, and embed the map directly into any personal website or blog via `<iframe>` and `window.postMessage`.

## Features

- **Global Vector Map & 3D Globe**: Switch between a **Flat (Natural Earth)** projection and an interactive **3D Orthographic Globe** with mouse-drag rotation and scroll-wheel zooming.
- **High-Density Great-Circle Arcs**: Smooth, dynamically resampled great-circle flight paths color-coded by haul distance:
  - **Short** (`< 1,500 km`) — Emerald
  - **Medium** (`1,500 – 4,000 km`) — Purple
  - **Long** (`> 4,000 km`) — Amber
- **Country & Airport Frequency Heatmaps**:
  - Countries are shaded in **blue** from *Occasional visit* to *Base* based on the number of unique routes flown through each country.
  - Airport dots and tag borders scale from **gold** (*Occasional visit*) to **coral-red** (*Hub*) based on airport frequency.
- **Smart Airport Tags**: Displays country flag emojis alongside IATA codes (`🇭🇰 HKG`, `🇯🇵 NRT`, `🇬🇧 LHR`), with dynamic collision-avoidance placement that adapts to zoom, pan, and route angles while keeping screen-pixel size constant.
- **Bidirectional Live Planes**: Animated aircraft markers fly along every directional leg, including opposing planes on round-trip routes.
- **Current IATA Airport Directory**: Automatically loads the `mwgg/Airports` IATA dataset (`6,000+` commercial airports) with instant type-and-search autocomplete, built-in offline hub fallbacks, **Pick on Map** crosshair mode, and custom airfield support.
- **Flight Log & Import/Export**: Clean route list showing departure/arrival codes, country flags, distance (`km`), and estimated flight time, with JSON and CSV import/export and `localStorage` persistence.

## Sample Screenshots

> To add screenshots to your GitHub repository, open `index.html` in your browser, capture screenshots of the Flat Map, 3D Globe, and Embed Widget views, and save them under `screenshots/`:

```text
screenshots/
├── flat-map.png        # Natural Earth view with country & airport heatmaps
├── globe-view.png      # Interactive 3D Orthographic Globe
└── embed-widget.png    # Borderless embeddable widget mode
```

<!-- Uncomment after adding your PNGs:
![Flat Map View](screenshots/flat-map.png)
![3D Globe View](screenshots/globe-view.png)
![Embed Widget View](screenshots/embed-widget.png)
-->

## Quick Start

Because SkyTrace is a single self-contained `index.html` file, you can deploy it anywhere:

1. **Local preview**: Open `index.html` directly in any modern browser.
2. **GitHub Pages**: Push this repository to GitHub and enable **Settings → Pages → Deploy from branch (`main`)**.

## Embedding Into Another Website

Click **Embed Widget** in the top bar to configure your widget and generate a ready-to-paste `<iframe>` snippet, or configure it manually via URL parameters:

```html
<iframe
  id="skytrace-widget"
  src="https://your-username.github.io/skytrace-flight-routes/?embed=1&theme=dark&proj=naturalEarth1&tags=1&stats=1&readonly=0"
  width="100%"
  height="520"
  style="border:0; border-radius:12px; overflow:hidden;"
  loading="lazy"
  title="My Flight Routes Map">
</iframe>
```

### URL Query Parameters

| Parameter | Values | Description |
| :--- | :--- | :--- |
| `embed` | `1` / `0` | Enables borderless widget mode (hides header and sidebar) |
| `theme` | `dark` / `light` | Sets widget color theme |
| `proj` | `naturalEarth1` / `orthographic` | Sets default projection (Flat or 3D Globe) |
| `tags` | `1` / `0` | Shows or hides airport flag + IATA tags |
| `stats` | `1` / `0` | Shows or hides the top KPI stats bar |
| `readonly` | `1` / `0` | Disables (`1`) or allows (`0`) adding routes inside the embed |
| `data` | `<base64>` | Optional Base64-encoded JSON array of routes |

### Dynamic `postMessage` Sync API

Host pages can push routes into the embedded `<iframe>` dynamically:

```javascript
const frame = document.getElementById('skytrace-widget');

window.addEventListener('message', (event) => {
  if (event.data?.type === 'FLIGHT_ROUTES_READY') {
    frame.contentWindow.postMessage({
      type: 'FLIGHT_ROUTES_SET_DATA',
      flights: [
        { from: 'HKG', to: 'NRT' },
        { from: 'NRT', to: 'KIX' }
      ]
    }, '*');
  }
});
```

## License

This project is licensed under **Creative Commons Attribution-NonCommercial-NoDerivatives-SpecialEntities 4.0 International**. See the [LICENSE](LICENSE) file for full terms and restrictions.
