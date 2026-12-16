#!/bin/sh
# A private environment in the checkout, no system packages changed.
set -eu
cd "$(dirname "$0")"
python3 -m venv .venv-arm
.venv-arm/bin/python -m pip install -r requirements-arm.txt
.venv-arm/bin/python check.py
