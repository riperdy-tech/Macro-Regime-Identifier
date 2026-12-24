# LLM Confidence Calibration

Ledger rows: 11549  |  Directional calls: 7989

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 328 | 0.5732 | 0.0098 | 0.0212 |
| 0.3-0.6 | 2633 | 0.4231 | -0.0106 | 0.0217 |
| 0.6-0.8 | 1218 | 0.4573 | -0.0054 | 0.0108 |
| 0.8-1.0 | 179 | 0.4693 | -0.0052 | -0.0044 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 70 | 0.4714 | 0.0017 | 0.0070 |
| 0.3-0.6 | 501 | 0.4731 | -0.0066 | 0.0163 |
| 0.6-0.8 | 255 | 0.4784 | -0.0079 | 0.0143 |
| 0.8-1.0 | 41 | 0.6585 | 0.0075 | 0.0106 |
