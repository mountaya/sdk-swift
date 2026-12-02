#!/usr/bin/env bash
# Stops the gate before it starts where the disk it builds on lacks room for it. A build that runs
# the disk out of space fails part-way, can leave a file it was writing cut short, and stops every
# other program on the machine that writes.
#
#   bash scripts/check-disk.sh
#
# A first gate writes about 25 GB under `.build`, with the Linux images and the simulator's data on
# top, so it asks for 35 GB free where `.build/platforms` does not exist yet. A later gate rewrites
# what it built in place and asks for 15 GB. The disk is the one the repository's root is on;
# MOUNTAYA_MIN_FREE_GB, when set, asks for that many instead, and under CI the runner is sized for
# the gate, so the check passes saying so (check_disk, in lib/upkeep.sh). Short of room, it names
# what frees some: `mise run clean`, inside the repository, and `mise run clean:toolchains`, the
# Linux images of a Swift no checkout pins any more, which is the person's to run; and the caches
# outside it that are safe to delete, each with what deleting it costs: SwiftPM's, which the next
# build fills again from the network, and Xcode's DerivedData, which no task of the gate builds in
# (each xcodebuild run keeps its own under `.build`).
set -euo pipefail

# shellcheck source=lib/common.sh
. "$(dirname "$0")/lib/common.sh"
# shellcheck source=lib/upkeep.sh
. "$(dirname "$0")/lib/upkeep.sh"
answer_help "$@"

# What `.build` holds now, which the step that deletes it names. Measured only where it exists, and
# not under CI, which checks nothing.
built_kb=0
if [ -z "${CI:-}" ] && [ -d "$upkeep_root/.build" ]; then
  built_kb="$(du -sk "$upkeep_root/.build" | awk '{ print $1 }' || true)"
fi

check_disk 35 15 .build/platforms \
  "mise run clean -- --dry-run          # what the builds left behind and no longer use" \
  "mise run clean -- --all              # every build directory, .build ($(human "${built_kb:-0}") now): the next gate, the release's ci:local among them, builds it all again" \
  "mise run clean:toolchains            # yours to run: the Linux images of a Swift no checkout pins; -- --yes deletes them" \
  "Safe to delete too, since the release fills each again by itself or never reads it:" \
  "  ~/Library/Caches/org.swift.swiftpm  # SwiftPM's caches: the next build clones the pinned packages and downloads MapLibre's binary again" \
  "  ~/Library/Developer/Xcode/DerivedData # Xcode's own builds: the gate builds under .build, so the release loses nothing; Xcode builds again a project you open"
