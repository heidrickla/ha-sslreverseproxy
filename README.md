# SSL Reverse Proxy for Home Assistant

Watch and control an [SSLReverseProxy](https://github.com/heidrickla/SSLReverseProxy) control plane from Home Assistant: the proxy's state and traffic, each server's upstream health, each certificate's expiry, and Reload and Renew.

![The SSL Reverse Proxy device page with the proxy's Reload button, sensors and API key expiry](docs/images/device.png)

## Install

[![Open your Home Assistant instance and open this repository in HACS.](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=heidrickla&repository=ha-sslreverseproxy&category=integration)

Press the button and download SSL Reverse Proxy. HACS asks for a restart afterwards; the Marketplace (2026.11 and later) loads it without one.

Manual install: copy `custom_components/sslreverseproxy/` into your Home Assistant `config/custom_components/` directory and restart.

Then start the setup:

[![Open your Home Assistant instance and start setting up SSL Reverse Proxy.](https://my.home-assistant.io/badges/config_flow_start.svg)](https://my.home-assistant.io/redirect/config_flow_start/?domain=sslreverseproxy)

## Requirements

| Need | Detail |
|---|---|
| Service | An SSLReverseProxy control plane that answers `GET /api/instance` with API version 1. |
| API key | Issued under API keys in SSL Reverse Proxy with the Home Assistant scope (`ServerRead`, `CertRead`, `ProxyReload`, `CertRenew`). A Read only key works without the buttons and actions. |
| Home Assistant | 2026.10 or newer. |

## Setup

| Field | What to enter |
|---|---|
| Address | The control plane's address, for example `https://proxy.example.com`. |
| API key | A key with at least `ServerRead` and `CertRead`. |
| Verify the TLS certificate (Advanced) | On by default; turn off only for a self-signed certificate. |

After setup:

- Reconfigure changes the address, the key and the certificate check.
- A repair issue seven days before the key expires takes a new key.
- There are no other options.

## What you get

One device for the installation, and one under it per server and per certificate the control plane lists.

| Kind | Name | What it shows or does |
|---|---|---|
| sensor | State | Installation: `stopped`, `running`, `faulted`, `unavailable` or `unknown`. |
| binary sensor | Proxy | Installation: on while the proxy runs. |
| sensor | Active rules, Requests (24 h), Requests in flight, Server errors (24 h) | Installation traffic. |
| sensor | Response time, Response time p95 | Installation response times in ms. |
| sensor | Client errors (24 h), Time to first byte, Data received (24 h), Data sent (24 h) | Installation traffic; disabled by default. |
| sensor | API key expires | When the key Home Assistant uses expires. |
| button | Reload | Pushes the stored configuration to the proxy (admin, needs `ProxyReload`). |
| sensor | Status | Server: `active`, `inactive`, `error` or `unknown`. |
| binary sensor | Upstreams | Server: on while fewer upstreams answer than are configured. |
| sensor | Upstreams up, Upstreams, Rules | Server upstream and rule counts. |
| sensor | Expires, Status | Certificate expiry and status (`valid`, `expiring`, `expired`, `issuing`, `failed`, `unknown`). |
| binary sensor | Renewal pending | Certificate renewal in progress. |
| button | Renew | Forces renewal of an ACME-managed certificate (admin, needs `CertRenew`). |
| action | `sslreverseproxy.reload` | Same as the Reload button (admin). |
| action | `sslreverseproxy.renew_certificate` | Same as Renew, for a certificate named by domain (admin). |

Admin means a user who is not an administrator is refused with `Unauthorized`; automations and scripts run it. Full detail is in [docs/reference.md](docs/reference.md).

## Example

A notification when a server's upstreams have been down for five minutes:

```yaml
automation:
  - alias: Upstream down
    triggers:
      - trigger: state
        entity_id: binary_sensor.web_applications_upstreams
        to: "on"
        for: "00:05:00"
    actions:
      - action: notify.notify
        data:
          message: "{{ states('sensor.web_applications_upstreams_up') }} of {{ states('sensor.web_applications_upstreams') }} upstreams answer"
```

## Documentation

| Page | Covers |
|---|---|
| [docs/configuration.md](docs/configuration.md) | Setup screens, key replacement, reconfigure, removal |
| [docs/reference.md](docs/reference.md) | Devices, every entity and action, design notes |
| [docs/examples.md](docs/examples.md) | Automations |
| [docs/troubleshooting.md](docs/troubleshooting.md) | Symptoms and fixes, debug logging, diagnostics |
| [docs/how-it-works.md](docs/how-it-works.md) | Polling intervals, quality scale |
| [docs/development.md](docs/development.md) | Tests, gates and contributing |
| [Issues](https://github.com/heidrickla/ha-sslreverseproxy/issues) | Bug reports and requests |
| [CHANGELOG.md](CHANGELOG.md) | Changes by version |
| [LICENSE](LICENSE) | MIT |
