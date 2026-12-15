# SimAIHub RoboTouchstone

Purpose-driven robot data acceptance audit and trainability validation.

RoboTouchstone checks whether robot demonstration data is suitable for a stated training or acceptance purpose: it scans the data independently of vendor claims, compares measurements with the declaration, reports contradictions and evidence, and keeps the original dataset read-only.

**Local-first:** the audit engine runs on the customer's machine. It does not upload datasets, reports, telemetry, or crash data. Account registration, purchase, and license delivery are separate optional network steps; audit execution itself is local.

## About this repository

This is the official customer distribution and documentation repository for SimAIHub RoboTouchstone.

It intentionally does **not** contain the product source tree. Official distribution artifacts are published as:

- Docker images: `ghcr.io/simaihub/robotouchstone:<version>`
- Versioned files in GitHub Releases: offline bundles, checksums, and release notes

Do not use RoboTouchstone images or installers published under other GitHub accounts.

## Requirements

- Linux x86_64 is the first supported Docker platform
- Docker with permission to pull `ghcr.io` images
- Enough local disk space for audit sessions, reports, and derived data
- For video inputs, enough CPU/memory for local video decoding

Windows and macOS use is not ruled out, but should be treated as unverified until the corresponding release notes explicitly list them as supported.

## Quick start with Docker

Choose the version shown in the newest GitHub Release. Do not use a floating version in production audits.

```bash
export RT_VERSION=0.1.0   # replace with the released version

docker pull ghcr.io/simaihub/robotouchstone:${RT_VERSION}
```

Run a basic M1 audit. Replace `/path/to/datasets` and `<dataset>` with real paths. Input data is mounted read-only; output goes to a separate writable directory.

```bash
mkdir -p rt-output

docker run --rm \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  run /data/<dataset> --mode M1 --out /out/session
```

The audit report is written under `rt-output/session/`.

## Local web UI

The UI binds to loopback for security. On Linux, use host networking rather than Docker port forwarding:

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

The terminal prints a localhost URL containing a per-session random token. Open that exact URL in a browser. Do not expose the UI to a LAN address.

## License activation

RoboTouchstone uses offline signed licenses. The audit engine does not contact a license server.

For a non-Docker installation, activation is:

```bash
touchstone license import license.json
touchstone license show
```

For Docker, import the license into a persistent volume instead. See [docs/licensing.md](docs/licensing.md).

## Documentation

- [Docker installation](docs/install-docker.md)
- [Quick start](docs/quickstart.md)
- [Licensing and activation](docs/licensing.md)
- [Offline activation](docs/offline-activation.md)
- [Security model](docs/security-model.md)
- [Release verification](docs/release-verification.md)

## Support

- Email: support@simaihub.com
- Security reports: see [SECURITY.md](SECURITY.md)

## License

Proprietary. See [LICENSE](LICENSE). Downloading an artifact does not itself grant rights beyond those in the applicable license or customer agreement.
