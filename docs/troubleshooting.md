# Troubleshooting

## Troubleshooting

| Symptom | Cause |
|---|---|
| "Could not reach the control plane at that address." on the first screen | The address is wrong, the port is missing, or Home Assistant cannot reach the host. Check that `<address>/api/instance` answers from the Home Assistant host. For a self-signed certificate, open Advanced and turn off Verify the TLS certificate. |
| "The key lacks ServerRead or CertRead" | Issue a key with the Home Assistant or Read only scope. |
| "That address answers as a different SSL Reverse Proxy installation" | The address now reaches another installation. Reconfigure the entry with the right address, or add the other installation as its own entry. |
| "This control plane speaks an API version this integration does not" | Update the integration or the control plane so both speak API version 1. |
| No Reload button, or no Renew buttons | The key lacks `ProxyReload` or `CertRenew`, or the certificate is not ACME-managed. Reload the entry after changing the key's scope. |
| An action or button fails with `Unauthorized` | The user is not an administrator. |
| Every entity unavailable | The control plane did not answer. Check the address, the certificate check, and `GET /api/instance` from the Home Assistant host. |
| A repair issue says the key expires soon | Rotate or issue a key in SSL Reverse Proxy and enter it in the repair. |

```yaml
logger:
  logs:
    custom_components.sslreverseproxy: debug
```

Download diagnostics from the installation's device page for a report with the key, the address, the instance id, every row id, server name, host and certificate domain, and every error message redacted.
