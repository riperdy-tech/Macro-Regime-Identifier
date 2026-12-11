# LLM Confidence Calibration

Ledger rows: 10424  |  Directional calls: 7210

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 288 | 0.5799 | 0.0115 | 0.0235 |
| 0.3-0.6 | 2237 | 0.4148 | -0.0120 | 0.0245 |
| 0.6-0.8 | 972 | 0.4599 | -0.0056 | 0.0143 |
| 0.8-1.0 | 135 | 0.4741 | -0.0059 | -0.0083 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
