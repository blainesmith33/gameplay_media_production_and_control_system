# Gameplay Media Production and Control System

A local-first, game-agnostic workspace for producing gameplay media and, later, controlling approved gameplay-production tools from a separate phone or browser. No Man's Sky (NMS) is the first practical use case, but game-specific behavior belongs behind adapters so the core workflow can support other games.

## Current stage

The project is at **repository scaffolding and workstation preparation**. The free software toolchain is installed, documentation and reusable templates are being established, and recording tests are next. No application, browser control panel, automation service, streaming integration, or game adapter has been implemented.

No hardware purchase is currently required. The first milestone uses the Steam Deck and available microphone hardware, then evaluates actual recording performance and audio quality before any settings or equipment decisions are made.

## Vision and boundaries

The intended system grows in three deliberately separate areas:

- **Current capabilities:** a documented local/offline production workflow, workspace initialization, environment checks, and session/editing/publishing templates.
- **Planned capabilities:** validated recording profiles, repeatable editing, media workflow automation, a local phone/browser control panel, OBS integration, session markers, emote and macro controls, and game-specific adapters.
- **Experimental or high-risk research:** carefully bounded game experimentation only after separate technical, safety, policy, and legal review. Reverse engineering, game-process manipulation, multiplayer exploits or reward manipulation, public bot or delivery services, credential handling, currency generation, and monetized item delivery are not part of the current implementation.

## Free local software stack

| Tool | Flatpak ID | Role |
| --- | --- | --- |
| OBS Studio | `com.obsproject.Studio` | Preferred gameplay capture with separable audio tracks |
| Kdenlive | `org.kde.kdenlive` | Nonlinear video editing and final assembly |
| Audacity | `org.audacityteam.Audacity` | Narration cleanup and audio editing |
| GIMP | `org.gimp.GIMP` | Thumbnail and image asset creation |
| VLC | `org.videolan.VLC` | Independent verification of exported media |
| Flatseal | `com.github.tchx84.Flatseal` | Review of Flatpak filesystem and device permissions |
| LosslessCut | `no.mifi.losslesscut` | Optional fast, loss-minimizing trimming |
| HandBrake | `fr.handbrake.ghb` | Optional transcoding and delivery encoding |

Steam Game Recording is also available as a lower-overhead fallback. See [software environment](docs/software-environment.md) for details; no version numbers are assumed in the documentation.

## Offline production workflow

The baseline path is:

`gameplay -> recording -> narration cleanup -> video edit -> thumbnail -> local export -> VLC verification -> later upload`

OBS is preferred because game audio and narration can be kept on separate tracks. Steam Game Recording can substitute when OBS has unacceptable overhead. A phone can capture narration as a last-resort separate recorder, with a synchronization clap near the start. All capture, cleanup, editing, thumbnail work, export, and quality review can happen offline; publishing waits until a suitable internet connection is available.

## Repository layout

| Path | Purpose |
| --- | --- |
| `docs/` | Architecture, workflow, recording, environment, and boundary documentation |
| `templates/` | Reusable notes, plans, and checklists |
| `config/` | Future reviewed, portable configuration exports and guidance |
| `production/` | Local media workspace; generated media stays out of Git |
| `scripts/` | Read-only environment check and safe workspace initializer |
| `src/` | Placeholder for future application source |
| `tests/` | Placeholder for future test suites |

## Quick start

From the repository root:

```bash
./scripts/initialize_local_workspace.sh
./scripts/check_environment.sh
```

Then read [the recording and narration plan](docs/recording-and-narration-plan.md), use [recording session notes](templates/recording-session-notes.md), and produce a five-minute local NMS test. Inspect performance, game audio, narration quality, synchronization, and the exported file before selecting final OBS settings.

Original recordings are working assets, not disposable build outputs. Never automate deletion, replacement, moving, or transcoding of originals without explicit human approval.
