# Software Environment

The workstation's documented media stack is free and local-first. Version numbers are intentionally omitted because installed versions change; `scripts/check_environment.sh` reports the current Flatpak versions when available.

## Installed applications

| Application | Flatpak ID | Role |
| --- | --- | --- |
| OBS Studio | `com.obsproject.Studio` | Primary local gameplay recording and separate-track audio capture candidate |
| Kdenlive | `org.kde.kdenlive` | Nonlinear editing, timeline assembly, titles, audio mix, and export |
| Audacity | `org.audacityteam.Audacity` | Narration inspection, repair, cleanup, and working-copy export |
| GIMP | `org.gimp.GIMP` | Thumbnail composition and reusable raster assets |
| VLC | `org.videolan.VLC` | Independent playback and final exported-video review |
| Flatseal | `com.github.tchx84.Flatseal` | Inspection and deliberate adjustment of Flatpak permissions when required |
| LosslessCut | `no.mifi.losslesscut` | Optional quick trimming and compatible loss-minimizing cuts |
| HandBrake | `fr.handbrake.ghb` | Optional delivery transcoding, compression experiments, and compatibility encodes |

Steam Game Recording is built into Steam rather than represented by a Flatpak ID. It provides a potentially lower-overhead gameplay capture fallback.

## Environment handling

- The environment check is read-only: it does not install, update, launch, or configure applications.
- OBS, Kdenlive, Audacity, GIMP, VLC, and Flatseal are treated as the required core applications for the documented workstation workflow.
- LosslessCut and HandBrake are reported as optional; their absence does not make the environment check fail.
- Flatpak settings, device names, filesystem paths, and permissions can be machine-specific. Only reviewed, portable exports belong in `config/`.
- Credentials, stream keys, and publishing tokens never belong in the repository.
