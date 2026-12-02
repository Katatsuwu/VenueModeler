# VenueModeler - Casa Manila Teatrillo

A browser-based 3D decorating workspace designed around the supplied Casa Manila Teatrillo floor plan and empty-room photos. The app is a static site and deploys to GitHub Pages from `main` using GitHub Actions.

## Features

- A modeled hall with dark stone tile, wood wainscoting, cream upper walls, projecting timber piers, ceiling trim, chandeliers, and a separate well courtyard.
- The supplied floor plan gives a closed-hall area of 251.67 m�. The editor estimates the main hall as 18.5 x 13.6 m from the plan proportions and area. The exterior well courtyard is modeled at 5.4 x 4.0 m. Column spacing is set to 5.8 m, with 0.54 m projection. Wall and ceiling heights are visual estimates because the supplied plan does not include those measurements.
- An initial white-linen 10-seat round table setup: 3.05 m diameter and ten white-covered party chairs.
- A left toolbox with event furniture and decor placeholders, scene layers, transform gizmos, position/rotation/scale properties, duplicate/delete, and top/isometric views.
- GLB and self-contained GLTF uploads. Uploaded models can be stored in the shared Supabase Storage bucket when a workspace is connected.
- Local scene save, JSON export/import, and optional live team sync through Supabase Realtime.

## Run locally

Open `index.html` in a modern browser with internet access. Three.js, GLTFLoader, and the Supabase client are loaded from CDNs. GLB is recommended for custom assets. A GLTF file that references external files may not load unless those dependencies are packed into one GLB.

## GitHub Pages

The workflow at `.github/workflows/pages.yml` deploys the site after a commit to `main`. In the repository settings, enable **Pages** with **GitHub Actions** as the build and deployment source if Pages is not already enabled. GitHub will show the public Pages URL under **Settings  Pages** after the workflow succeeds.

## Optional shared team workspace

The app saves locally by default. To enable live team sync:

1. Create or choose a dedicated Supabase project. The app does not reuse the paused `weLabPDS` project.
2. Open Supabase Authentication and invite the team members who should edit the venue. The app sends passwordless sign-in links only to existing accounts.
3. Run `supabase_setup.sql` in that project's SQL Editor. Replace the sample `owner@example.com` entry with each invited member's email. Keep the workspace code as `teatrillo-creative-team`, or change it consistently in the SQL and app.
4. In the app, open **Shared sync**, enter the project URL and publishable/anon key, use the same workspace code on every team browser, send a sign-in link, open it, then choose **Connect and sync**.

The SQL creates a private assets bucket and row-level security policies that allow only emails listed for the matching workspace. Do not put a Supabase service-role key in the browser or repository. The public publishable/anon key is designed for browser apps, but security depends on the project's RLS policies.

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

