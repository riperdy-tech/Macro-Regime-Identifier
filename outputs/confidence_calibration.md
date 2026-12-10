# LLM Confidence Calibration

Ledger rows: 10328  |  Directional calls: 7150

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 284 | 0.5810 | 0.0118 | 0.0236 |
| 0.3-0.6 | 2187 | 0.4161 | -0.0122 | 0.0248 |
| 0.6-0.8 | 947 | 0.4541 | -0.0060 | 0.0142 |
| 0.8-1.0 | 135 | 0.4741 | -0.0059 | -0.0083 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
