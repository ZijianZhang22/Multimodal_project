#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for name in run_pivot_fusion run_oeaa_cifar run_bags; do
    echo "Checking $name"
    "${PYTHON:-python3}" "missing_visual_multipath/$name.py" --self-test
done
echo "Alignment checks passed."
