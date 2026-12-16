# Licensing and activation

RoboTouchstone uses offline signed licenses. The license proves which tier, seats, licensee, and expiry date were issued by SimAIHub. The product contains a public verification key; it does not contain the vendor private signing key.

## Important properties

- Audit execution does not contact a license server.
- Activation does not require the audit machine to be online.
- Existing reports and exported data remain readable after license expiry — nothing is ever encrypted or locked.
- The activation package and license file are customer-specific and should be protected like credentials.
- Customers never receive and never need the vendor private signing key.

## The activation package

After purchase (or trial approval, or license renewal) you receive **one file**:

```text
robotouchstone-activation-<customer>.zip
├── license.json                     your tier, seats, expiry — Ed25519 signed
├── robotouchstone-full-<ver>.rtpack the full capability pack — signed, per-file hashed
└── INSTALL.txt
```

The capability pack is the technical carrier of paid audit functionality: it is not part of the public download. The license decides the tier (Pro/Team/Enterprise), seats, and expiry. Both are validated before anything is written to your machine; a failed validation leaves no trace.

## Activating

### Direct (pip) installation

```bash
touchstone activate robotouchstone-activation-<customer>.zip
```

The command reports what was installed: tier, seats, licensee, expiry, pack version. Re-importing the same package is safe.

### Docker installation

License and pack state must persist in a volume. Create it once:

```bash
docker volume create robotouchstone-home
```

With the activation package in a local directory such as `$PWD/activation`:

```bash
export RT_VERSION=0.1.0   # replace with your version

docker run --rm --network none \
  -v "$PWD/activation:/activation:ro" \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  activate /activation/robotouchstone-activation-<customer>.zip
```

Then include the same home volume in later commands:

```bash
docker run --rm --network none \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  run /data/<dataset> --mode M2 --out /out/session
```

### Browser UI

Open 账户 → 导入激活包 and select the zip. Activation takes effect in the same process — no restart needed.

## Verifying

```bash
touchstone selfcheck
```

shows the license tier, licensee, expiry, whether the full capability pack is installed and at which version, and the offline-audit static guarantee.

## Expiry and renewal

Licenses are time-limited. Near expiry you receive a new activation package through your customer channel; import it the same way. Audit reports, session files, original data, and derived data are never modified by renewal or expiry.

## License-only edge cases

The activation package is the standard delivery. In rare support situations SimAIHub may issue a replacement `license.json` alone (same tier, extended expiry, unchanged capability pack). Import it with:

```bash
touchstone license import license.json
```

If you import a license without the capability pack installed, the product tells you honestly that paid capabilities need the full pack — it never half-enables them.

## Troubleshooting

If the product falls back to the Free tier, check:

- whether activation was imported into the same RoboTouchstone home (or Docker volume) used by the audit command;
- whether the activation package completed — a partial or tampered zip installs nothing by design;
- whether the system clock is incorrect;
- whether the license is expired beyond its grace period;
- `touchstone selfcheck` output — it states the exact degraded state and reason.
