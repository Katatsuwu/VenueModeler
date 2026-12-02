# VenueModeler - Casa Manila Teatrillo

A browser-based 3D decorating workspace designed around the supplied Casa Manila Teatrillo floor plan and empty-room photos. The app is a static site and deploys to GitHub Pages from `main` using GitHub Actions.

## Features

- A modeled hall with dark stone tile, wood wainscoting, cream upper walls, projecting timber piers, a modeled ceiling with trim and chandeliers, and a separate well courtyard. The ceiling starts visible in the interior view; Top view hides it for layout work, and the 3D view restores it.
- The supplied floor plan gives a closed-hall area of 251.67 m�. The editor estimates the main hall as 18.5 x 13.6 m from the plan proportions and area. The exterior well courtyard is modeled at 5.4 x 4.0 m. Column spacing is set to 5.8 m, with 0.54 m projection. Wall and ceiling heights are visual estimates because the supplied plan does not include those measurements.
- An initial white-linen 10-seat round table setup: 3.05 m diameter and ten white-covered party chairs.
- A left toolbox with event furniture and decor placeholders, scene layers, transform gizmos, position/rotation/scale properties, duplicate/delete, and top/3D views. A topbar shape menu adds spheres, rectangular prisms, cones, spikes, and pyramids.
- GLB and self-contained GLTF uploads. Uploaded models can be stored in the shared Supabase Storage bucket when a workspace is connected.
- Local scene save, JSON export/import, and optional live team sync through Supabase Realtime.

## Run locally

Open `index.html` in a modern browser with internet access. Three.js, GLTFLoader, and the Supabase client are loaded from CDNs. GLB is recommended for custom assets. A GLTF file that references external files may not load unless those dependencies are packed into one GLB.

## GitHub Pages

The workflow at `.github/workflows/pages.yml` deploys the site after a commit to `main`. In the repository settings, enable **Pages** with **GitHub Actions** as the build and deployment source if Pages is not already enabled. GitHub will show the public Pages URL under **Settings  Pages** after the workflow succeeds.

## Optional public shared workspace

The app saves locally by default. To enable public live team sync with no email sign-in:

1. Create a dedicated Supabase project. Do not use the paused `weLabPDS` project.
2. Run `supabase_setup.sql` in that project's SQL Editor.
3. In the app, open **Shared sync**, enter the project URL and publishable/anon key, and use the same workspace code on every team browser. Each browser stores its settings locally.
4. Click **Connect and sync**. Scene edits and GLB uploads are shared through Supabase Realtime and Storage.

The SQL intentionally allows anonymous read/write access for this workspace and makes uploaded assets publicly readable. Anyone with the project URL and publishable/anon key can read and edit shared scenes and assets. The workspace code only selects a scene; it is not a password. Never put a Supabase service-role key in the browser or repository.

## Controls

- Drag with left mouse: orbit
- Drag with right mouse: pan
- Scroll: zoom
- Click decor: select
- `W`, `E`, `R`: move, rotate, scale
- `Ctrl+D`: duplicate
- `Delete`: remove selected decor
- `F`: focus selection
- `C`: toggle ceiling
- `G`: toggle grid
- `Home`: reset camera

