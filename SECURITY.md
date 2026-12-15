# Security Policy

## Reporting a vulnerability

Please report security issues to:

- support@simaihub.com

Include the product version, operating system, deployment method, and a minimal reproduction. Do not attach sensitive customer datasets, license files, access tokens, or private keys unless we explicitly agree on a secure transfer channel.

## Scope

Relevant issues include, but are not limited to:

- unintended network access by the audit engine;
- local UI authentication or host-header bypasses;
- path traversal outside the configured data root;
- unsafe parsing of untrusted HDF5, video, YAML, XML, or compressed files;
- license signature verification bypasses;
- Docker image or release artifact integrity issues.

## Customer-side security guidance

RoboTouchstone is local-first software. Customers should still:

- pin release versions and verify checksums or image digests;
- mount input datasets read-only;
- keep audit output outside the input dataset directory;
- avoid exposing the local UI to LAN addresses;
- protect `license.json` and account credentials as secrets;
- run the container or process with least privilege.

See [docs/security-model.md](docs/security-model.md) for the intended trust boundary.
