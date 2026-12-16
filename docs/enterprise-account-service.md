# Running the account service (Enterprise / vendor operations)

RoboTouchstone audits never need a network connection. The optional account service exists for exactly three things: email verification, license/activation-package delivery, and seat management across machines. **The product is fully commercial without it**: licenses are signed offline and delivered as activation packages by email — self-service accounts are a convenience layer, not a requirement. When no account service is configured, the product honestly directs customers to the email channel instead of exposing dead-end registration forms. Enterprise customers may run the same service inside their own network.

This page describes the deployment. It is written for operators, not end users.

## Architecture

```text
customer machines                    account service host
┌──────────────────┐   HTTPS only   ┌─────────────────────────────┐
│ touchstone CLI   │ ─────────────► │ TLS reverse proxy (nginx/   │
│ browser UI       │  register/     │ caddy)                      │
│  (account cmds)  │  trial/login/  │   └► touchstone account     │
└──────────────────┘  renewal        │      serve (127.0.0.1)      │
                                     │      · account directory    │
                                     │      · signing key (0600)   │
                                     │      · full capability pack │
                                     └─────────────────────────────┘
```

The service is a small Flask application. It stores everything in one directory (`accounts/`, `outbox/`, `licenses/`) — there is no database. Back up that directory.

## Prerequisites

- a RoboTouchstone installation (the account service ships in the public core);
- the license signing private key (Ed25519 PEM) — for the vendor this is the product key; Enterprise intranet deployments receive deployment-specific instructions through their contract channel;
- the signed full capability pack (`robotouchstone-full-<version>.rtpack`) so that pay/trial/login responses deliver complete activation packages;
- an SMTP account for verification emails.

## Configuration (environment variables)

| Variable | Required | Meaning |
|---|---|---|
| `ROBOTOUCHSTONE_SIGNING_KEY` | yes | path to the Ed25519 signing key PEM |
| `ROBOTOUCHSTONE_FULL_PACK` | yes | path to the signed `.rtpack` delivered with licenses |
| `ROBOTOUCHSTONE_ACCOUNTS` | yes | account data directory (persistent, backed up) |
| `ROBOTOUCHSTONE_ACCOUNT_BIND` | no | listen address, default `127.0.0.1` — keep it behind the TLS proxy |
| `ROBOTOUCHSTONE_SMTP_HOST` / `_PORT` / `_USER` / `_PASSWORD` / `_FROM` | yes for real email | without these, verification codes only land in the local outbox directory |

The signing key file must be readable only by its owner (`chmod 600`). **The service refuses to start otherwise** — a signing key with loose permissions means anyone can forge licenses, and a service that cannot start is better than a service that issues forged licenses.

## Startup self-check

`touchstone account serve` validates before accepting traffic and **refuses to start** on hard failures:

1. the signing key loads and passes the permission check;
2. the key's public part is among the product's accepted public keys — this catches the catastrophic misconfiguration of pointing at the wrong key file (every issued license would be invalid on customer machines) before the first customer pays;
3. if `ROBOTOUCHSTONE_FULL_PACK` is set, the pack passes signature and hash verification.

Warnings are printed for soft problems: missing pack configuration (licenses would be delivered without capabilities), missing SMTP (customers receive no email). Fix them before going live.

```bash
touchstone account serve
```

## TLS termination

The service speaks plain HTTP and must never be exposed directly. Terminate TLS at nginx or caddy and forward to the loopback port. If the service binds to a non-loopback address it prints a loud warning at startup.

## Payment flow

`/v1/pay` is a registration endpoint: it records that a payment was confirmed and issues the license. It is intentionally not automated — payment confirmation channels (Stripe webhook, manual verification of bank/WeChat/Alipay transfers) are a vendor operations choice. Until automation exists, the flow is:

1. customer runs `account apply` / `account verify` and sees the price;
2. customer pays through the agreed channel;
3. the vendor confirms the payment and registers it (the order id is recorded in the account directory);
4. the customer runs `account login` on each machine and receives the activation package.

## Data protection notes

- The service stores email addresses, salted/hashed verification codes, and issued license records. It never sees audit data — audit data never leaves customer machines.
- Verification codes are valid for 15 minutes; expired codes must be re-requested.
- Each email gets one trial, ever — the record persists in the account directory.
- Keep the account directory backed up: it is the only record of who paid and when licenses expire.

## Client side

Customer machines reach the service through `ROBOTOUCHSTONE_ACCOUNT_URL` — in vendor-hosted operation this is preconfigured in the release; for intranet deployments set it to the internal HTTPS address. Everything else (license verification, pack mounting, audits) is offline.
