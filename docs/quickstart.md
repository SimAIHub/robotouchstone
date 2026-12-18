# Quick start

This quick start uses the Docker distribution. (Prefer pip? See the pip installation section in the repository README — install the wheel with the `[all]` extra for the full free-tier feature set.). Replace version and dataset placeholders before running commands.

Replace `/path/to/datasets` and `<dataset>` with real paths everywhere below. `0.2.0` is the release version — substitute the one you intend to use.

## 0. Input data formats

RoboTouchstone audits robot demonstration datasets in these formats:

| Format | What it looks like |
|---|---|
| **LeRobot v3.x / v2.x** | A directory containing `meta/info.json` (with the format version, episode count, and feature definitions), `data/` (parquet numerical data), and usually `videos/` (mp4 streams) |
| **HDF5** | Either a single `.hdf5`/`.h5` file, or a directory of per-episode `*.hdf5` files. Episode groups under `episodes/` or `data/` (robomimic-style) are recognized |

Anything else — ROS bag / MCAP, RLDS, raw video folders — is reported honestly as *not assessable* rather than mis-audited; support for further input formats is planned. If your data is in another format, convert it to LeRobot first (the [LeRobot tools](https://github.com/huggingface/lerobot) are the community standard), or contact support about your input format.

### No dataset of your own yet?

Download the small public sample dataset [`lerobot/pusht`](https://huggingface.co/datasets/lerobot/pusht) (8 MB, 206 episodes, LeRobot v3, MIT license — a classic planar pushing task) and audit it end to end in a minute:

```bash
pip install huggingface_hub   # once, on the host — any recent Python environment works

huggingface-cli download lerobot/pusht --repo-type dataset --local-dir ./datasets/pusht
```

Then use `./datasets` as `/path/to/datasets` and `pusht` as `<dataset>` in the commands below. A clean dataset like this one should produce a **trainable** verdict; the interesting part is browsing the report — the purpose quick-view table and the per-episode quality export show what the audit measures.

## 1. Run a first audit

```bash
mkdir -p rt-output

docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  run /data/<dataset> --mode M1 --out /out/session
```

The command performs the local audit pipeline and writes the session directory. The original dataset is mounted read-only. No account or license is needed for M1 — this works in the Free tier forever.

## 2. Inspect the report

Open the HTML report written below the output directory, normally:

```text
rt-output/session/report.html
```

The JSON report and machine-readable verdict are written in the same session directory. In the Free tier the report tells you exactly what it shows and what it does not — see [Free and paid capabilities](free-and-paid.md).

Reports are written in Chinese by default. To also generate the English translation (`report.en.html`, the original is left unchanged):

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  report --session /out/session --lang en
```

## 3. Generate a declaration template

A declaration records what the supplier claims about the dataset. RoboTouchstone can compare it against measurement (declaration verification is a paid capability):

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  declare --mode M1 --out /out/declaration.yaml
```

Edit the generated YAML according to the supplier's declaration, then audit with it:

```bash
docker run --rm --network none \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  run /data/<dataset> --mode M1 \
    --declaration /out/declaration.yaml \
    --out /out/session-with-declaration
```

In the Free tier the audit still runs fully, but declaration verification is not executed and the report says so explicitly — it never silently skips it.

## 4. Use the browser UI on Linux

```bash
docker run --rm --network host \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  ui --data-root /data --session-root /out/ui --port 8765 --no-browser
```

Open the exact localhost URL printed in the terminal. It contains a random token for that UI session.

## 5. Activate paid capabilities

After purchase you receive one activation package. Import it once into a persistent volume — full instructions in [licensing.md](licensing.md):

```bash
docker volume create robotouchstone-home

docker run --rm --network none \
  -v "$PWD/activation:/activation:ro" \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  activate /activation/robotouchstone-activation-<customer>.zip
```

Add `-v robotouchstone-home:/home/touchstone/.robotouchstone` to all later commands so they see the activated state.

## 6. Clean up a session

```bash
docker run --rm --network none \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:0.2.0 \
  purge --session /out/session --yes
```

This removes the selected audit session directory only. It never touches the original dataset.
