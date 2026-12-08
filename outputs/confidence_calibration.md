# LLM Confidence Calibration

Ledger rows: 10142  |  Directional calls: 7016

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 274 | 0.5766 | 0.0116 | 0.0240 |
| 0.3-0.6 | 2152 | 0.4145 | -0.0124 | 0.0249 |
| 0.6-0.8 | 926 | 0.4492 | -0.0064 | 0.0140 |
| 0.8-1.0 | 133 | 0.4812 | -0.0055 | -0.0085 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 444 | 0.4932 | -0.0022 | 0.0125 |
| 0.6-0.8 | 240 | 0.4875 | -0.0070 | 0.0126 |
| 0.8-1.0 | 36 | 0.7222 | 0.0161 | 0.0086 |
