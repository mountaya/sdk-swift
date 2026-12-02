#!/usr/bin/env bash
# USAGE-START
# Refuses to run the gate on a toolchain other than the one mise.toml names.
#
#   bash scripts/check-toolchain.sh <swift version> <xcode version>
#
# On Linux mise installs the Swift it pins. On macOS the compiler is Xcode's, which mise cannot
# install, so the Xcode pin is asserted instead (xcode_pinned, in lib/upkeep.sh), and the Swift it
# carries is held to the Swift pin: a gate that passed on another compiler says nothing about this
# one.
# USAGE-END
set -euo pipefail

# shellcheck source=lib/common.sh
. "$(dirname "$0")/lib/common.sh"
# shellcheck source=lib/upkeep.sh
. "$(dirname "$0")/lib/upkeep.sh"
answer_help "$@"
require_cmd swift "Xcode on macOS, or the pinned Swift from mise on Linux"

[ "$#" -eq 2 ] || die "The toolchain check takes the Swift and the Xcode versions mise.toml names." "bash scripts/check-toolchain.sh --help"
swift_version="$1"
xcode_version="$2"

xcode_pinned "$xcode_version"

# The compiler prints 6.4.0 as "6.4" and 6.2.3 as "6.2.3".
reported="$(swift --version 2>&1)"
case "$reported" in
  *"Swift version ${swift_version%.0} "*) ;;
  *)
    die "mise.toml names Swift ${swift_version}, and \`swift --version\` reports: ${reported}" \
      "On macOS, select the Xcode mise.toml names, whose Swift it is: sudo xcode-select -s /Applications/Xcode.app" \
      "On Linux: mise install"
    ;;
esac

ok "The toolchain is the pinned one: Swift ${swift_version}${xcode_said}."
