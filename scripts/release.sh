#!/usr/bin/env bash
# USAGE-START
# Releases sdk-swift: the annotated tag v<X.Y.Z> on the commit CI passed, noted with its
# CHANGELOG.md section, pushed to the repository on Entire, then the wait for the public mirror on
# GitHub, which SwiftPM resolves every release from and where mirror.yml makes its GitHub Release.
# The tag is the publish: it versions the five products together, and no registry holds them but
# the mirror.
#
#   mise run release <X.Y.Z> [--yes]
#   mise run release <X.Y.Z> --check
#   mise run release <X.Y.Z> --credentials
#   mise run release <X.Y.Z> --devices
#
# <X.Y.Z> is the version `ClientIdentification.version` and the README's install lines name, with
# a dated CHANGELOG.md section (`mise run version <X.Y.Z>` writes all three), past the newest `v*`
# tag here, on Entire and on the mirror. The release runs from `main`, clean, at the commit
# Entire's `main` is at, on which CI finished green, every sibling clean at its pin. CI runs the
# Linux part of the gate; the release runs the rest, `mise run ci:local` (Xcode's builds, the
# simulator's suites, the app's size), once per commit, before it tags, and starts the simulator it
# runs on where it is not running: the one mise.toml names, ios_simulator on ios_runtime. It asks
# before it does anything; --yes answers yes. --check runs every check, says what a release would
# do, and changes nothing. --credentials checks the credentials a release needs: none, for this
# repository. --devices starts the simulator ci:local runs on, where it is not running and ci:local
# has not passed on the commit, and does nothing else: the workspace's release runs it first. Run
# again after a stop, it resumes: ci:local passed on the commit, and the tag made here, on Entire
# or on the mirror, are each taken as done. It makes no commit and pushes no branch. The
# repository on Entire is the remote `origin`; RELEASE_ENTIRE_REMOTE names another, and
# RELEASE_MIRROR_URL another mirror, for a test.
# USAGE-END
#
# The checks refuse, all of them told together and each with what to do: what release_checks
# refuses (no clean `main` at the commit Entire's `main` is at, a tag here, on Entire or on the
# mirror other than on this commit, a version not newer than every `v*` tag, no green CI run on
# the commit); a version other than the one every request names, `ClientIdentification.version`,
# or than the README's install lines; no dated CHANGELOG.md section for it; a sibling not clean at
# the commit siblings.lock pins; a licence text that differs from sdk-typescript's bytes; and, where
# ci:local has not passed on the commit, no simulator of the name and runtime mise.toml names among
# those Xcode offers here (release_simulator_refusal, which starts nothing). Then,
# once it has said what it will do and been answered: `mise run disk:check`, the simulator the
# device suites run on started where it is not running (release_start_simulator, which stops the
# release where it cannot start it), and `CI=true mise run ci:local`, unless ci:local passed here
# on the commit already, the tree held to be as clean after it (release_ci_local); the tag, unless
# it is here already; its push alone to Entire, unless Entire holds it; and the wait, ten minutes at
# most, until mirror.yml has mirrored it. The command line, the siblings, the licence and ci:local
# are every SDK's, in lib/release.sh.
set -euo pipefail

# shellcheck source=lib/common.sh
. "$(dirname "$0")/lib/common.sh"
# shellcheck source=lib/release.sh
. "$(dirname "$0")/lib/release.sh"
answer_help "$@"
require_cmd git "git, which comes with Xcode's command line tools: xcode-select --install"
require_cmd awk "awk, which comes with the operating system"
require_cmd cmp "cmp, which comes with the operating system"
require_cmd sed "sed, which comes with the operating system"
require_cmd mise "mise: sh .agents/setup installs it"

cd "$(dirname "$0")/.."

release_args devices "$@"
version="$release_version"

# The device suites (`mise run test:device`, which ci:local runs) run on the simulator mise.toml
# names, at the iOS runtime it names. Once ci:local passed on the commit, nothing the release does
# needs it, so nothing starts it.
simulator="$(release_mise_value ios_simulator)"
runtime="$(release_mise_value ios_runtime)"

# --devices: the simulator alone, which the workspace's release starts before it runs any release,
# so it has booted by the time ci:local runs on it.
[ "$release_opt_devices" -eq 0 ] || release_devices release_start_simulator

[ -n "$version" ] || die "The release takes the version it releases." "mise run release <X.Y.Z>, such as: mise run release 0.2.0"
entire="${RELEASE_ENTIRE_REMOTE:-origin}"
tag="v$version"
if [ "$release_opt_credentials" -eq 1 ]; then
  ok "A release of sdk-swift needs no credential beyond Entire's login: the tag is its publish."
  exit 0
fi
# What the person runs to put the version in the files, and what follows it, which most refusals
# end on.
rewrite="mise run version $version, commit it as \"version: Release $tag\", push main, then run the
  release again once CI passed."

release_checks "$entire" "$version"
short="$(printf '%s' "$release_head" | cut -c1-12)"

if release_is_version "$version"; then
  # Every request names the package's version (`X-Mountaya-Client`), written once in the source,
  # so the release is that version, or the tag and what the requests say part ways. BoundaryTests
  # reads the line as this does.
  identification="Sources/MountayaClient/Sending/Rules/ClientIdentification.swift"
  stated="$(sed -nE 's/^[[:space:]]*static let version = "([^"]*)"[[:space:]]*$/\1/p' "$identification" 2>/dev/null | sed -n 1p || true)"
  if [ -z "$stated" ]; then
    release_refuse "$identification holds no \`static let version = \"<X.Y.Z>\"\`, so nothing says which
version every request names.

  Fix: $rewrite"
  elif [ "$stated" != "$version" ]; then
    release_refuse "Every request names version $stated (\`ClientIdentification.version\`), and the release is
$version, so the tag and what the requests say would part ways.

  Fix: $rewrite"
  fi

  # The README's install lines depend on the package from the release they were written against,
  # as `mise run version` writes them.
  install='.package(url: "https://github.com/mountaya/sdk-swift", from: "'
  named="$(awk -v prefix="$install" '
    {
      at = index($0, prefix)
      if (at == 0) next
      rest = substr($0, at + length(prefix))
      print FNR ": " substr(rest, 1, index(rest, "\"") - 1)
    }
  ' README.md 2>/dev/null || true)"
  stale="$(printf '%s\n' "$named" | awk -v version="$version" 'NF && $2 != version { print "  README.md:" $0 }')"
  if [ -z "$named" ]; then
    release_refuse "README.md holds no install line, \`$install$version\")\`, so a reader would not know
which release to depend on.

  Fix: $rewrite"
  elif [ -n "$stale" ]; then
    release_refuse "README.md's install lines name another version than $version, the one each line's
number names after it:
$stale

  Fix: $rewrite"
  fi

  if [ ! -f CHANGELOG.md ]; then
    release_refuse "CHANGELOG.md is missing, so the release would say nothing of what it carries.

  Fix: write CHANGELOG.md with an \`## [Unreleased]\` section holding the notes, then $rewrite"
  elif ! release_dated CHANGELOG.md "$version"; then
    release_refuse "CHANGELOG.md has no dated section for $version, so the tag would say nothing of what it
carries.

  Fix: $rewrite"
  fi
fi

# The siblings the gate reads beside this checkout, each clean at the commit siblings.lock pins, so
# ci:local runs on what CI tested this commit against, and the licence the products ship.
release_siblings_at_pins
release_licence LICENSE.txt
release_licence LICENCE.fr.txt

# The simulator ci:local runs the device suites on, asked of xcrun without starting it, where ci:local
# has not passed on the commit: one Xcode does not offer here stops the release before it asks or
# runs anything. It is started once answered (release_start_simulator).
release_ran ci-local "$release_head" || release_simulator_refusal

release_refused "sdk-swift $version"

# Where each step stands, read from the clone and the remotes, so a release run again says what is
# left of it.
ran=0
release_ran ci-local "$release_head" && ran=1
here_tag="$(git rev-parse -q --verify "refs/tags/$tag" 2>/dev/null || true)"
entire_tag="$(release_remote_tag "$entire" "$tag")"

echo ""
echo "${PF_BOLD}The release of sdk-swift $version:${PF_RESET}"
if [ "$ran" -eq 1 ]; then
  echo "  1. ci:local passed here on $short already: not run again."
else
  echo "  1. mise run disk:check, the iOS simulator $simulator (iOS $runtime) started where it is not"
  echo "     running, then CI=true mise run ci:local on $short: the part of the gate CI cannot run,"
  echo "     Xcode's builds, the simulator's suites and the app's size."
fi
if [ -n "$here_tag" ]; then
  echo "  2. $tag is tagged here already, on $short: kept."
else
  echo "  2. The annotated tag $tag on $short, noted with its CHANGELOG.md section."
fi
if [ -n "$entire_tag" ]; then
  echo "  3. $entire holds $tag already: nothing to push."
else
  echo "  3. $tag pushed alone to $entire ($(git remote get-url "$entire")): main is there already."
fi
echo "  4. A wait until the mirror, $RELEASE_MIRROR, lists it: mirror.yml pushes it there and makes its"
echo "     GitHub Release, and SwiftPM resolves the release from there."
echo ""
if [ "$release_opt_check" -eq 1 ]; then
  ok "Every check passed: nothing was run, tagged or pushed."
  exit 0
fi
release_confirm "sdk-swift $version" "$release_opt_yes"

release_lock
# The part of the gate CI cannot run; the simulator is started before ci:local, which builds for
# half an hour before its device suites run on it, and one that cannot start stops the release here.
release_ci_local release_start_simulator

notes="$(mktemp)"
release_notes CHANGELOG.md "$version" >"$notes"
release_tag "$tag" "sdk-swift $version" "$notes"
rm -f "$notes"
release_push_tag "$entire" "$tag"
release_wait_mirror "$tag"

echo ""
ok "Released sdk-swift $version: SwiftPM resolves it from the mirror, .package(url: \"$RELEASE_MIRROR\", from: \"$version\"), and its GitHub Release is $RELEASE_MIRROR/releases/tag/$tag"
