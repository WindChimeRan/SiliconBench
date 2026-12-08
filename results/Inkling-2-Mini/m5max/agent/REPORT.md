# SiliconBench Results — Inkling-2-Mini (agent)

**Model:** Inkling-2-Mini
**Split:** agent
**Generated:** 2026-12-08 10:17:46

## Concurrency: 1

| Metric | llamacpp | vllm_metal | ollama | splash | omlx |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 97 / 3 | 99 / 1 | 58 / 42 | 100 / 0 | 97 / 3 |
| TTFT avg (ms) | 6266.2 | 2065.1 | 1980.6 | 897.7 | 1565.5 |
| TTFT p50 (ms) | 4595.6 | 1654.8 | 1686.2 | 698.2 | 1160.2 |
| TTFT p99 (ms) | 18726.0 | 6853.8 | 6132.6 | 3800.5 | 4220.1 |
| Throughput avg (tok/s) | 36.7 | 51.0 | 208.5 | 157.2 | 96.4 |
| Output throughput (tok/s) | 15.8 | 32.6 | 37.4 | 88.7 | 48.8 |
| Input throughput (tok/s) | 470.0 | 1003.9 | 868.3 | 2783.9 | 1513.4 |
| Total token throughput (tok/s) | 485.7 | 1036.5 | 905.8 | 2872.6 | 1562.2 |
| ITL avg (ms) | 27.2 | 19.6 | 4.8 | 6.4 | 10.4 |
| ITL p50 (ms) | 27.4 | 18.7 | 2.4 | 6.3 | 10.0 |
| Latency avg (s) | 12.21 | 5.71 | 3.07 | 2.05 | 3.77 |
| Latency p99 (s) | 28.19 | 12.11 | 6.27 | 5.10 | 7.41 |
| Wall time (s) | 1192.4 | 566.2 | 310.5 | 205.0 | 369.7 |

## Concurrency: 2

| Metric | llamacpp | vllm_metal | ollama | splash | omlx |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 97 / 3 | 99 / 1 | 58 / 42 | 100 / 0 | 97 / 3 |
| TTFT avg (ms) | 7225.6 | 2295.2 | 3655.1 | 1462.0 | 2230.2 |
| TTFT p50 (ms) | 5066.1 | 1866.5 | 2784.8 | 1041.8 | 1710.8 |
| TTFT p99 (ms) | 28085.7 | 7069.1 | 11098.1 | 7217.8 | 7517.1 |
| Throughput avg (tok/s) | 12.9 | 25.3 | 90.0 | 86.6 | 44.4 |
| Output throughput (tok/s) | 15.8 | 38.4 | 38.2 | 103.3 | 52.9 |
| Input throughput (tok/s) | 473.1 | 1211.8 | 886.4 | 3156.9 | 1597.6 |
| Total token throughput (tok/s) | 488.9 | 1250.1 | 924.6 | 3260.2 | 1650.6 |
| ITL avg (ms) | 77.5 | 39.5 | 11.1 | 11.5 | 22.5 |
| ITL p50 (ms) | 66.2 | 36.4 | 6.8 | 10.9 | 21.0 |
| Latency avg (s) | 24.29 | 9.45 | 6.15 | 3.61 | 7.13 |
| Latency p99 (s) | 51.84 | 20.78 | 13.08 | 9.65 | 13.18 |
| Wall time (s) | 1184.5 | 469.1 | 304.1 | 180.7 | 350.2 |

## Concurrency: 4

| Metric | llamacpp | vllm_metal | ollama | splash | omlx |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 97 / 3 | 99 / 1 | 58 / 42 | 100 / 0 | 97 / 3 |
| TTFT avg (ms) | 8158.7 | 2772.3 | 7431.5 | 2242.8 | 3409.6 |
| TTFT p50 (ms) | 5177.0 | 2184.0 | 5579.1 | 1159.3 | 2872.3 |
| TTFT p99 (ms) | 27890.0 | 8887.3 | 27489.6 | 16241.9 | 12394.2 |
| Throughput avg (tok/s) | 6.1 | 13.3 | 38.3 | 44.8 | 24.8 |
| Output throughput (tok/s) | 17.3 | 43.9 | 35.6 | 114.8 | 63.2 |
| Input throughput (tok/s) | 545.9 | 1409.9 | 826.5 | 3629.2 | 1892.6 |
| Total token throughput (tok/s) | 563.2 | 1453.8 | 862.1 | 3744.0 | 1955.9 |
| ITL avg (ms) | 163.8 | 75.4 | 26.1 | 22.3 | 40.3 |
| ITL p50 (ms) | 146.9 | 67.2 | 17.4 | 21.4 | 38.5 |
| Latency avg (s) | 41.97 | 16.24 | 13.45 | 6.25 | 12.06 |
| Latency p99 (s) | 91.99 | 45.28 | 28.59 | 21.14 | 22.81 |
| Wall time (s) | 1026.6 | 403.2 | 326.2 | 157.2 | 295.6 |

## Total Benchmark Duration

| Framework | llamacpp | vllm_metal | ollama | splash | omlx |
|-----------|--------|--------|--------|--------|--------|
| Duration | 59.3m | 25.3m | 16.7m | 9.5m | 17.8m |
