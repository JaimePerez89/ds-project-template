#!/usr/bin/env bash
# init-project.sh
#
# Bootstrap a new project from WSL/Ubuntu (or any POSIX shell).
# Creates/activates a conda environment named after the current folder,
# then configures poetry with package-mode=false and installs dependencies.

set -euo pipefail

# 0. project folder name
proj=$(basename "$PWD")

# 1. (optional) rewrite environment.yml with the correct name
#    uncomment if you want the file itself to track the real environment name
# sed -i "s/^name:.*/name: $proj/" environment.yml

# 2. create the conda environment
conda env create -n "$proj" -f environment.yml

# 3. activate it
# note: in a script this may not persist to the parent shell; run the script
# with `source ./init-project.sh` if you want the activation to stick.
conda activate "$proj"

# 4. start poetry; -n answers “no” to all questions so you get a minimal pyproject
poetry init -n

# 5. set package-mode=false (equivalent to editing pyproject.toml yourself)
FILE="pyproject.toml"

if ! grep -q "\[tool.poetry\]" "$FILE"; then
    {
        echo ""
        echo "[tool.poetry]"
        echo "package-mode = false"
    } >> "$FILE"
fi

# 6. install
poetry install

# 7. check
poetry env info
