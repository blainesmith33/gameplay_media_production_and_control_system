# Gameplay Media Production and Control System

The **Gameplay Media Production and Control System** is a local-first platform for controlling, recording, annotating, editing, and preparing gameplay media.

The project is intended to make gameplay video production manageable from modest hardware without requiring cloud services, paid production software, or dedicated streaming equipment. It combines a phone-based companion interface, local gameplay controls, session tracking, recording support, narration workflows, mod-profile management, and publication preparation within one coordinated system.

**No Man's Sky** is the initial game integration and proving ground. The longer-term architecture is intended to support additional games through game-specific adapters rather than permanently limiting the system to a single title.

## Project status

This project is currently in the **concept definition and prototype-planning stage**.

The intended capabilities described in this repository are not yet a completed application. The first practical milestone is a free, offline-capable No Man's Sky production pilot using existing hardware and software. Results from that pilot will determine which parts of the proposed control and production system should be implemented first.

## Purpose

Producing useful gameplay media involves more than recording a screen. A creator may need to:

- Control game actions without exposing control menus to the audience.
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

The first integration will support the production of No Man's Sky videos such as:

- Instructional demonstrations of game mechanics and duplication techniques.
- Version-specific guides and mod demonstrations.
- Timed economic challenges, including attempts to reach one billion units.
- Maximum-difficulty progression challenges.
- Comparisons between different resource and money-making strategies.
- Clearly separated vanilla, modded, exploit-assisted, and no-exploit runs.
- Edited gameplay supported by live narration and later voice-over corrections.

No Man's Sky provides a useful pilot because its Quick Menu actions can be assigned to keyboard hotkeys, its long-form progression benefits from event marking and session logs, and its mod ecosystem creates a genuine need for profile and compatibility management.

## Core system areas

### Phone companion interface

A local web interface will allow a phone to function as a private gameplay and production controller. The interface should be usable from the same local network without requiring internet access.

Planned controls include:

- Triggering assigned emotes and other supported game actions.
- Starting and stopping a production session.
- Starting or stopping recording through configured local commands.
- Starting, pausing, and resetting a challenge timer.
- Marking an interesting moment for later editing.
- Recording milestones, failures, deaths, restarts, or strategy changes.
- Displaying the active game, save, challenge, and mod profile.
- Showing changes that are prepared but require a game restart.

The control interface is intended to remain private. A recorded video or stream would show the resulting in-game action, but not the phone interface used to trigger it.

### Game-control adapter

Each supported game will require an adapter that translates approved dashboard actions into inputs or operations understood by that game.

For the No Man's Sky prototype, the safest initial method is to use the game's existing Quick Menu hotkeys. The local service can generate the corresponding virtual keyboard input while the game remains focused.

The initial adapter will avoid invasive runtime memory modification. Deeper runtime integration may be researched later, but it is not required for the first working system.

### Recording and session control

The production controller will coordinate gameplay recording with a structured session record. A session may contain:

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

### Narration and audio workflow

The initial workflow will support live narration while playing. Narration should be recorded separately from game audio whenever practical so that the voice track can be cleaned, edited, muted, replaced, or rebalanced without damaging the gameplay audio.

The intended production method is hybrid:

1. Capture genuine reactions and explanations during gameplay.
2. Remove long silences, false starts, and unnecessary repetition during editing.
3. Add short voice-over segments afterward when context is missing.
4. Preserve game audio and narration as independently adjustable tracks.

The system does not require constant commentary. The creator can narrate decisions, expectations, surprises, mistakes, and results while allowing routine gameplay to remain silent and be shortened later.

### Mod-profile management

The control system is intended to provide safe, visible management of game modifications.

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

Conventional No Man's Sky mods are generally loaded during game startup. The system therefore must not imply that arbitrary mods can be safely activated or removed while the game is running. Runtime changes will be limited to actions explicitly supported and validated by the relevant integration.

### Editing and publication preparation

The project will define a reproducible path from raw footage to a publication-ready video. The initial free toolchain is:

- **Steam Game Recording** for local gameplay capture.
- **Phone audio recording** for a separate live narration track.
- **Kdenlive** for video editing and final export.
- **Audacity** for optional narration cleanup and repair.
- **Krita** for thumbnails and supporting graphics.
- **OBS Studio** for later advanced recording or livestreaming requirements.
- **YouTube Studio** for upload, checks, metadata, and publication.

These tools are implementation candidates rather than permanent dependencies. The system should preserve production records independently of any single editor or publishing platform.

## Offline-first operation

The core production workflow is intended to work without an active internet connection.

Offline-capable activities include:

- Playing the game in an available offline mode.
- Using the phone controller over a local network.
- Recording gameplay and narration.
- Creating event markers and session logs.
- Managing local mod profiles.
- Editing video and audio.
- Creating thumbnails.
- Exporting the finished video.

Internet access is expected only when required to install or update software, obtain permitted external assets, synchronize optional services, or upload and publish the finished media.

A local Wi-Fi connection between the phone and production machine does not require internet access. The dashboard must not require a cloud relay to perform ordinary controls.

## Proposed architecture

The system is expected to contain the following logical components:

1. **Companion client** — phone-friendly interface for controls, timers, markers, and status.
2. **Local control service** — receives authenticated local commands and coordinates approved actions.
3. **Game adapter** — translates generic actions into game-specific inputs and validations.
4. **Session recorder** — maintains timestamps, events, rules, profiles, and production notes.
5. **Mod-profile manager** — prepares and validates game configurations between launches.
6. **Production workspace** — organizes raw footage, narration, project files, exports, and thumbnails.
7. **Publishing handoff** — prepares the finished artifact and supporting metadata for later upload.

The first implementation should remain lightweight enough to coexist with No Man's Sky on a Steam Deck without creating unacceptable memory or performance pressure.

## Operating principles

### Local-first

Core controls, logs, recordings, and production files remain on equipment controlled by the user. Cloud services are optional integrations rather than operational requirements.

### Human-controlled

The system may prepare actions, display status, or automate an explicitly selected command, but the creator remains responsible for starting recordings, changing mod profiles, applying configuration changes, and publishing content.

### Explicit state

The active game version, save context, mod profile, challenge rules, and recording state should be visible and recorded whenever they affect the meaning of the resulting video.

### Reproducible production

Where practical, a finished video should retain enough session information to identify how it was recorded, what rules were followed, and whether mods or exploits were used.

### Safe modification

Potentially disruptive mod or configuration changes should be backed up, validated, and applied between game sessions. The system should distinguish prepared changes from changes that are currently active.

### Honest presentation

Challenge videos should clearly state their rules. Vanilla, modded, no-exploit, and exploit-assisted results must not be presented as equivalent categories.

## Development phases

### Phase 0 — Production workflow validation

- Record a short No Man's Sky gameplay session using Steam Game Recording.
- Record live narration separately using an existing phone or microphone.
- Synchronize and edit the material in Kdenlive.
- Produce a thumbnail and an unlisted YouTube test upload.
- Measure gameplay impact, audio quality, editing effort, and storage use.

### Phase 1 — Phone control prototype

- Create a local phone-friendly control page.
- Pair it securely with the Steam Deck.
- Trigger a small set of No Man's Sky Quick Menu actions.
- Confirm that the control interface is absent from captured gameplay.
- Add basic session start, stop, and timer controls.

### Phase 2 — Production session records

- Add timestamped markers and milestone buttons.
- Generate human-readable session logs.
- Associate recording and narration segments with a session.
- Add challenge rules and run-state tracking.

### Phase 3 — Mod profiles

- Discover and inventory installed No Man's Sky mods.
- Establish vanilla and named mod profiles.
- Add restart-aware profile deployment.
- Add backup, restoration, and basic conflict reporting.
- Record active profile information with each production session.

### Phase 4 — Reusable game integrations

- Separate No Man's Sky behavior from the generic control platform.
- Define a game-adapter interface.
- Evaluate a second game integration.
- Preserve common recording and production controls across games.

### Phase 5 — Advanced production and streaming

- Evaluate OBS integration and multi-track recording.
- Add livestream-oriented controls where useful.
- Support optional audience-facing status displays separately from private controls.
- Add reusable production templates without requiring livestreaming for normal operation.

## Initial success criteria

The first prototype will be considered successful when it can demonstrate that:

- A complete gameplay video can be produced using existing hardware and free software.
- No Man's Sky remains acceptably playable during recording.
- Live narration can be edited independently of gameplay audio.
- The phone can trigger at least one validated in-game action privately.
- A phone-created event marker can be matched to the correct point in recorded footage.
- The workflow can operate locally without continuous internet access.
- The final video can be exported in a YouTube-compatible format and uploaded later.

## Known constraints

- No Man's Sky provides a limited number of direct Quick Menu hotkeys.
- Some controls may behave differently depending on whether the player is on foot, in a starship, or using an exocraft.
- Game updates can invalidate recorded techniques and break mods.
- Most conventional mods require the game to restart before changes take effect.
- Long recordings can consume substantial storage and create audio synchronization challenges.
- Recording, editing, and gameplay must be tuned around the Steam Deck's available CPU, GPU, memory, and storage bandwidth.
- Publishing and monetization remain subject to the policies of the selected platform.

## Scope boundaries

The initial project does not attempt to:

- Guarantee YouTube audience growth or monetization.
- Automatically publish content without the creator's approval.
- Circumvent game security, platform restrictions, or publisher policies.
- Present experimental runtime memory modification as a stable feature.
- Hot-reload arbitrary mods that the game itself cannot reload safely.
- Replace a full professional editing workstation during the prototype stage.

## Relationship to the blAIne ecosystem

The Gameplay Media Production and Control System applies the broader blAIne principles of local operation, inspectable state, explicit human control, safe preparation, and reproducible workflows to gameplay media production.

It also provides a practical environment for demonstrating how a lightweight companion interface can coordinate software, local services, game-specific integrations, production records, and human-approved actions on constrained hardware.

## Project identity

**Official name:** Gameplay Media Production and Control System  
**Repository:** `gameplay_media_production_and_control_system`  
**Initial integration:** No Man's Sky  
**Primary deployment target:** Steam Deck with a phone-based companion interface  
**Operating model:** Local-first, offline-capable, and human-controlled

## Trademark notice

This is an independent project and is not affiliated with or endorsed by Hello Games, Valve, YouTube, Google, or the developers of any supported game or third-party tool. Product names and trademarks belong to their respective owners.
