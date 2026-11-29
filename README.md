<p align="center">
  <img src="og_image.png" alt="miii to aim — a step sequencer grid of glowing red, yellow, cyan and violet hits under the Groovie logo" width="720">
</p>

<h1 align="center">miii to aim</h1>

<p align="center">
  <a href="https://github.com/strdst7/groovie/actions/workflows/ci.yml"><img src="https://github.com/strdst7/groovie/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT license"></a>
  <a href="https://github.com/maximecb/groovie"><img src="https://img.shields.io/badge/fork%20of-maximecb%2Fgroovie-8A2BE2?logo=github" alt="Fork of maximecb/groovie"></a>
  <img src="https://img.shields.io/badge/samples-151%20%C2%B7%20CC0-success" alt="151 CC0 samples">
  <img src="https://img.shields.io/badge/backend-none%20%E2%80%94%20pure%20JS-orange" alt="No backend">
</p>

A free, open source drum/beat sequencer that runs in your browser. No ads, no
account, nothing to install. Sketch a beat in the step sequencer, arrange your
patterns into a song on the timeline, then hand the whole thing to someone as a
link.

This is my own build of [Groovie](https://github.com/maximecb/groovie) by
[Maxime Chevalier-Boisvert](https://pointersgonewild.com/about/) — same engine,
my footer, none of the phone-home.

## 🎧 Try it

**https://astrid.warg-iwato.ts.net/**

Open it on a phone, tablet or desktop and press play. Everything below runs
from the URL itself.

## 🥁 What it does

**Sketch** — a step sequencer where rows are drum sounds and columns are time.
Click steps to place and remove hits. Patterns run from 1 to 64 steps and stack
up to 64 per project, across 16 rows each.

**Drift** — steps have a fixed duration rather than a fixed count, so a
15-step pattern and a 16-step one slide out of phase and only realign much
later. Odd lengths against even ones give you grooves that keep evolving
instead of resetting every bar.

**Arrange** — drop patterns onto the timeline below the grid and build a whole
song: intro, verses, a breakdown, the drop. Shift+click a placed pattern to
jump back into editing it.

**Shape the sound**

- Per-row sample, stereo panning, level in dB and delay send
- A tempo-synced delay, set in fractions of a step, from slapback to a full bar
- One filter knob across the whole mix — low-pass below centre, high-pass
  above, like a DJ mixer — with its own resonance control
- Tempo 40–280 BPM, plus swing on the off-beats and a humanize control that
  scatters every hit a little in time and level

**Share** — "Copy link" encodes the entire project into the URL hash. Nothing
is uploaded anywhere; the link *is* the song. Send it to anyone and they can
play it and remix it.

## 🎛 Under the hood

- Over 150 public domain (CC0) samples: kicks, snares, hats, toms, percussion,
  cymbals, vocals, game sounds and assorted noise
- Written in pure JavaScript — no frameworks, no build step, no backend
- Web Audio for sound, Web MIDI for hardware controllers
- Works on desktop, tablets and phones; the layout adapts instead of breaking

## 🚀 Run it

**Docker** (how this deployment runs):

    docker compose up -d --build

Open http://localhost:10182. The container carries `restart: unless-stopped`,
so it comes back on its own after a reboot.

**No Docker** — the app is static files, so any web server pointed at this
directory works:

    python3 tools/dev_server.py

**Deploy it your own way** — the full runbook (checks, Docker, Tailscale
serve + funnel, operating it day to day) is in
[PLAYBOOK.md](PLAYBOOK.md).

## 🔧 Changed from upstream

- Footer reads just **miii to aim**
- Visit counter removed, including the fetch it made to a third-party count
  service on every page load
- Added `Dockerfile`, `docker-compose.yml` and `PLAYBOOK.md` for self-hosting
- Rewritten README (this file)

The sequencer engine is untouched: it's Groovie.

## 🧪 Development

The repo ships its own checks, and a deploy should pass all three:

    ./tools/check_js.sh              # every JS file parses
    ./tools/run_tests.sh             # unit tests (246)
    python3 tools/check_samples.py   # samples match sample_list.js

CI runs the same three on every push. A map of the code:

| File | Role |
|---|---|
| `index.html` / `style.css` | Page and layout |
| `main.js` | Input handling, wiring, share links |
| `model.js` | Sequencer state and project encoding |
| `view.js` | Rendering: grid, timeline, sliders |
| `audio.js` | Web Audio engine, delay, filter |
| `midi.js` | Web MIDI hardware input |
| `sample_list.js` | Sample catalogue the app reads |

## 🙏 Credits and license

All of the actual work is upstream's. Groovie is MIT licensed, ©
Maxime Chevalier-Boisvert — see the [LICENSE](LICENSE) and the
[upstream repo](https://github.com/maximecb/groovie), which is where the
ideas, the samples and the engine come from. My changes above are mine, under
the same license.
