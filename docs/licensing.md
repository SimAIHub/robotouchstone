# Licensing and activation

RoboTouchstone uses an offline signed license file. The license file proves which tier, seats, licensee, and expiry date were issued by SimAIHub. The product contains a public verification key; it does not contain the private signing key.

## Important properties

- Audit execution does not contact a license server.
- A license can be imported on an offline machine.
- Existing reports and exported data remain readable after license expiry.
- The license file is customer-specific and should be protected like a credential.
- Customers never receive and never need the vendor private signing key.

## License file

A license is delivered as `license.json` through the agreed customer channel. Keep a copy in a secure location. Do not commit it to git and do not upload it to public storage.

Check a license before installing it:

```bash
touchstone license show license.json
```

Import it:

```bash
touchstone license import license.json
```

By default it is installed below the user's RoboTouchstone home with restrictive permissions.

## Docker installation

When using Docker, license state must be persistent. Create a volume once:

```bash
docker volume create robotouchstone-home
```

If `license.json` is in a local directory such as `$PWD/license`, import it like this:

```bash
export RT_VERSION=0.1.0   # replace with your version

docker run --rm --network none \
  -v "$PWD/license:/license:ro" \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  license import /license/license.json
```

Then include the same home volume in later commands:

```bash
docker run --rm --network none \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  run /data/<dataset> --mode M1 --out /out/session
```

Check the active license:

```bash
docker run --rm --network none \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  license show
```

## Expiry and renewal

Licenses are time-limited. Near expiry, obtain a renewed license through your customer channel and import it like the original license. Audit reports, session files, original data, and derived data are never encrypted or locked by the license system.

## Troubleshooting

If the product falls back to the Free tier, check:

- whether `license.json` was imported into the same RoboTouchstone home used by the audit command;
- whether the file was modified after delivery;
- whether the system clock is incorrect;
- whether the license is expired beyond its grace period;
- whether the license belongs to a different product or was corrupt during transfer.
