# LLM Confidence Calibration

Ledger rows: 10812  |  Directional calls: 7480

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 304 | 0.5822 | 0.0112 | 0.0230 |
| 0.3-0.6 | 2384 | 0.4199 | -0.0111 | 0.0239 |
| 0.6-0.8 | 1064 | 0.4633 | -0.0054 | 0.0132 |
| 0.8-1.0 | 154 | 0.4740 | -0.0060 | -0.0081 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
