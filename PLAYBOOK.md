# Deployment playbook

How this machine runs its own Groovie: a static site served by nginx in Docker,
on port 10182, reachable everywhere through Tailscale.

## Prerequisites

- Docker + Docker Compose
- Tailscale (logged in) — for tailnet access
- Node (for the pre-deploy checks) and Python 3 (for the sample check)

## 1. Get the code

    git clone https://github.com/maximecb/groovie.git
    cd groovie

Your customisations live in the working tree (footer, and anything else you
change). To keep them, push this checkout to your own fork and pull from there
next time, not from upstream.

## 2. Verify before deploying

The repo ships its own checks. All three must pass:

    ./tools/check_js.sh          # every JS file parses
    ./tools/run_tests.sh         # unit tests (246 of them)
    python3 tools/check_samples.py   # samples match sample_list.js

## 3. Run it

`Dockerfile` serves the site with nginx:alpine. `docker-compose.yml` maps
host port 10182 to container port 80 and binds all interfaces.

    docker compose up -d --build

Check it:

    docker compose ps
    curl -sS -o /dev/null -w "%{http_code}\n" http://localhost:10182/

## 4. Expose it over Tailscale

    tailscale serve --bg 10182

The site is then at `https://<this-machine>.<tailnet>.ts.net/` (here:
https://astrid.warg-iwato.ts.net/), reachable by any device on the tailnet,
with valid HTTPS. Tailnet-only: nobody outside can reach it.

- Status: `tailscale serve status`
- Stop: `tailscale serve --https=443 off`
- Public instead: `tailscale funnel 10182` (exposes to the whole internet)

## 5. Change something

1. Edit the files (e.g. the footer text is in `index.html`, `class="footer"`)
2. Re-run the checks (step 2)
3. `docker compose up -d --build` — the image rebuilds and the container
   replaces itself in one step

Nothing else to do: Tailscale serve points at the port, not the image, so it
keeps working across rebuilds.

## 6. Operate

    docker compose logs -f     # watch logs
    docker compose restart     # bounce the container
    docker compose down        # stop and remove (files stay)
    docker compose up -d --build   # back up again

The container has `restart: unless-stopped`, so it comes back on its own after
a machine reboot. Serve config in Tailscale persists too.

## Gotchas

- nginx caches nothing you need to know about; a stale page after a rebuild is
  the browser cache — hard refresh (Ctrl+Shift+R).
- Port 10182 must be free. `ss -tlnp | grep 10182` shows what holds it.
- A rebuild while someone has the page open is safe: they keep the old copy
  until they reload.
