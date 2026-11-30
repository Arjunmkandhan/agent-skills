# Experiment Contract

Record with each run: objective, dataset fingerprint and split logic, transforms, label definition, code revision, dependency/runtime environment, seed/determinism notes, model/configuration, optimizer/schedule, selected checkpoint criterion, and metric definitions.

Evaluate on fixed data that was not used for tuning. Report aggregate metrics with denominators and meaningful slices; inspect examples around errors and decision thresholds. Save a loadable artifact plus preprocessing and label mapping required by inference.
