# LLM Confidence Calibration

Ledger rows: 11823  |  Directional calls: 8171

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 348 | 0.5603 | 0.0090 | 0.0196 |
| 0.3-0.6 | 2830 | 0.4247 | -0.0099 | 0.0197 |
| 0.6-0.8 | 1324 | 0.4524 | -0.0051 | 0.0101 |
| 0.8-1.0 | 192 | 0.4792 | -0.0044 | -0.0029 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 116 | 0.5259 | 0.0077 | 0.0225 |
| 0.3-0.6 | 818 | 0.4328 | -0.0168 | 0.0322 |
| 0.6-0.8 | 355 | 0.4423 | -0.0166 | 0.0274 |
| 0.8-1.0 | 49 | 0.5918 | -0.0056 | 0.0114 |
