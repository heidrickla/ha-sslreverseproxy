# Contributing

Issues and pull requests are welcome at [github.com/heidrickla/ha-sslreverseproxy](https://github.com/heidrickla/ha-sslreverseproxy/issues). A pull request passes the checks below and keeps the README's entity, action and troubleshooting tables in step with the code.

## Layout

- `custom_components/sslreverseproxy/api.py` and `models.py` import nothing from Home Assistant. `tests/test_api.py` and `tests/test_models.py` run them on a bare interpreter against `tests/fixtures/`, which are answers recorded from a control plane running its demo data, with documentation addresses only.
- `tests/ha/` covers the Home Assistant layer against the same recorded answers. The GitHub Tests workflow runs both suites on Home Assistant 2026.10.2 (pytest-homeassistant-custom-component 0.13.373) on Python 3.14, measured into one coverage figure that fails under 95%, with mypy in strict mode. `tests/ha/test_actions.py` presses every entity the integration creates through every action of its domain, and calls every action of the integration, as a user who is not an administrator; each must be refused before anything but a read reaches the control plane, and every entity class the platforms define must be among those created. The same file calls the client directly with every kind of caller and checks that each write carries its own call's context. `tests/test_api.py` checks that only the client's request method touches the HTTP session.
- `python tools/validate_local.py` is the offline half of the hassfest and HACS checks plus the cross-file checks: every user-facing exception has a translation key, every action registers as an administrator action, every button press method checks the user before anything else, and the published tree carries no private address or listed development host name (`HA_DEV_HOST_NAMES`, comma separated).
- `python tools/make_brand.py` regenerates the brand images and checks their sizes and transparency.

Each check as the Tests workflow runs it:

```bash
python -m pytest tests/test_models.py tests/test_api.py -p no:homeassistant
python -m pytest tests/ha
python -m ruff check .
python -m ruff format --check .
python -m mypy custom_components/sslreverseproxy
python tools/validate_local.py
```

## Test environment

Python 3.14 and the Tests workflow's pins:

```bash
python3.14 -m venv ~/venvs/ha-sslreverseproxy
~/venvs/ha-sslreverseproxy/bin/python -m pip install "mypy==1.18.2" "ruff==0.15.21" "pytest-homeassistant-custom-component==0.13.373"
```

`bash tests/gate.sh <ruff|mypy|pytest|validate>` runs one check in that venv (`SSLRP_VENV` names another). `gates.toml` lists which check each changed path needs.

## Commits

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/): `type(scope): description`, for example `fix(api): refuse a non-UUID certificate id`. Changes go in [CHANGELOG.md](../CHANGELOG.md).
