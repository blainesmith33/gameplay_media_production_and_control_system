# Local Production Workspace

Run `scripts/initialize_local_workspace.sh` to safely ensure these local directories exist:

- `recordings/` — original local gameplay captures
- `narration/` — original and deliberately named working narration files
- `projects/` — local editor projects and related working data
- `proxies/` — replaceable editing proxies
- `thumbnails/` — working and exported thumbnail assets
- `exports/` — locally rendered videos awaiting review or publishing
- `archive/` — deliberately archived production materials

These directories and their contents are intentionally excluded from Git because media is large, often machine-specific, and may contain private gameplay or narration. This README remains tracked. Git exclusion is not a backup: establish a separate backup plan for irreplaceable recordings and project assets.

The initializer only creates missing directories. It never removes, empties, overwrites, or renames existing content. Other tools and humans must follow the same preservation rule for original media.
