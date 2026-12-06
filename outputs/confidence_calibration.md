# LLM Confidence Calibration

Ledger rows: 10033  |  Directional calls: 6929

Diagnostic instrumentation only. No recalibration applied. Buckets are unreliable until directional calls are plentiful (target >= 200).

## Horizon 1m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 261 | 0.5632 | 0.0113 | 0.0235 |
| 0.3-0.6 | 2013 | 0.4123 | -0.0131 | 0.0250 |
| 0.6-0.8 | 845 | 0.4355 | -0.0077 | 0.0131 |
| 0.8-1.0 | 118 | 0.4407 | -0.0082 | -0.0086 |

## Horizon 3m

| Confidence Bucket | N | Hit Rate | Avg Signed Rel Return | Avg Raw Rel Return |
| --- | --- | --- | --- | --- |
| 0.0-0.3 | 68 | 0.4559 | -0.0022 | 0.0032 |
| 0.3-0.6 | 432 | 0.4931 | -0.0023 | 0.0120 |
| 0.6-0.8 | 238 | 0.4874 | -0.0075 | 0.0118 |
| 0.8-1.0 | 35 | 0.7143 | 0.0158 | 0.0082 |
