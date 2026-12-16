# Free and paid capabilities

This page describes exactly what the public Free download does, where the boundary to the paid tiers is, and what you will see at that boundary. The design rule: **the Free tier never pretends**. It never claims a check passed when the check was not run, and its verdicts are computed from real measurements only.

## What the Free tier includes, forever

No account, no license, no network access needed:

- **M1 imitation-learning audit**, complete pipeline: scan → detection → verdict → report
- Independent measurement of the dataset: episodes, frames, streams, timing, statistics
- Basic detectors (structure, timestamps, actions, states, labels) with real findings
- A verdict (`trainable` / `trainable_with_warnings` / `not_trainable` / `not_assessable`) computed from everything the scan actually measured
- HTML and JSON reports, session export, the browser UI, offline declaration-form generation
- Video decoding for video-quality facts when codecs are present

## What the Free tier does not include

| Capability | What you see in the Free tier |
|---|---|
| Modes M2, M3, M4, M6, M7, M8 | The command refuses with `当前版本（free）不包含模式 M2，请升级后使用` and exits with code 3. Nothing is scanned silently. |
| Declaration verification (DV: measured vs supplier declaration) | The report states `DV 未执行：当前版本不含声明对照` — declaration comparison is not executed and not implied. |
| Full finding detail | Findings in paid detector families are counted and included in the verdict, but their detail is collapsed: the report shows e.g. `体验版：展示 1/4 项发现明细` and names the severities of what is hidden. |
| Per-episode detail beyond 20 episodes | The report states the cap and that remaining episodes are covered by sampling statistics. |
| Repair planning and application | Report notes that repair is a paid capability. |

## What the paid tiers add

Pro, Team, and Enterprise have **identical audit functionality** — all modes, DV, repair, complete reports. They differ only in seats and deployment terms:

- **Pro**: 1 named user
- **Team**: 8 named users, team license management
- **Enterprise**: same audit functionality plus deployment capabilities (custom rule packs, strict-offline enforcement, intranet account service), contract support

Paid capabilities are not in the public download. They arrive inside the signed full capability pack, delivered together with your license in a single activation package. The pack is verified (signature and per-file hashes) every time the product starts; a tampered pack is never mounted, and the product falls back to the Free tier honestly rather than failing or half-enabling features.

## The 14-day trial

Each email address can activate one 14-day full-feature trial. The flow:

1. register the email once (`touchstone account apply --email <you@example.com>` or in the browser UI) — a 6-digit verification code is emailed to you;
2. verify with the code (`touchstone account verify --email <you@example.com> --code <code>`);
3. start the trial: in the UI 账户 → 免费试用 14 天（全功能）, or `touchstone account trial --email <you@example.com>`.

Steps 1–3 need a one-time network connection to the SimAIHub account service. The resulting license and capability pack are installed locally and everything — including trial use itself — runs offline afterwards. When the trial expires the product returns to the Free tier; your sessions, reports, and derived data remain fully readable. A trial does not obligate anything and takes no payment information.

## Checking what is active

```bash
touchstone selfcheck
```

shows the license state (tier, licensee, expiry), whether the full capability pack is installed, the offline-audit static guarantee, and the local dependency situation.

## Frequently asked boundary questions

**Does the Free tier upload anything?** No. The audit engine contains no network code paths at all — this is statically checked and reported by `selfcheck`. The browser UI binds to 127.0.0.1 only.

**If my license expires, do I lose my reports?** No. Reports, sessions, exports, and derived data are ordinary files. They are never encrypted or locked. Expiry only returns execution capability to the Free tier.

**Can the Free tier be used commercially?** Yes — the Free tier is the public product, usable for evaluation and for real M1 audits. It is not time-limited.
