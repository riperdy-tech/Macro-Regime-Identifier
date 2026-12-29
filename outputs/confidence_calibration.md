# LLM Confidence Calibration

Ledger rows: 11747  |  Directional calls: 8126

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 347 | 0.5620 | 0.0090 | 0.0196 |
| 0.3-0.6 | 2811 | 0.4248 | -0.0099 | 0.0199 |
| 0.6-0.8 | 1314 | 0.4521 | -0.0051 | 0.0101 |
| 0.8-1.0 | 192 | 0.4792 | -0.0044 | -0.0029 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 110 | 0.5364 | 0.0101 | 0.0181 |
| 0.3-0.6 | 759 | 0.4335 | -0.0163 | 0.0305 |
| 0.6-0.8 | 341 | 0.4457 | -0.0164 | 0.0266 |
| 0.8-1.0 | 48 | 0.6042 | -0.0035 | 0.0139 |
