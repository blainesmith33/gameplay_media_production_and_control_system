# Project Boundaries

The project separates ordinary offline media production from integrations and research that carry broader safety, multiplayer, platform, legal, or public impact.

## Safe current work

- Local gameplay and narration recording controlled by the user.
- Non-destructive audio cleanup, video editing, thumbnail creation, export, and VLC review.
- Documentation, templates, read-only environment checks, and creation of ignored local workspace directories.
- Manual deferred upload after human review and when an internet connection is available.
- Performance and microphone tests that do not manipulate the game process.

Safe current work still preserves originals, protects credentials, respects licenses, and requires approval before destructive or externally visible actions.

## Planned integration work

- A local phone/browser control panel for approved recording controls and session markers.
- OBS status and recording control through supported, documented interfaces.
- Previewable media workflow assistance and session metadata.
- Reviewed emote or macro controls that comply with game and multiplayer rules.
- Game-specific adapters whose capabilities and permissions are explicit and bounded.

These are plans, not implemented capabilities. Network exposure, authentication, failure modes, and authorization must be designed before implementation.

## Experimental and high-risk research

Reverse engineering, game-process manipulation, multiplayer exploits or reward manipulation, currency generation, automated or monetized item delivery, Service Bot functionality, public bot services, automated public delivery services, and similar capabilities are outside the current implementation.

Any proposal in this area requires a separate policy and legal review, plus explicit scope, authorization, platform-rule analysis, multiplayer-impact analysis, safety controls, and isolation from the media production system. Listing a possibility on a roadmap does not authorize it. Credential handling and public-service operation also require separate security design and approval.
