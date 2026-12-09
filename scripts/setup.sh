#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "$0")/.."&& pwd)"

cd "$PROJECT_DIR"

echo "Setting up Drama House Data Platform..."

if ! command -v python3 >/dev/null 2>&1; then
 echo "Python 3 required"
 exit 1
fi

if [ ! -d ".venv" ]; then
 python3 -m venv .venv
fi

source .venv/bin/activate

python -m pip install --upgrade pip
python -m pip install -r requirements.txt

echo "Setup completed successfully!"
echo "Activate using: source .venv/bin/activate"
