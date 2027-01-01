# LLM Confidence Calibration

Ledger rows: 11995  |  Directional calls: 8287

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 349 | 0.5616 | 0.0090 | 0.0195 |
| 0.3-0.6 | 2850 | 0.4253 | -0.0098 | 0.0195 |
| 0.6-0.8 | 1332 | 0.4520 | -0.0051 | 0.0101 |
| 0.8-1.0 | 192 | 0.4792 | -0.0044 | -0.0029 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 119 | 0.5294 | 0.0088 | 0.0232 |
| 0.3-0.6 | 867 | 0.4291 | -0.0178 | 0.0337 |
| 0.6-0.8 | 370 | 0.4432 | -0.0169 | 0.0284 |
| 0.8-1.0 | 49 | 0.5918 | -0.0056 | 0.0114 |
