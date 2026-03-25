#!/bin/sh

set -e

echo "Running pre-start package install..."

for dir in ../packages/*; do
    src_dir="$dir/source/$(basename $dir)";
    echo $src_dir

    if [ -f "$src_dir/setup.py" ] || [ -f "$src_dir/pyproject.toml" ]; then
        echo "Installing $dir in editable mode..."
        /workspace/isaaclab/_isaac_sim/python.sh -m pip install -e "$src_dir"
    else
        echo "Skipping $src_dir (no setup.py or pyproject.toml found)"
    fi
done

echo "Invoke command"
exec "$@"
