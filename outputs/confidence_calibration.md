# LLM Confidence Calibration

Ledger rows: 10712  |  Directional calls: 7411

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 307 | 0.5831 | 0.0111 | 0.0230 |
| 0.3-0.6 | 2408 | 0.4219 | -0.0110 | 0.0238 |
| 0.6-0.8 | 1073 | 0.4623 | -0.0055 | 0.0133 |
| 0.8-1.0 | 157 | 0.4777 | -0.0059 | -0.0074 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
