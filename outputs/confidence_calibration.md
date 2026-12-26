# LLM Confidence Calibration

Ledger rows: 11611  |  Directional calls: 8035

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 334 | 0.5659 | 0.0093 | 0.0207 |
| 0.3-0.6 | 2662 | 0.4234 | -0.0105 | 0.0214 |
| 0.6-0.8 | 1238 | 0.4572 | -0.0052 | 0.0108 |
| 0.8-1.0 | 182 | 0.4725 | -0.0048 | -0.0039 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 75 | 0.5067 | 0.0079 | 0.0128 |
| 0.3-0.6 | 561 | 0.4670 | -0.0086 | 0.0193 |
| 0.6-0.8 | 284 | 0.4577 | -0.0117 | 0.0187 |
| 0.8-1.0 | 42 | 0.6429 | 0.0048 | 0.0079 |
