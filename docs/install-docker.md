# Docker installation

Docker is the recommended installation method for Linux customers because it packages the Python runtime, scientific dependencies, video decoding libraries, and `ffmpeg` together.

## Supported platform

The initial Docker image is built for:

- Linux x86_64 (`linux/amd64`)

Do not claim or rely on other platforms unless the release notes for your version explicitly include them.

## Pull a pinned version

Use the exact version published in GitHub Releases:

```bash
docker pull ghcr.io/simaihub/robotouchstone:0.3.0   # substitute the release you intend to use
```

For production acceptance work, avoid mutable tags such as `latest`. Record the image digest in the audit evidence when required.

## Directory layout

A typical host layout is:

```text
/path/to/datasets/       input datasets, mounted read-only
/path/to/rt-output/      audit sessions, reports, derived data
activation/              the activation package received from SimAIHub (paid tiers)
```

Do not place the audit output directory inside the input dataset. Doing so can contaminate later scans.

## CLI audit example

For a non-interactive audit, networking can be disabled entirely:

```bash
mkdir -p rt-output

docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  run /data/<dataset> --mode M1 --out /out/session
```

Replace `/path/to/datasets` and `<dataset>` with actual paths. The report will be written below `rt-output/session/`.

Two details that matter:

- **`mkdir -p rt-output` first, always.** The container runs as a non-root user. If docker auto-creates a missing host directory at mount time it is owned by root and the container cannot write into it; creating it yourself first avoids that failure mode entirely.
- **The two mounts are host↔container pairs.** `-v A:B` makes host path `A` appear inside the container as `B`. Input is read-only (`:ro`); `/out` is the only writable payload location, so everything the audit produces under `/out/session` is the same files as `rt-output/session` on the host.

## Local web UI on Linux

The web UI deliberately binds to loopback (`127.0.0.1`) and uses a random per-session token. Because of that security choice, normal Docker port forwarding such as `-p 8765:8765` is not the recommended access method.

On Linux, use host networking:

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.3.0 \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

The terminal prints a localhost URL containing a random token. Open that exact URL in a browser on the same machine.

Never reconfigure or proxy the UI so it is exposed to a LAN address unless you are using a separately documented enterprise deployment.

## Persistent license home

The container runs as the unprivileged user `touchstone`. Licenses and user-level state are stored under:

```text
/home/touchstone/.robotouchstone
```

Use a Docker volume so the license survives container removal:

```bash
docker volume create robotouchstone-home
```

Then include this mount in audit and license commands:

```bash
-v robotouchstone-home:/home/touchstone/.robotouchstone
```

## File ownership

The container user is UID 1000. Files written to bind-mounted output directories may appear as owned by UID 1000 on the host. On many Linux desktops this is the first regular user, but not always.

If your host user has a different UID, either:

- use Docker named volumes and copy reports out when needed; or
- adjust bind-mount ownership/permissions according to your local policy.

Do not run the container as root just to avoid file ownership friction.

## Air-gapped installation

For a customer machine without internet access:

1. download or otherwise obtain the approved offline image bundle through your agreed delivery channel;
2. verify its checksum or digest on a trusted machine;
3. transfer it using media approved by the customer;
4. load it with `docker load`;
5. import `license.json` locally.

The audit itself does not require network access.
