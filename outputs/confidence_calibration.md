# LLM Confidence Calibration

Ledger rows: 9757  |  Directional calls: 6750

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 259 | 0.5676 | 0.0116 | 0.0235 |
| 0.3-0.6 | 1934 | 0.4049 | -0.0138 | 0.0253 |
| 0.6-0.8 | 798 | 0.4361 | -0.0077 | 0.0133 |
| 0.8-1.0 | 110 | 0.4455 | -0.0084 | -0.0091 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 66 | 0.4394 | -0.0037 | 0.0019 |
| 0.3-0.6 | 415 | 0.4964 | -0.0017 | 0.0107 |
| 0.6-0.8 | 225 | 0.4978 | -0.0058 | 0.0124 |
| 0.8-1.0 | 33 | 0.6970 | 0.0159 | 0.0076 |
