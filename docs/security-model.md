# Security model

RoboTouchstone is designed around a simple promise: customer audit data remains on the customer-controlled machine or network.

## Trust boundary

```text
Customer-controlled environment
├─ original datasets
├─ audit sessions and reports
├─ derived data
├─ RoboTouchstone audit engine
└─ local license file

Vendor-controlled systems
├─ website and customer communications
├─ payment processing
└─ license issuance
```

The audit engine belongs inside the customer-controlled environment. Payment and license issuance are commercial control systems and are separate from audit execution.

## Network behavior

| Component | Expected network behavior |
|---|---|
| Audit scan/run/repair/report | No required outbound network access |
| Local browser UI | Loopback listener only; no external CDN assets |
| License validation | Offline signature verification |
| Account registration/purchase/license download | Network access is required, but outside the audit engine |
| Telemetry/crash reporting/update checks | Not part of the local-first audit design |

For additional deployment assurance, run CLI containers with `--network none`.

## File-system behavior

Recommended deployment rules:

- mount input datasets read-only;
- write sessions and reports to a separate output directory;
- never place the output directory inside the input dataset;
- keep repair output in derived locations rather than modifying original data;
- protect audit reports because they may contain sensitive findings, paths, or evidence images;
- protect license files as customer-specific credentials.

## Local UI boundary

The standard UI is intentionally loopback-only and uses a per-session random token. It is not an intranet multi-user server.

Do not expose it with permissive port forwarding or a reverse proxy unless using an explicitly documented enterprise deployment.

## Container boundary

The Docker image runs as a non-root user. Customers should further constrain it according to local policy:

- avoid `--privileged`;
- avoid unnecessary capabilities;
- mount only the directories needed for the audit;
- use read-only input mounts;
- use `--network none` for non-interactive audit runs where practical.

A container is a useful isolation layer, not a complete security boundary against a compromised host.

## Explicit limitations

RoboTouchstone cannot protect data if the customer machine itself is compromised. Offline license files also cannot provide perfect technical anti-copying or anti-tamper guarantees; they are a signed authorization mechanism combined with contractual licensing. High-value content and enterprise capabilities should be distributed only to entitled customers.

## Vulnerability reports

See [../SECURITY.md](../SECURITY.md).
