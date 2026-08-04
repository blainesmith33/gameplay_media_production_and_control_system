# Recording and Narration Plan

This is a test plan, not a final recording profile. Do not lock final OBS resolution, encoder, bitrate, frame-rate, or audio settings until they have been tested on this Steam Deck with NMS.

## Preferred path: OBS with separate tracks

Use OBS Studio as the first candidate because it can keep game audio and live narration separable for editing. A proposed recording profile should:

- capture gameplay to a local, interruption-tolerant container supported by the editing workflow;
- place game audio and microphone narration on distinct tracks whenever routing permits;
- optionally include a convenience mix only after verifying that it does not replace isolated tracks;
- record to `production/recordings/` and preserve that original file;
- favor stable game performance and reliable audio over untested quality targets.

Exact settings remain undecided until measurement. Any portable OBS exports added later must be reviewed for machine paths, device identifiers, stream keys, or other secrets.

## Lower-overhead fallback: Steam Game Recording

If OBS causes unacceptable frame-time, battery, thermal, storage, or encoder impact, use built-in Steam Game Recording for gameplay. Document whether microphone capture and audio separation meet the editing needs. It is a valid production fallback, not evidence that OBS settings have been validated.

## Narration fallback: phone recording

When local microphone routing or performance is unsuitable, record narration on a phone:

1. Start gameplay video and phone audio recording.
2. Make one clear synchronization clap visible or audible to both recordings near the start.
3. Avoid changing the phone's position or input mode during the take.
4. Transfer the audio locally, preserve the original, and align a working copy to the clap in the editor.

## Required five-minute baseline test

Record approximately five minutes of representative NMS play while speaking at real narration level. Include movement, visually complex gameplay, menus, quiet speech, and louder speech when practical.

Inspect and record:

- game responsiveness, frame pacing, and obvious capture overhead;
- dropped or duplicated frames and audio discontinuities;
- microphone clarity, noise, plosives, clipping, and room/handling sound;
- relative game/narration levels and whether tracks are truly separate;
- audio/video synchronization at the beginning and end;
- file integrity, file size, editability, and VLC playback;
- available disk space before and after capture.

Only after this test should a candidate OBS profile be documented. Repeat the test after material setting changes.
