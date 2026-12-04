# LLM Confidence Calibration

Ledger rows: 9902  |  Directional calls: 6847

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 259 | 0.5676 | 0.0116 | 0.0235 |
| 0.3-0.6 | 1974 | 0.4113 | -0.0133 | 0.0252 |
| 0.6-0.8 | 821 | 0.4348 | -0.0077 | 0.0128 |
| 0.8-1.0 | 114 | 0.4474 | -0.0080 | -0.0095 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 68 | 0.4559 | -0.0022 | 0.0032 |
| 0.3-0.6 | 432 | 0.4931 | -0.0023 | 0.0120 |
| 0.6-0.8 | 238 | 0.4874 | -0.0075 | 0.0118 |
| 0.8-1.0 | 35 | 0.7143 | 0.0158 | 0.0082 |
