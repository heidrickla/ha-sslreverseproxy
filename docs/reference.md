# Reference

## What you get

| Device | One per | Model |
|---|---|---|
| The installation, named after its host | config entry | the proxy engine (`caddy`) |
| A server | server the control plane lists | the server's operating system |
| A certificate | certificate the control plane lists | the issuer |

Server and certificate devices sit under the installation's device. They appear and disappear with the control plane's lists.

| Entity | Device | Type | Default |
|---|---|---|---|
| State | installation | sensor, enum: `stopped`, `running`, `faulted`, `unavailable`, `unknown` | enabled |
| Proxy | installation | binary sensor, running | enabled |
| Active rules | installation | sensor | enabled |
| Requests (24 h) | installation | sensor | enabled |
| Requests in flight | installation | sensor | enabled |
| Server errors (24 h) | installation | sensor, 5xx responses | enabled |
| Client errors (24 h) | installation | sensor, 4xx responses | disabled |
| Response time, Response time p95 | installation | sensor, ms | enabled |
| Time to first byte | installation | sensor, ms | disabled |
| Data received (24 h), Data sent (24 h) | installation | sensor, MB | disabled |
| API key expires | installation | sensor, timestamp, diagnostic | enabled |
| Reload | installation | button | with `ProxyReload` |
| Status | server | sensor, enum: `active`, `inactive`, `error`, `unknown` | enabled |
| Upstreams | server | binary sensor, problem: on while fewer upstreams answer than are configured | enabled |
| Upstreams up | server | sensor | enabled |
| Upstreams, Rules | server | sensor, diagnostic | enabled |
| Expires | certificate | sensor, timestamp | enabled |
| Status | certificate | sensor, enum: `valid`, `expiring`, `expired`, `issuing`, `failed`, `unknown` | enabled |
| Renewal pending | certificate | binary sensor, diagnostic | enabled |
| Renew | certificate | button, ACME-managed certificates only | with `CertRenew` |

The Upstreams binary sensor is `unknown` until the control plane has probed the server once.

### Actions

| Action | Fields | Does |
|---|---|---|
| `sslreverseproxy.reload` | `config_entry_id` | Pushes the stored configuration to the proxy. Needs `ProxyReload`. |
| `sslreverseproxy.renew_certificate` | `config_entry_id`, `certificate` (the domain, for example `app.example.com`) | Forces a renewal of an ACME-managed certificate. Needs `CertRenew`. |

Both actions and both buttons run for administrators and for automations and scripts. A call or a press by a user who is not an administrator is refused with `Unauthorized`. The client checks the same rule against the call's own context before it sends any write, so every route to the control plane meets it. A refusal from the control plane, such as a renewal already in progress, comes back with the control plane's message, with the key taken out of it.

## Design notes

- The control plane does not push changes, so Home Assistant sees a change within one poll: 60 s for the proxy and servers, 15 minutes for certificates.
- The control plane does not announce itself on the network, so an installation is added by address.
- Renew covers certificates Caddy obtains over ACME. An uploaded certificate has no Renew button, and the action passes on the control plane's refusal. A certificate's Renew button is removed when it stops being ACME-managed and added when it becomes managed.
- Request, error and data counts are 24-hour aggregates kept by the control plane.
