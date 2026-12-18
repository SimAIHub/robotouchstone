# Changelog

## 0.3.0 — purpose-fit repair batch (supersedes the never-released 0.2.1 tag)

- New: held-frame time-axis detection and synchronized dedup repair (TIM-008 / R-DEDUP-HELD-FRAMES) — periodic duplicate-row signature detection with effective content rate; repair keeps table/video frame-exact per episode, halves fps metadata, preserves final frames, verification-closed.
- New: verified absolute↔delta action-type conversion (ACT-013 / R-CONVERT-ACTION-TYPE) — triggered by the declared target representation (`mode_specific.target_action_representation`), never guessed; quaternion structures and echo-recorded actions refused.
- New: episode-volume sufficiency hints (VOL-001) — honest empirical guidance, never a verdict.
- New: M6 purpose-oriented acceptance checklists — `declare --mode M6 --purpose X` generates requirement checklists in purpose language across six templates; AQL/evidence machinery unchanged.
- Fix: Free-tier per-episode detail cap (20) enforced consistently — 0.2.0 computed metrics for up to 40 episodes; disclosure now matches computation. Paid tiers unaffected.
- Fix: English reports no longer contain an untranslated Chinese coverage note in the quality-export section; declaration-vs-verification wording distinguishes the three states honestly.
- Docs: input data formats and a verified end-to-end walkthrough with the 8 MB public `lerobot/pusht` sample dataset; English report generation documented; full Chinese documentation tree (docs/zh/).
- Note: the 0.2.1 tag existed briefly during staging but was never released; everything it contained is included here. **Activation packages must be re-issued for 0.3.0** — the signed capability pack is versioned 0.3.0 (core 0.3.x only); contact support@simaihub.com.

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
