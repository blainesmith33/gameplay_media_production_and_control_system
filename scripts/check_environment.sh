#!/usr/bin/env bash

set -u

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"

REQUIRED_APPLICATIONS=(
  "OBS Studio|com.obsproject.Studio"
  "Kdenlive|org.kde.kdenlive"
  "Audacity|org.audacityteam.Audacity"
  "GIMP|org.gimp.GIMP"
  "VLC|org.videolan.VLC"
  "Flatseal|com.github.tchx84.Flatseal"
)

OPTIONAL_APPLICATIONS=(
  "LosslessCut|no.mifi.losslesscut"
  "HandBrake|fr.handbrake.ghb"
)

declare -A INSTALLED_VERSIONS=()
missing_required=0

check_application() {
  local requirement="$1"
  local entry="$2"
  local application_name="${entry%%|*}"
  local application_id="${entry#*|}"
  local application_version=""

  if flatpak info --user "$application_id" >/dev/null 2>&1; then
    application_version="${INSTALLED_VERSIONS[$application_id]:-}"
    if [[ -n "$application_version" ]]; then
      printf '[installed] %-10s %s (%s)\n' "$application_name" "$application_id" "$application_version"
    else
      printf '[installed] %-10s %s (version unavailable)\n' "$application_name" "$application_id"
    fi
    return
  fi

  if [[ "$requirement" == "required" ]]; then
    printf '[missing]   %-10s %s (required)\n' "$application_name" "$application_id"
    missing_required=$((missing_required + 1))
  else
    printf '[missing]   %-10s %s (optional)\n' "$application_name" "$application_id"
  fi
}

printf 'Gameplay media environment check\n'
printf 'Repository: %s\n\n' "$REPO_ROOT"

printf 'Available disk space for the repository filesystem:\n'
df -h -- "$REPO_ROOT"
printf '\n'

if ! command -v flatpak >/dev/null 2>&1; then
  printf 'Flatpak command not found; user-installed applications cannot be verified.\n\n'
  printf 'Required applications (current user):\n'
  for application in "${REQUIRED_APPLICATIONS[@]}"; do
    application_name="${application%%|*}"
    application_id="${application#*|}"
    printf '[unverified] %-10s %s (required)\n' "$application_name" "$application_id"
  done

  printf '\nOptional applications (current user):\n'
  for application in "${OPTIONAL_APPLICATIONS[@]}"; do
    application_name="${application%%|*}"
    application_id="${application#*|}"
    printf '[unverified] %-10s %s (optional)\n' "$application_name" "$application_id"
  done

  missing_required=${#REQUIRED_APPLICATIONS[@]}
else
  while IFS=$'\t' read -r application_id application_version; do
    INSTALLED_VERSIONS["$application_id"]="$application_version"
  done < <(flatpak list --user --app --columns=application,version 2>/dev/null)

  printf 'Required applications (current user):\n'
  for application in "${REQUIRED_APPLICATIONS[@]}"; do
    check_application "required" "$application"
  done

  printf '\nOptional applications (current user):\n'
  for application in "${OPTIONAL_APPLICATIONS[@]}"; do
    check_application "optional" "$application"
  done
fi

printf '\n'
if (( missing_required > 0 )); then
  printf 'Environment check failed: %d required application(s) missing or unverifiable.\n' "$missing_required"
  exit 1
fi

printf 'Environment check succeeded: all required applications are installed for the current user.\n'
