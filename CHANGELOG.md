# Changelog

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
