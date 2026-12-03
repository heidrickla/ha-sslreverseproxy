# Configuration

## Quick start

1. Press the install button in the [README](../README.md#install) and download SSL Reverse Proxy.
2. Press the setup button, enter the control plane's address (for example `https://proxy.example.com`) and an API key with the Home Assistant scope, and press Submit.
3. Open Settings, Devices & services, SSL Reverse Proxy. The installation's device shows State `Running`, the request and response-time sensors and a Reload button, as in the README's picture; one device per server and certificate sits under it.

## Requirements

- Home Assistant 2026.10 or later.
- An SSLReverseProxy control plane that answers `GET /api/instance` with API version 1.
- An API key. In SSL Reverse Proxy, open API keys, choose New key, pick the Home Assistant scope and a lifetime (1, 7, 30, 90 or 365 days). The Home Assistant scope grants `ServerRead`, `CertRead`, `ProxyReload` and `CertRenew`. A Read only key works too, without the buttons and actions.

## Installation

[![Open your Home Assistant instance and open this repository in HACS.](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=heidrickla&repository=ha-sslreverseproxy&category=integration)

1. Press the button above. HACS (Home Assistant 2026.10) or the Marketplace (2026.11 and later) opens this repository and offers to add it. Download it; HACS asks for a restart afterwards, the Marketplace loads it without one.
2. Press this button to start the setup:

[![Open your Home Assistant instance and start setting up SSL Reverse Proxy.](https://my.home-assistant.io/badges/config_flow_start.svg)](https://my.home-assistant.io/redirect/config_flow_start/?domain=sslreverseproxy)

![The Connect to SSL Reverse Proxy setup screen asking for the address and API key](images/setup.png)

![The setup screen shown when the control plane refuses the key](images/api-key.png)

The setup has one screen, and a second only when the key is the problem:

1. Connect to SSL Reverse Proxy: enter the control plane's address and the API key, then press Submit.
2. Issue a key for Home Assistant: shown only when the address answered but refused the key, or the key lacks `ServerRead` or `CertRead`. It says how to issue one with the Home Assistant scope; enter the new key and press Submit to check it again. The address and certificate check you entered are kept.

The Advanced section of the first screen holds Verify the TLS certificate, on by default; turn it off only for a control plane with a self-signed certificate.

Without the buttons: in HACS (Settings, Marketplace from 2026.11), add `https://github.com/heidrickla/ha-sslreverseproxy` as a custom repository of type Integration and download SSL Reverse Proxy, restarting if asked; then Settings, Devices & services, Add integration, SSL Reverse Proxy. Manual install: copy `custom_components/sslreverseproxy/` into your Home Assistant `config/custom_components/` directory and restart.

### Installation parameters

| Field | Meaning |
|---|---|
| Address | The control plane's address, for example `https://proxy.example.com`. A trailing `/api` is removed. User names, queries and fragments are refused. |
| API key | A key with at least `ServerRead` and `CertRead`. |
| Verify the TLS certificate (Advanced) | On by default. Turn it off only for a self-signed certificate. |

Setup reads `/api/instance` and `/api/whoami` before the entry is created. An unreachable address and an unsupported API version are shown on the first screen; a refused key and a key without `ServerRead` and `CertRead` lead to the key step. The flow only reads; it never reloads or renews. The installation's instance id is the entry's unique id: adding an installation that is already configured updates the existing entry. The key is never sent back to the form.

### Reconfiguring

Settings -> Devices & Services -> SSL Reverse Proxy -> Reconfigure changes the address, the key and the certificate check. Its Advanced section opens while the certificate check is off, and on an error. A blank key keeps the current one. The address must answer as the same installation. There are no options beyond these.

### Replacing the key

- A key the control plane refuses (revoked, expired, or missing `ServerRead` or `CertRead`) stops polling and starts reauthentication, which asks for a new key.
- Seven days before the key expires, a repair issue names the key and its expiry. Its fix takes the new key, checks it, and reloads the entry. Rotate on SSL Reverse Proxy's API keys page issues a replacement that starts from the old key's owner, scope and lifetime.
- Every route that takes a new key checks that the address still answers as the installation the entry was set up for.

The grants are read when the entry loads: after widening a key's scope, reload the entry to get the Reload and Renew buttons.

### Removing it

Settings -> Devices & Services -> SSL Reverse Proxy -> Delete. That removes the entry, its devices and every entity. Then revoke the key in SSL Reverse Proxy under API keys. A server or certificate device whose server or certificate the control plane no longer lists can also be deleted from its device page; the installation's device and listed ones cannot.
