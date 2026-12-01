# LLM Confidence Calibration

Ledger rows: 9656  |  Directional calls: 6679

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 255 | 0.5686 | 0.0117 | 0.0236 |
| 0.3-0.6 | 1880 | 0.4037 | -0.0143 | 0.0257 |
| 0.6-0.8 | 776 | 0.4356 | -0.0074 | 0.0131 |
| 0.8-1.0 | 105 | 0.4381 | -0.0090 | -0.0085 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 57 | 0.4035 | -0.0083 | -0.0054 |
| 0.3-0.6 | 367 | 0.4932 | -0.0005 | 0.0090 |
| 0.6-0.8 | 200 | 0.5050 | -0.0042 | 0.0139 |
| 0.8-1.0 | 29 | 0.6897 | 0.0181 | 0.0064 |
