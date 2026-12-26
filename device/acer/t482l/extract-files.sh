#!/bin/bash
set -e
DEVICE=AcerOne8T482L
VENDOR=acer
MY_DIR="${BASH_SOURCE%/*}"; [[ -d "$MY_DIR" ]] || MY_DIR="$PWD"
LINEAGE_ROOT="$MY_DIR"/../../..
HELPER="$LINEAGE_ROOT"/vendor/lineage/build/tools/extract_utils.sh
[ -f "$HELPER" ] || { echo "Missing $HELPER"; exit 1; }
source "$HELPER"
CLEAN_VENDOR=true; KANG=; SECTION=
while [ "$#" -gt 0 ]; do case "$1" in
  -n|--no-cleanup) CLEAN_VENDOR=false ;;
  -k|--kang) KANG="--kang" ;;
  -s|--section) SECTION="$2"; shift; CLEAN_VENDOR=false ;;
  *) SRC="$1" ;; esac; shift; done
[ -z "$SRC" ] && SRC=adb
setup_vendor "$DEVICE" "$VENDOR" "$LINEAGE_ROOT" false "$CLEAN_VENDOR"
extract "$MY_DIR"/proprietary-files.txt "$SRC" "$KANG" --section "$SECTION"
"$MY_DIR"/setup-makefiles.sh
