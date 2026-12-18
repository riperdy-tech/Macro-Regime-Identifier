# LLM Confidence Calibration

Ledger rows: 11052  |  Directional calls: 7652

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 307 | 0.5831 | 0.0111 | 0.0230 |
| 0.3-0.6 | 2421 | 0.4209 | -0.0110 | 0.0238 |
| 0.6-0.8 | 1083 | 0.4589 | -0.0056 | 0.0132 |
| 0.8-1.0 | 158 | 0.4747 | -0.0061 | -0.0076 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
