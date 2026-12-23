# LLM Confidence Calibration

Ledger rows: 11434  |  Directional calls: 7902

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 326 | 0.5767 | 0.0100 | 0.0214 |
| 0.3-0.6 | 2601 | 0.4233 | -0.0106 | 0.0219 |
| 0.6-0.8 | 1196 | 0.4548 | -0.0055 | 0.0110 |
| 0.8-1.0 | 175 | 0.4686 | -0.0054 | -0.0047 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 468 | 0.4808 | -0.0042 | 0.0136 |
| 0.6-0.8 | 250 | 0.4680 | -0.0094 | 0.0140 |
| 0.8-1.0 | 39 | 0.6667 | 0.0097 | 0.0130 |
