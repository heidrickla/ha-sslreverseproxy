# Examples

## Examples

A notification two weeks before a certificate expires:

```yaml
automation:
  - alias: Certificate expires in two weeks
    triggers:
      - trigger: template
        value_template: >-
          {{ as_timestamp(states('sensor.app_example_com_expires'), 0) - as_timestamp(now()) < 14 * 86400 }}
    actions:
      - action: notify.notify
        data:
          message: "app.example.com expires {{ states('sensor.app_example_com_expires') }}"
```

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

A renewal when a certificate's status turns `failed`:

```yaml
automation:
  - alias: Retry a failed certificate
    triggers:
      - trigger: state
        entity_id: sensor.app_example_com_status
        to: failed
    actions:
      - action: sslreverseproxy.renew_certificate
        data:
          config_entry_id: 01JXXXXXXXXXXXXXXXXXXXXXXX
          certificate: app.example.com
```
