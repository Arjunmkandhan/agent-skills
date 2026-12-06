---
name: ml-pytorch-training
description: Build or review PyTorch training and evaluation pipelines with reproducible data, trustworthy metrics, and recoverable experiments.
---

# PyTorch Training

- **Activate when:** Building, training, evaluating, or reproducing a PyTorch model or experiment pipeline.
- **Boundary / Pair with:** Use perf-profiling-optimization for measured CPU/GPU/memory bottlenecks; use workflow-debugger for a specific local defect.


Make experiments comparable and restartable. A high metric is not meaningful until the data split, metric, and evaluation path are trustworthy.

## Data and experiments

- Version or fingerprint data, split before fitting transforms, and prevent leakage across users, time, duplicates, or correlated samples.
- Record configuration, code revision, seed, environment, dataset fingerprint, and model artifact with every run. Seed relevant RNGs; document remaining nondeterminism instead of pretending it does not exist.
- Choose metrics and thresholding based on the decision being made, including calibration and class imbalance where applicable. Keep validation decisions separate from the final test set.

## Training implementation

- Make device placement, dtype, gradient accumulation, mixed precision, clipping, and distributed behavior explicit. Fail early on shape, label, or finite-loss violations.
- Save atomic, resumable checkpoints containing model, optimizer, scheduler, scaler, configuration, and training progress. Retain the best checkpoint according to a declared validation criterion.
- Generate evaluation artifacts that reveal failure slices, not only aggregate scores.

Read [references/experiment-contract.md](references/experiment-contract.md) when adding a new experiment or evaluating a model for release.

## Verification

- Overfit a tiny sample as a pipeline smoke test, resume from a checkpoint, and run deterministic evaluation twice.
- Confirm metrics use the intended split and that serialized artifacts can be loaded by the serving or inference path.

## Output contract

Return an Experiment Record & Model Evaluation Summary containing data/split fingerprints, configuration and seed, metrics by relevant slice, checkpoint/artifact details, reproducibility checks, and limitations.
