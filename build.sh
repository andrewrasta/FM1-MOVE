#!/bin/sh
# Build the firmware:
#   ./build.sh                        FM-1 -> build/felucca.fwsc
#   ./build.sh smk37 [pro|elite|mke]  M-Vave SMK-37 -> build/fm1-move-smk37[-elite|-mke].fwsc
#   ./build.sh smk37 all              all three SMK-37 model packages
#   ./build.sh clean                  remove build/
# See tools/build.py and BUILDING.md.
set -e
cd "$(dirname "$0")"
case "${1:-}" in
    fm1|smk37)
        export BOARD="$1"; shift
        case "${1:-}" in
            pro|elite|mke) export MODEL="$1"; shift ;;
            all)
                shift
                for m in pro elite mke; do
                    MODEL="$m" "${PYTHON:-python3}" tools/build.py "$@"
                done
                exit 0 ;;
        esac ;;
esac
exec "${PYTHON:-python3}" tools/build.py "$@"
