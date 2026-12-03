# How it works

## How it updates

| What | Interval |
|---|---|
| Proxy status, servers, traffic and the key's record | 60 s |
| Certificates | 15 min |

The control plane keeps traffic as 24-hour aggregates, so the counts cover the last 24 hours and a faster poll adds nothing. A failed poll marks that poll's entities unavailable; the failure and the recovery are each logged once. Buttons and actions refresh their entities after they run. Every id the control plane returns (instance, server, certificate, API key) is read as a UUID, and an answer holding another form is refused as malformed.

## Quality scale

Built to Home Assistant's Integration Quality Scale, tracked rule by rule in [`quality_scale.yaml`](../custom_components/sslreverseproxy/quality_scale.yaml). All 54 rules are met; the six that do not apply are marked `exempt` with the reason. `tools/validate_local.py` checks the file against the pinned rule list and refuses a rule marked `done` that the repository contradicts. The scale is a core-integration concept; a custom integration builds to the rules and is not scored.

Changes are listed in [CHANGELOG.md](../CHANGELOG.md).
