# Offline Production Workflow

The baseline workflow is designed to finish a verified video without requiring an internet connection:

```text
NMS
  -> local recording
  -> narration cleanup
  -> video editing
  -> thumbnail creation
  -> local export
  -> VLC verification
  -> later upload when connected
```

The same sequence should work for other games; NMS is simply the first test case.

## Workflow

1. Plan the session with `templates/recording-session-notes.md` and confirm disk space.
2. Record gameplay locally. Prefer OBS with separable game-audio and narration tracks; use Steam Game Recording if OBS overhead is unsuitable.
3. Preserve the original capture. Copy or derive working media deliberately; never let cleanup overwrite originals.
4. Clean a narration working copy in Audacity as needed, retaining natural dynamics and synchronization.
5. Assemble the video in Kdenlive, using proxies if validated and useful on the Steam Deck.
6. Create the thumbnail in GIMP and retain editable source material locally.
7. Export locally. LosslessCut may handle suitable simple trims; HandBrake may produce a deliberate delivery encode when needed.
8. Watch the entire export in VLC and inspect picture, audio balance, synchronization, transitions, titles, and ending.
9. Record publishing metadata and keep the verified export ready for a later connection. Upload only after explicit human review.

## Offline-readiness checklist

- [ ] Sufficient free space exists for capture, proxies, project files, and export.
- [ ] The intended recording application starts and sees the expected capture/audio sources.
- [ ] Game audio and microphone routing are understood.
- [ ] A fallback recorder is available if the preferred path fails.
- [ ] Session notes and naming choices are prepared locally.
- [ ] Kdenlive, Audacity, GIMP, and VLC are available without downloads.
- [ ] Any required fonts, music, images, and other licensed assets are already local.
- [ ] Export destination has enough space and will not overwrite an existing file.
- [ ] Original recordings have a preservation and backup plan.
- [ ] Upload credentials are not needed for any production step and are not stored in this repository.
