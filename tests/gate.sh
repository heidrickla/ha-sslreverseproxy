#!/usr/bin/env bash
# Runs one gate inside the test venv: pytest, mypy, ruff or validate, as the Tests workflow runs it.
# Usage: bash tests/gate.sh <gate>. The venv holds the Tests workflow's pins.
set -euo pipefail
cd "$(dirname "$0")/.."
VENV="${SSLRP_VENV:-$HOME/venvs/ha-sslreverseproxy}/bin"
case "${1:?gate name}" in
  pytest)
    # Both suites measure into one coverage file; the second run is the gate.
    COVERAGE_FILE="$(mktemp -d)/.coverage"
    export COVERAGE_FILE
    trap 'rm -rf "$(dirname "$COVERAGE_FILE")"' EXIT
    "$VENV/python" -m pytest tests/test_models.py tests/test_api.py -p no:homeassistant --cov=custom_components/sslreverseproxy --cov-report=
    "$VENV/python" -m pytest tests/ha --cov=custom_components/sslreverseproxy --cov-append --cov-report=term-missing --cov-fail-under=95
    ;;
  mypy) "$VENV/python" -m mypy custom_components/sslreverseproxy ;;
  ruff)
    "$VENV/python" -m ruff check .
    "$VENV/python" -m ruff format --check .
    ;;
  validate) "$VENV/python" tools/validate_local.py ;;
  *) echo "unknown gate: $1" >&2; exit 2 ;;
esac
