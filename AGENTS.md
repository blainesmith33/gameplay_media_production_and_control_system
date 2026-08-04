# Repository Instructions for Codex

These instructions apply throughout this repository.

## Protect user work

- Inspect the repository and Git status before editing. Preserve user files, existing configuration, and unrelated work.
- Never delete, empty, overwrite, rename, move, or transcode original recordings automatically.
- Treat everything under `production/` as potentially irreplaceable user media, even when it is ignored by Git.
- Make additive, reversible changes where possible. Ask for explicit human approval before any destructive action.
- Require explicit human approval before externally visible actions, including uploads, publishing, streaming, messages, service changes, or remote API calls that mutate state.
- Do not commit, push, create a remote, or change repository history unless explicitly instructed.

## Development approach

- Prefer free, open-source, local-first tools and workflows.
- Keep generated media, proxies, exports, logs, secrets, credentials, and machine-specific configuration out of Git.
- Do not select a programming framework until the requirements for the local control interface and integrations justify that choice.
- Keep the core game-agnostic. Put game-specific behavior behind explicit adapters.
- Treat game automation, process manipulation, multiplayer behavior, public-service functionality, credentials, and externally delivered rewards or items as separately governed work requiring explicit review and approval.
- Do not implement reverse engineering, exploits, currency generation, public bot/delivery services, or game-process manipulation as incidental features.

## Documentation and verification

- Keep documentation honest about what exists, what is planned, and what is only proposed or experimental.
- Do not fabricate configurations, test results, application versions, integrations, or capabilities.
- Verify changed scripts with appropriate syntax checks and run non-destructive tests when practical.
- Review the resulting diff and status before reporting completion, and disclose checks that could not run or did not pass.
