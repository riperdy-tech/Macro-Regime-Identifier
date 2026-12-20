# LLM Confidence Calibration

Ledger rows: 11213  |  Directional calls: 7754

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 315 | 0.5810 | 0.0107 | 0.0226 |
| 0.3-0.6 | 2482 | 0.4214 | -0.0109 | 0.0232 |
| 0.6-0.8 | 1124 | 0.4582 | -0.0053 | 0.0128 |
| 0.8-1.0 | 165 | 0.4788 | -0.0051 | -0.0062 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 468 | 0.4808 | -0.0042 | 0.0136 |
| 0.6-0.8 | 250 | 0.4680 | -0.0094 | 0.0140 |
| 0.8-1.0 | 39 | 0.6667 | 0.0097 | 0.0130 |
