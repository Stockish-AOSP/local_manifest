#!/usr/bin/env bash
set -euo pipefail

source build/envsetup.sh
lunch stockish_tapas-user
mka "$@"
