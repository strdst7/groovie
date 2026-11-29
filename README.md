# miii to aim

A free, open source drum/beat sequencer that runs in your browser. No ads, no
account, nothing to install — sketch a beat, arrange it into a song, share it
as a link.

This is my own version of
[Groovie](https://github.com/maximecb/groovie) by
[Maxime Chevalier-Boisvert](https://pointersgonewild.com/about/) — same engine,
my footer, none of the phone-home.

## Run it

The whole app is static files. Any of these work:

**Docker** (how it runs here):

    docker compose up -d --build

Then open http://localhost:10182. The container restarts itself after a
machine reboot.

**Any static file server**, from the repo root:

    python3 tools/dev_server.py

Nothing to build, nothing to install.

## Where it's live

- https://astrid.warg-iwato.ts.net/ — served over Tailscale, reachable from any
  device on the tailnet, not the public internet
- http://localhost:10182 on the machine running the container

The deployment runbook — checks, Docker, Tailscale, operating it — lives in
[PLAYBOOK.md](PLAYBOOK.md).

## What it does

- Sketch beats in a step sequencer, then arrange patterns into a song on a
  timeline below
- Free-running polymeters: patterns of odd lengths drift against each other and
  only realign much later, so grooves keep evolving
- 150+ public domain (CC0) samples: kicks, snares, hats, toms, percussion,
  vocals and noise
- Per-row sample, panning, level and delay send; tempo-synced delay; a DJ-style
  filter knob; swing and humanize
- "Copy link" encodes the whole project into the URL — nothing is uploaded
  anywhere, and anyone you send it to can play and remix it

## Changed from upstream

- Footer reads just "miii to aim"
- Visit counter removed, including the fetch it made to a third-party count
  service on every page load
- Dockerfile, docker-compose.yml and PLAYBOOK.md added for self-hosting

## Development

The checks the repo ships with, and the ones a deploy should pass:

    ./tools/check_js.sh              # every JS file parses
    ./tools/run_tests.sh             # unit tests
    python3 tools/check_samples.py   # samples match sample_list.js

## Credits and license

All of the actual work is upstream's: this is Groovie, MIT licensed, ©
Maxime Chevalier-Boisvert — the [license](LICENSE) and the upstream
[repo](https://github.com/maximecb/groovie) say the rest.
