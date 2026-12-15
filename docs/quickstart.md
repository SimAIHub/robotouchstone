# Quick start

This quick start uses the Docker distribution. Replace version and dataset placeholders before running commands.

```bash
export RT_VERSION=0.1.0   # use the exact release version
export RT_IMAGE=ghcr.io/simaihub/robotouchstone:${RT_VERSION}
```

## 1. Run a first audit

```bash
mkdir -p rt-output

docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  "$RT_IMAGE" \
  run /data/<dataset> --mode M1 --out /out/session
```

The command performs the local audit pipeline and writes the session directory. The original dataset is mounted read-only.

## 2. Inspect the report

Open the HTML report written below the output directory, normally:

```text
rt-output/session/report.html
```

The JSON report and machine-readable verdict are written in the same session directory. Exact files depend on the selected mode and enabled entitlement.

## 3. Generate a declaration template

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  "$RT_IMAGE" \
  declare --mode M1 --out /out/declaration.yaml
```

Edit the generated YAML according to the supplier or dataset declaration, then run with it:

```bash
docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  "$RT_IMAGE" \
  run /data/<dataset> --mode M1 \
    --declaration /out/declaration.yaml \
    --out /out/session-with-declaration
```

Declaration verification requires the corresponding paid entitlement. Without a license, RoboTouchstone runs in the Free tier.

## 4. Use the browser UI on Linux

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  "$RT_IMAGE" \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

Open the exact localhost URL printed in the terminal. It contains a random token for that UI session.

## 5. Clean up a session

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  "$RT_IMAGE" \
  purge --session /out/session --yes
```

This removes the selected audit session directory only. It does not touch the original dataset.
