# Changelog

## 0.2.1 — patch release

- Fix: Free-tier per-episode detail cap (20) is now enforced consistently — 0.2.0 computed per-episode metrics for up to 40 episodes, exceeding the documented cap; coverage disclosure now matches actual computation. Paid tiers unaffected.
- Fix: English reports no longer contain an untranslated Chinese coverage note in the quality-export section when the detail cap applies.
- Docs: input data formats and a verified end-to-end walkthrough with the 8 MB public `lerobot/pusht` sample dataset; English report generation documented; `verify_checksums.sh` works from any directory.
- Existing activation packages remain valid — the fixes are entirely in the core; the full capability pack is unchanged.

## 0.2.0 — purpose-fit release

- New audit purpose: reference demonstrations for VLA RL post-training (M4 `purpose: rl_posttrain`), with success-criterion availability (RLP-001) and initial-state coverage (RLP-002) checks; missing reward/done is the expected form for this purpose.
- Next-step guidance in every report: concrete action paths for severe findings that cannot be repaired, plus a cross-purpose quick view (signposts, not verdicts).
- Per-episode quality labels export (`episode_quality.json`): raw measurements plus within-dataset robust outlier flags; never written back into the dataset.
- New repairs: gripper polarity unification (R-FLIP-GRIPPER) and physical camera-key renaming for declared slot mappings (R-MAP-CAMERAS, zero re-encoding).
- Detection calibration validated on 8 real public datasets: STA-003 normalization-range floor and ACT-008 lag-residual aggregation fixes (facts cache revision bumped automatically).

## 0.1.0

- Initial public customer distribution repository.
- Docker/GHCR installation documentation.
- Offline license activation documentation.
- Release verification guidance.
