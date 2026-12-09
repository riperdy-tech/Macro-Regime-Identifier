# LLM Confidence Calibration

Ledger rows: 10229  |  Directional calls: 7078

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 277 | 0.5740 | 0.0115 | 0.0235 |
| 0.3-0.6 | 2168 | 0.4147 | -0.0123 | 0.0249 |
| 0.6-0.8 | 938 | 0.4531 | -0.0061 | 0.0142 |
| 0.8-1.0 | 134 | 0.4776 | -0.0057 | -0.0086 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
