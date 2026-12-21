#!/bin/bash
set -e
DEVICE=AcerOne8T482L
VENDOR=acer
INITIAL_COPYRIGHT_YEAR=2026
MY_DIR="${BASH_SOURCE%/*}"; [[ -d "$MY_DIR" ]] || MY_DIR="$PWD"
LINEAGE_ROOT="$MY_DIR"/../../..
HELPER="$LINEAGE_ROOT"/vendor/lineage/build/tools/extract_utils.sh
[ -f "$HELPER" ] || { echo "Missing $HELPER"; exit 1; }
source "$HELPER"
setup_vendor "$DEVICE" "$VENDOR" "$LINEAGE_ROOT"
write_headers
write_makefiles "$MY_DIR"/proprietary-files.txt true
write_footers
