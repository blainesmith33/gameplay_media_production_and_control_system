# Gameplay Media Production and Control System

The **Gameplay Media Production and Control System** is a local-first platform for controlling, recording, annotating, editing, and preparing gameplay media.

The project is intended to make gameplay video production manageable from modest hardware without requiring cloud services, paid production software, or dedicated streaming equipment. Its longer-term vision combines a phone-based companion interface, local gameplay controls, session tracking, recording support, narration workflows, mod-profile management, and publication preparation within one coordinated system.

**No Man's Sky** (NMS) is the initial game integration and proving ground. The architecture is intended to support additional games through game-specific adapters rather than permanently limiting the system to a single title.

## Current stage

The project is currently in the **repository scaffolding and workstation preparation stage**.

The repository scaffold, supporting documentation, reusable production templates, local workspace initializer, and read-only environment checker now exist. The free Steam Deck production software is installed, but recording settings have not been validated. NMS performance testing and microphone-quality testing are still pending.

No application code, phone/browser controller, game adapter, automation system, public bot, upload automation, or streaming integration has been implemented. The immediate milestone is to produce and inspect a five-minute local NMS gameplay and narration recording before selecting final capture settings.

No hardware purchase is currently required. The first production test will use the existing Steam Deck and available microphone or phone hardware.

The project distinguishes three kinds of work:

- **Available now:** repository documentation, templates, safe local workspace creation, a read-only software environment check, and a documented offline media workflow.
- **Planned:** tested recording profiles, session records, repeatable editing, a local phone/browser control panel, OBS and media-tool integration, mod-profile support, and game-specific adapters.
- **Separately reviewed experimental work:** research with game-process, multiplayer, public-service, policy, legal, or security implications. Reverse engineering, Service Bot reproduction, multiplayer reward manipulation, currency generation, public item-delivery services, and automated public delivery are not part of the current implementation.

See [Project Status](PROJECT_STATUS.md), the [Roadmap](ROADMAP.md), and [Project Boundaries](docs/project-boundaries.md) for the authoritative current state and scope.

## Purpose

Producing useful gameplay media involves more than recording a screen. A creator may need to:

- Control approved game actions without exposing private control menus to the audience.
- Record gameplay without substantially degrading game performance.
- Narrate naturally while preserving the ability to repair or rebalance audio.
- Mark important events during long recording sessions.
- Track challenge rules, elapsed time, milestones, failures, and restarts.
- Know whether a recording was made with a vanilla or modified game configuration.
- Manage game modifications safely between sessions.
- Edit and prepare videos without depending on a continuous internet connection.
- Preserve enough production context to understand how a finished video was created.

The Gameplay Media Production and Control System is intended to coordinate those activities while keeping the human operator in control of every meaningful action.

## Initial use case: No Man's Sky

The first game-specific work may support the production of No Man's Sky videos such as:

- Instructional demonstrations of game mechanics and duplication techniques.
- Version-specific guides and mod demonstrations.
- Timed economic challenges, including attempts to reach one billion units.
- Maximum-difficulty progression challenges.
- Comparisons between different resource and money-making strategies.
- Clearly separated vanilla, modded, exploit-assisted, and no-exploit runs.
- Edited gameplay supported by live narration and later voice-over corrections.

No Man's Sky provides a useful pilot because its Quick Menu actions can be assigned to keyboard hotkeys, its long-form progression benefits from event marking and session logs, and its mod ecosystem creates a genuine need for profile and compatibility management.

These video topics describe human-created content and honest run categorization. They do not authorize game-process manipulation, multiplayer exploitation, reward generation, or automated delivery services.

## Core system areas

All system areas in this section are **planned** unless explicitly described as part of the current scaffold.

### Phone companion interface

A future local web interface may allow a phone to function as a private gameplay and production controller. The interface should be usable on the same local network without requiring internet access.

Planned controls include:

- Triggering assigned emotes and other supported game actions.
- Starting and stopping a production session.
- Starting or stopping recording through approved local integrations.
- Starting, pausing, and resetting a challenge timer.
- Marking an interesting moment for later editing.
- Recording milestones, failures, deaths, restarts, or strategy changes.
- Displaying the active game, save, challenge, and mod profile.
- Showing changes that are prepared but require a game restart.

The control interface is intended to remain private. A recorded video or stream may show the resulting in-game action, but not the phone interface used to request it. Authentication, network exposure, accidental-input behavior, and failure modes must be designed before this interface is implemented.

### Game-control adapters

Each supported game may eventually have an adapter that translates approved, generic dashboard actions into inputs or operations supported by that game.

For an initial No Man's Sky prototype, a candidate approach is to use the game's existing Quick Menu hotkeys. Any input generation must be narrow, human-initiated, compliant with game and multiplayer rules, and separately reviewed before implementation.

The planned adapter does not require invasive runtime memory modification. Deeper runtime integration, reverse engineering, and game-process manipulation are not part of the current implementation and cannot be treated as incidental extensions of an ordinary adapter.

### Recording and session control

A future production controller may coordinate gameplay recording with a structured session record. A session may contain:

- Game and game-version information.
- Start and stop times.
- Challenge rules and starting conditions.
- Active mod profile.
- Recording segments.
- Narration segments.
- User-created event markers.
- Milestone values and timestamps.
- Notes for later editing or voice-over.

A session log should make it possible to find significant moments without manually reviewing several hours of footage.

Example:

```text
00:00:00  Session started
00:18:42  First million units
00:47:15  Strategy changed: trading to sentinel salvage
01:12:08  Recording marker: unexpected freighter encounter
01:36:51  Ten million units
02:04:27  Session stopped
```

The current repository provides a manual [recording-session-notes template](templates/recording-session-notes.md); no session-recording application exists yet.

### Narration and audio workflow

The initial workflow supports planning for live narration while playing. Narration should be recorded separately from game audio whenever practical so the voice track can be cleaned, edited, muted, replaced, or rebalanced without damaging gameplay audio.

The intended production method is hybrid:

1. Capture genuine reactions and explanations during gameplay.
2. Remove long silences, false starts, and unnecessary repetition during editing.
3. Add short voice-over segments afterward when context is missing.
4. Preserve game audio and narration as independently adjustable tracks.

The system does not require constant commentary. The creator can narrate decisions, expectations, surprises, mistakes, and results while allowing routine gameplay to remain silent and be shortened later.

OBS with separate game-audio and narration tracks is the preferred first recording path. Steam Game Recording remains an available lower-overhead fallback. If local microphone routing is unsuitable, a phone can record narration separately; a synchronization clap near the beginning provides a clear alignment point. Final settings remain undecided until the five-minute Steam Deck test is reviewed. See the [Recording and Narration Plan](docs/recording-and-narration-plan.md).

### Mod-profile management

The future control system may provide safe, visible management of game modifications.

Planned functions include:

- Maintaining named mod profiles.
- Launching the game in a known vanilla state.
- Enabling or disabling an approved profile before launch.
- Recording the active profile in the production session.
- Detecting missing files and obvious conflicts.
- Backing up relevant configuration and save data before risky changes.
- Identifying game-version and mod-version mismatches when possible.
- Preparing changes while clearly indicating that a restart is required.
- Restoring a previously known working profile.

Conventional No Man's Sky mods are generally loaded during game startup. The system therefore must not imply that arbitrary mods can be safely activated or removed while the game is running. Runtime changes must be limited to actions explicitly supported and validated by the relevant integration. No mod-profile manager or game adapter has been implemented.

### Editing and publication preparation

The current scaffold documents a reproducible path from raw footage to a locally verified, publication-ready video. The installed Steam Deck toolchain is:

| Application | Role |
| --- | --- |
| **OBS Studio** | Preferred local gameplay recording candidate with separable audio tracks |
| **Kdenlive** | Video editing, timeline assembly, and final export |
| **Audacity** | Optional narration cleanup and repair |
| **GIMP** | Thumbnails and supporting graphics |
| **VLC** | Independent playback and full-export verification |
| **Flatseal** | Deliberate review of Flatpak permissions |
| **LosslessCut** | Optional fast, loss-minimizing trimming |
| **HandBrake** | Optional transcoding and delivery encoding |

Steam Game Recording is built into Steam and remains available as a lower-overhead capture fallback. Upload and publication happen later, when an internet connection is available and the human operator explicitly approves them. The workflow does not depend on a single publishing platform.

Application identifiers and roles are documented in [Software Environment](docs/software-environment.md). The read-only environment script reports installed versions rather than embedding version numbers in this README.

## Offline-first production workflow

The baseline production path is:

```text
NMS or another game
  -> local recording
  -> narration cleanup
  -> video editing
  -> thumbnail creation
  -> local export
  -> VLC verification
  -> later human-approved upload
```

Offline-capable activities include:

- Playing the game in an available offline mode.
- Recording gameplay and narration.
- Creating manual event markers and session notes.
- Editing video and audio.
- Creating thumbnails.
- Exporting and verifying the finished video.
- In later phases, using a phone controller over a local network and managing local mod profiles.

Internet access is expected only when required to install or update software, obtain permitted external assets, synchronize an explicitly approved optional service, or upload and publish finished media.

A local Wi-Fi connection between the phone and production machine does not require internet access. The future dashboard must not require a cloud relay to perform ordinary controls. See the complete [Offline Production Workflow](docs/offline-production-workflow.md).

## Proposed architecture

The system is expected to contain the following logical components:

1. **Companion client** — phone-friendly interface for controls, timers, markers, and status.
2. **Local control service** — receives authenticated local commands and coordinates approved actions.
3. **Game adapter** — translates generic actions into game-specific inputs and validations.
4. **Session recorder** — maintains timestamps, events, rules, profiles, and production notes.
5. **Mod-profile manager** — prepares and validates game configurations between launches.
6. **Media capture and narration layers** — represent recording state, capture health, audio separation, and synchronization.
7. **Production workspace** — organizes raw footage, narration, project files, exports, and thumbnails.
8. **Publishing handoff** — prepares the finished artifact and supporting metadata for later upload.

The first application implementation should remain lightweight enough to coexist with No Man's Sky on a Steam Deck without creating unacceptable memory or performance pressure. No programming framework has been selected. The detailed [Architecture](docs/architecture.md) is explicitly a proposal, not a description of existing application code.

## Operating principles

### Local-first and offline-capable

Core controls, logs, recordings, and production files remain on equipment controlled by the user. Cloud services are optional integrations rather than operational requirements. Recording, editing, export, and verification should remain useful without an internet connection.

### Free-software preference

Prefer free, open-source, locally operated tools. A new dependency or paid service must provide a clear benefit and must not become an unnecessary requirement for the ordinary offline workflow.

### Human-controlled

The system may prepare actions, display status, or automate an explicitly selected and approved command, but the creator remains responsible for starting recordings, changing mod profiles, applying configuration changes, publishing content, and authorizing any externally visible action.

### Explicit state

The active game version, save context, mod profile, challenge rules, and recording state should be visible and recorded whenever they affect the meaning of the resulting video.

### Reproducible production

Where practical, a finished video should retain enough session information to identify how it was recorded, what rules were followed, and whether mods or exploits were used.

### Safe modification and media preservation

Potentially disruptive mod or configuration changes should be backed up, validated, and applied between game sessions. The system should distinguish prepared changes from changes that are currently active.

Original recordings and narration are irreplaceable inputs. They must not be deleted, overwritten, moved, renamed, or transcoded automatically. Destructive actions require explicit human approval.

### Honest presentation

Challenge videos should clearly state their rules. Vanilla, modded, no-exploit, and exploit-assisted results must not be presented as equivalent categories.

## Repository and production workspace

| Path | Purpose and tracking policy |
| --- | --- |
| `docs/` | Tracked architecture, workflow, recording, environment, and boundary documentation |
| `templates/` | Tracked reusable session, video, editing, and publishing checklists |
| `config/` | Tracked guidance and, later, reviewed portable exports; never credentials or private machine settings |
| `production/README.md` | Tracked explanation of the local production workspace |
| `production/recordings/` | Ignored local original gameplay captures |
| `production/narration/` | Ignored local narration media |
| `production/projects/` | Ignored local editor projects and working data |
| `production/proxies/` | Ignored replaceable editing proxies |
| `production/thumbnails/` | Ignored local thumbnail working files and exports |
| `production/exports/` | Ignored rendered videos awaiting review or upload |
| `production/archive/` | Ignored deliberately archived production materials |
| `scripts/` | Tracked safe workspace initializer and read-only environment checker |
| `src/` | Tracked placeholder for future application source; no code exists yet |
| `tests/` | Tracked placeholder for future test categories; no test suite exists yet |

The initializer safely creates missing production directories without deleting, emptying, moving, or renaming anything:

```bash
./scripts/initialize_local_workspace.sh
./scripts/check_environment.sh
```

Ignored production media is not tracked by Git and is not automatically backed up. Preserve original recordings separately. See [Local Production Workspace](production/README.md) and [Configuration](config/README.md).

## Development phases

The detailed, authoritative sequence is maintained in the [Roadmap](ROADMAP.md). The phases preserve the original project direction while establishing the production baseline before adding control or automation.

### Phase 1 — Repository and workstation preparation

- Establish documentation, templates, boundaries, and ignored local workspace directories.
- Verify the installed local toolchain without changing it.
- Define the first NMS recording test and success criteria.

### Phase 2 — Recording and narration baseline

- Record and inspect a five-minute NMS gameplay and narration session.
- Compare OBS with Steam Game Recording when useful.
- Validate gameplay performance, microphone quality, audio separation, synchronization, and storage use.
- Choose capture settings from Steam Deck measurements rather than assumptions.

### Phase 3 — Editing and publishing workflow

- Clean a narration working copy in Audacity where needed.
- Synchronize and edit the material in Kdenlive.
- Produce a thumbnail in GIMP.
- Export locally and verify the entire result in VLC.
- Prepare a human-approved upload for later, without requiring connectivity during production.

### Phase 4 — Repeatable production templates and session records

- Refine session notes, video plans, and editing and publishing checklists through real use.
- Add timestamped markers and milestone records.
- Associate recording and narration segments with a session.
- Record challenge rules, run state, active profiles, and human-readable production notes.

### Phase 5 — Local browser/phone control panel

- Select a framework only after requirements and device constraints are understood.
- Create a local phone-friendly control page and pair it securely with the Steam Deck.
- Prototype approved recording controls, timers, markers, and a small set of validated NMS Quick Menu actions.
- Confirm that private controls are absent from captured gameplay.

### Phase 6 — OBS and media-tool integration

- Add narrowly scoped OBS status and recording control through supported interfaces.
- Explore safe media workflow assistance with previews and human confirmation.
- Add reusable production controls without requiring livestreaming for normal operation.
- Evaluate optional livestream-oriented features separately.

### Phase 7 — Game-specific adapters and mod profiles

- Separate NMS behavior from the generic control platform through an adapter interface.
- Discover and inventory installed NMS mods without silently changing them.
- Establish vanilla and named mod profiles with restart-aware deployment, backup, restoration, and basic conflict reporting.
- Evaluate a second game integration while preserving common production controls.

### Phase 8 — Separately governed experimental research

- Evaluate each proposed experiment for safety, policy, legal, platform, and multiplayer impact.
- Keep experimental work isolated from ordinary production paths.
- Do not assume approval for reverse engineering, process manipulation, public bots, multiplayer reward manipulation, currency generation, or public item-delivery systems.

## Immediate milestone

Produce and inspect a five-minute local NMS test recording with representative gameplay and spoken narration. Review:

- Steam Deck responsiveness, frame pacing, and capture overhead.
- Dropped or duplicated frames and audio discontinuities.
- Microphone clarity, noise, clipping, and room or handling sound.
- Game-audio and narration levels and whether tracks are actually separate.
- Audio/video synchronization at the beginning and end.
- File integrity, editability, VLC playback, storage use, and available disk space.

Only after this test should a candidate OBS profile be documented.

## Success criteria

### Production baseline

The current production milestone succeeds when:

- A complete short gameplay video can be produced using existing hardware and free software.
- No Man's Sky remains acceptably playable during recording.
- Live narration can be edited independently of gameplay audio, or the fallback's limitations are clearly documented.
- The workflow operates locally without continuous internet access.
- The final video can be exported, watched completely in VLC, and retained for a later human-approved upload.

### Longer-term system

Later prototypes may add these success criteria:

- A phone can privately request at least one validated, approved in-game action.
- A phone-created event marker can be matched to the correct point in recorded footage.
- Session records preserve relevant rules, milestones, recording segments, narration segments, and active mod-profile state.
- Common production controls remain reusable across game-specific adapters.

Meeting a production criterion does not imply that any controller, adapter, automation, streaming, or public-service capability exists.

## Known constraints

- No Man's Sky provides a limited number of direct Quick Menu hotkeys.
- Some controls may behave differently depending on whether the player is on foot, in a starship, or using an exocraft.
- Game updates can invalidate recorded techniques and break mods.
- Most conventional mods require the game to restart before changes take effect.
- Long recordings can consume substantial storage and create audio synchronization challenges.
- Recording, editing, and gameplay must be tuned around the Steam Deck's available CPU, GPU, memory, and storage bandwidth.
- Publishing and monetization remain subject to the policies of the selected platform.

## Scope boundaries

The current project does not attempt to:

- Guarantee audience growth or monetization.
- Automatically publish content without the creator's explicit approval.
- Circumvent game security, platform restrictions, publisher policies, or multiplayer rules.
- Reproduce Service Bot functionality or operate a public bot or delivery service.
- Generate currency or rewards, manipulate multiplayer rewards, or automate monetized item delivery.
- Reverse engineer or manipulate a running game process as part of scaffolding or ordinary media production.
- Present experimental runtime memory modification as a stable feature.
- Hot-reload arbitrary mods that the game itself cannot reload safely.
- Handle credentials or expose a public network service without separate security design and approval.
- Replace a full professional editing workstation during the prototype stage.

Experimental or high-risk proposals require separate policy and legal review, explicit authorization, a defined threat model, and isolation from the normal production workflow. See [Project Boundaries](docs/project-boundaries.md).

## Supporting documentation

- [Proposed Architecture](docs/architecture.md)
- [Offline Production Workflow](docs/offline-production-workflow.md)
- [Recording and Narration Plan](docs/recording-and-narration-plan.md)
- [Software Environment](docs/software-environment.md)
- [Project Boundaries](docs/project-boundaries.md)
- [Project Status](PROJECT_STATUS.md)
- [Roadmap](ROADMAP.md)

## Relationship to the blAIne ecosystem

The Gameplay Media Production and Control System applies the broader blAIne principles of local operation, inspectable state, explicit human control, safe preparation, and reproducible workflows to gameplay media production.

It also provides a practical environment for demonstrating how a lightweight companion interface could coordinate software, local services, game-specific integrations, production records, and human-approved actions on constrained hardware.

## Project identity

- **Official name:** Gameplay Media Production and Control System
- **Repository:** `gameplay_media_production_and_control_system`
- **Initial integration:** No Man's Sky
- **Primary deployment target:** Steam Deck with a future phone-based companion interface
- **Operating model:** Local-first, offline-capable, free-software-oriented, and human-controlled

## Trademark notice

This is an independent project and is not affiliated with or endorsed by Hello Games, Valve, YouTube, Google, or the developers of any supported game or third-party tool. Product names and trademarks belong to their respective owners.
