# Release verification

Always verify that you are using an official SimAIHub release before running it on important audit data.

## 1. Verify the source

Use only these distribution locations:

- GitHub organization: `SimAiHub`
- Docker image namespace: `ghcr.io/simaihub/robotouchstone`
- Links reached from the official SimAIHub website or customer communications

Do not use re-uploaded installers or images from unknown accounts.

## 2. Pin the version

For reproducible audits, use a versioned tag rather than `latest`:

```bash
export RT_VERSION=0.1.0   # example only; use the actual release version
```

Record the version in procurement or acceptance evidence.

## 3. Verify release file checksums

When a GitHub Release includes `SHA256SUMS.txt`, download it together with the artifact and run:

```bash
sha256sum --check SHA256SUMS.txt
```

or use the helper script in this repository:

```bash
scripts/verify_checksums.sh SHA256SUMS.txt
```

Only install artifacts whose checksums match.

## 4. Record the Docker image digest

After pulling the image, inspect it:

```bash
docker image inspect ghcr.io/simaihub/robotouchstone:${RT_VERSION} \
  --format '{{json .RepoDigests}}'
```

For strict acceptance workflows, record the digest in the audit evidence package. A digest is stronger evidence than a mutable tag.

## 5. Check release notes

Before upgrading, review:

- supported input formats and platforms;
- changed audit semantics;
- dependency and security fixes;
- license tier or packaging changes;
- migration notes for existing sessions.

Do not upgrade in the middle of a procurement acceptance exercise unless both sides agree.
