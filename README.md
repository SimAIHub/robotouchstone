# SimAIHub RoboTouchstone

Purpose-driven robot data acceptance audit and trainability validation.

RoboTouchstone checks whether robot demonstration data is suitable for a stated training or acceptance purpose: it scans the data independently of vendor claims, compares measurements with the declaration, reports contradictions and evidence, and keeps the original dataset read-only.

**Local-first:** the audit engine runs on the customer's machine. It does not upload datasets, reports, telemetry, or crash data. Account registration, purchase, and license delivery are separate optional network steps; audit execution itself is local.

[中文使用说明](docs/zh/README.md)

## About this repository

This is the official customer distribution and documentation repository for SimAIHub RoboTouchstone.

It intentionally does **not** contain the product source tree. Official distribution artifacts are published as:

- Docker images: `ghcr.io/simaihub/robotouchstone:<version>`
- Versioned files in GitHub Releases: wheel, checksums, and release notes

Do not use RoboTouchstone images or installers published under other GitHub accounts.

## Free and paid tiers

The public download is the **Free** tier. It is genuinely useful on its own, forever, with no account and no network access:

| | Free | Pro / Team / Enterprise |
|---|---|---|
| M1 imitation-learning audit: scan, detectors, verdict | yes | yes |
| M2–M4, M6–M8 modes (VLA, world model, offline RL, acceptance, evaluation, mixing) | — | yes |
| Declaration-vs-measurement verification (DV) | — | yes |
| Repair planning and repair application | — | yes |
| Report detail | first findings, per-episode detail capped | complete |
| Seats | — | Pro 1 · Team 8 · Enterprise contract |
| Offline activation | — | yes, one activation package |

The Free verdict is always computed from real measurements — never upgraded or downgraded because of payment status. What the paid tier adds is depth (full finding detail), breadth (more modes), declaration verification, and repair.

When a Free user runs a paid mode, the product says exactly that and exits; nothing is silently skipped. A 14-day full-feature trial is available on request — see [docs/free-and-paid.md](docs/free-and-paid.md).

## Requirements

- Linux x86_64 is the first supported Docker platform
- Docker with permission to pull `ghcr.io` images
- Enough local disk space for audit sessions, reports, and derived data
- For video inputs, enough CPU/memory for local video decoding

Windows and macOS use is not ruled out, but should be treated as unverified until the corresponding release notes explicitly list them as supported.

## Quick start

Three steps. Replace `/path/to/datasets` and `<dataset>` with real paths — LeRobot v3/v2 directories and HDF5 robot datasets are supported (details and a small public sample dataset you can download in seconds: [docs/quickstart.md](docs/quickstart.md)).

**1. Run an M1 audit** — one setup line, one command (docker pulls the image automatically on first use):

```bash
mkdir -p rt-output   # output folder you own — the container runs as a non-root user and cannot write into a root-owned auto-created one

docker run --rm \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  run /data/<dataset> --mode M1 --out /out/session
```

The two `-v` mounts connect the two sides: `/path/to/datasets` on your machine appears read-only inside the container as `/data`, and `rt-output` appears as the writable `/out`. Everything the audit writes to `/out/session` lands in `rt-output/session` on your machine — same files, two views.

**2. Open the report** at `rt-output/session/report.html`. The same directory holds the machine-readable `report.json` and `verdict.json`.

Proof-of-offline variant: adding `--network none` to the same command demonstrates that the audit never touches the network. For repeated production audits pin the exact version tag (as above) rather than a floating one, and verify the image against the release checksums — see [docs/release-verification.md](docs/release-verification.md).

That is a complete free workflow: no account, no network, no license. More walkthroughs — declarations, the browser UI, session cleanup — are in [docs/quickstart.md](docs/quickstart.md).

**Interface language:** the CLI follows the system locale — Chinese for `zh*` locales, English otherwise. In Docker containers the locale is usually unset, so Chinese users should pass `-e ROBOTOUCHSTONE_LANG=zh` (English is forced with `ROBOTOUCHSTONE_LANG=en`). Reports and the browser UI have their own language switching.

## Unlocking paid tiers

After purchase you receive **one file**, the activation package `robotouchstone-activation-<customer>.zip`. It contains your license and the full capability pack. Import it once:

```bash
touchstone activate robotouchstone-activation-<customer>.zip
```

In Docker, activation goes into a persistent volume so later runs stay activated — full commands in [docs/licensing.md](docs/licensing.md). The audit machine does not need network access for activation or for any audit; the package can be transferred by approved offline media. Details: [docs/offline-activation.md](docs/offline-activation.md).

Verify what is active at any time:

```bash
touchstone selfcheck
```

## Local web UI

The UI binds to loopback for security. On Linux, use host networking rather than Docker port forwarding:

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

The terminal prints a localhost URL containing a per-session random token. Open that exact URL in a browser. Do not expose the UI to a LAN address.

## Prefer pip over Docker?

Download `simaihub_robotouchstone-<version>-py3-none-any.whl` and `SHA256SUMS.txt` from [Releases](https://github.com/SimAiHub/robotouchstone/releases), verify the checksum, then install with the full free-tier feature set (local UI, video datasets, UMI/zarr inputs — the `[all]` extra does not include torch):

```bash
sha256sum --check --ignore-missing SHA256SUMS.txt
pip install './simaihub_robotouchstone-0.2.0-py3-none-any.whl[all]'
touchstone selfcheck
```

Linux is the verified platform. Everything afterwards — audit commands, activation, the local UI — is identical to the Docker flow.

## Documentation

- [Quick start](docs/quickstart.md)
- [Docker installation](docs/install-docker.md)
- [Free and paid capabilities](docs/free-and-paid.md)
- [Pricing](docs/pricing.md)
- [Licensing and activation](docs/licensing.md)
- [Offline activation](docs/offline-activation.md)
- [Security model](docs/security-model.md)
- [Release verification](docs/release-verification.md)
- [Running the account service](docs/enterprise-account-service.md) (Enterprise / vendor operations)
- [中文文档](docs/zh/README.md)

## Support

- Email: support@simaihub.com
- Security reports: see [SECURITY.md](SECURITY.md)

## License

Proprietary. See [LICENSE](LICENSE). Downloading an artifact does not itself grant rights beyond those in the applicable license or customer agreement.
