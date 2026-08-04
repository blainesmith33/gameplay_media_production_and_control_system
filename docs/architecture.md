# Proposed Architecture

This document describes a **future, proposed architecture**. It is not an inventory of implemented software, and no programming framework has been selected. Framework and protocol choices should follow measured Steam Deck constraints, local-network requirements, and a concrete threat model.

## Design goals

- Operate locally and remain useful without internet access.
- Keep the production core game-agnostic.
- Make original media immutable by default and destructive actions explicit.
- Allow integrations to be added or removed without coupling the whole workflow to one game or tool.
- Expose clear state and require authorization at boundaries with user, game, network, or publishing impact.

## Proposed modules

### Media capture layer

Represents recording start/stop state, capture health, dropped-frame observations, recording locations, and media file discovery. OBS is the preferred first integration; Steam Game Recording remains a user-operated fallback. Capture tools retain ownership of recording behavior.

### Audio and narration layer

Tracks the relationship between game audio, microphone sources, separate audio tracks, phone-recorded fallback audio, synchronization markers, and non-destructive cleanup outputs. Original narration remains preserved.

### Editing and asset layer

Organizes Kdenlive projects, proxies, Audacity work, thumbnail sources, exports, and verification results. Automation should prepare or validate assets, not silently replace project files or originals.

### Local control interface

A future phone/browser interface may expose recording controls, session markers, approved emotes or macros, and status. It should bind locally by default, authenticate control actions, communicate current state clearly, and fail safely when disconnected. It does not exist yet.

### Integration adapters

Tool adapters isolate OBS and future media-tool protocols. Game adapters isolate optional, reviewed game-specific behavior from the core. An adapter must declare permissions, supported actions, failure behavior, and externally visible effects.

### Workflow and session metadata

Portable metadata may describe sessions, recording files, markers, narration takes, editing state, thumbnail plans, exports, verification, and deferred publishing. Metadata must not contain credentials or make ignored media appear safely backed up.

### Safety and authorization boundaries

Destructive media operations and externally visible actions require preview and explicit human approval. Credentials stay outside tracked files. Game automation, process manipulation, multiplayer behavior, public services, and experimental research require separate review and must not be smuggled through ordinary media adapters.

## Illustrative data flow

```text
Capture + narration
        |
        v
Session metadata --> editing/assets --> local export --> verification
        ^                  ^                                  |
        |                  |                                  v
future local control   tool adapters                    deferred upload
        |
        v
reviewed game-specific adapters (optional and isolated)
```
