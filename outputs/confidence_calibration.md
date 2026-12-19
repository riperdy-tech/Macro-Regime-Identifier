# LLM Confidence Calibration

Ledger rows: 11156  |  Directional calls: 7717

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 312 | 0.5833 | 0.0108 | 0.0226 |
| 0.3-0.6 | 2452 | 0.4209 | -0.0109 | 0.0234 |
| 0.6-0.8 | 1093 | 0.4584 | -0.0055 | 0.0131 |
| 0.8-1.0 | 159 | 0.4717 | -0.0061 | -0.0075 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 69 | 0.4638 | 0.0001 | 0.0055 |
| 0.3-0.6 | 468 | 0.4808 | -0.0042 | 0.0136 |
| 0.6-0.8 | 250 | 0.4680 | -0.0094 | 0.0140 |
| 0.8-1.0 | 39 | 0.6667 | 0.0097 | 0.0130 |
