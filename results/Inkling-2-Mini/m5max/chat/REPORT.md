# SiliconBench Results — Inkling-2-Mini (chat)

**Model:** Inkling-2-Mini
**Split:** chat
**Generated:** 2026-12-08 10:17:46

## Concurrency: 1

| Metric | llamacpp | ollama | omlx | splash | vllm_metal |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 22 / 78 | 100 / 0 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 1224.7 | 1673.7 | 407.1 | 274.4 | 518.8 |
| TTFT p50 (ms) | 692.1 | 1775.5 | 304.6 | 194.9 | 358.8 |
| TTFT p99 (ms) | 4794.8 | 2649.0 | 1368.1 | 1054.7 | 1902.0 |
| Throughput avg (tok/s) | 41.1 | 371.9 | 89.4 | 182.8 | 62.7 |
| Output throughput (tok/s) | 30.5 | 21.5 | 71.8 | 136.3 | 51.2 |
| Input throughput (tok/s) | 225.4 | 82.1 | 526.3 | 998.8 | 383.0 |
| Total token throughput (tok/s) | 255.9 | 103.6 | 598.1 | 1135.1 | 434.2 |
| ITL avg (ms) | 24.3 | 2.7 | 11.2 | 5.5 | 16.0 |
| ITL p50 (ms) | 23.1 | 1.5 | 11.0 | 5.2 | 14.8 |
| Latency avg (s) | 4.70 | 2.10 | 2.01 | 1.06 | 2.77 |
| Latency p99 (s) | 12.20 | 3.63 | 4.11 | 2.81 | 6.68 |
| Wall time (s) | 469.9 | 177.4 | 201.2 | 106.0 | 276.6 |

## Concurrency: 2

| Metric | llamacpp | ollama | omlx | splash | vllm_metal |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 22 / 78 | 100 / 0 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 1379.3 | 3040.6 | 715.7 | 415.3 | 661.9 |
| TTFT p50 (ms) | 797.4 | 3339.8 | 544.5 | 235.6 | 492.0 |
| TTFT p99 (ms) | 4918.6 | 4388.5 | 2262.7 | 1743.6 | 2044.9 |
| Throughput avg (tok/s) | 18.7 | 193.7 | 50.6 | 117.2 | 37.4 |
| Output throughput (tok/s) | 31.8 | 23.8 | 80.7 | 175.7 | 63.8 |
| Input throughput (tok/s) | 234.3 | 90.8 | 599.1 | 1273.0 | 470.0 |
| Total token throughput (tok/s) | 266.1 | 114.6 | 679.8 | 1448.7 | 533.9 |
| ITL avg (ms) | 53.4 | 5.2 | 19.8 | 8.5 | 26.7 |
| ITL p50 (ms) | 50.3 | 2.8 | 19.6 | 8.1 | 25.2 |
| Latency avg (s) | 9.01 | 3.86 | 3.53 | 1.66 | 4.48 |
| Latency p99 (s) | 24.93 | 6.46 | 7.33 | 4.06 | 10.63 |
| Wall time (s) | 452.0 | 160.3 | 176.8 | 83.2 | 225.3 |

## Concurrency: 4

| Metric | llamacpp | ollama | omlx | splash | vllm_metal |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 22 / 78 | 100 / 0 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 1806.5 | 6006.4 | 795.8 | 536.0 | 899.7 |
| TTFT p50 (ms) | 1114.3 | 6044.8 | 576.4 | 278.7 | 674.7 |
| TTFT p99 (ms) | 5900.1 | 9461.1 | 2712.8 | 2595.1 | 3041.0 |
| Throughput avg (tok/s) | 11.7 | 79.9 | 30.9 | 67.5 | 23.5 |
| Output throughput (tok/s) | 40.9 | 24.0 | 105.6 | 214.8 | 81.3 |
| Input throughput (tok/s) | 300.1 | 91.5 | 773.4 | 1571.2 | 598.0 |
| Total token throughput (tok/s) | 341.0 | 115.5 | 879.0 | 1786.0 | 679.3 |
| ITL avg (ms) | 85.4 | 12.5 | 32.3 | 14.8 | 42.6 |
| ITL p50 (ms) | 77.4 | 4.6 | 32.2 | 15.0 | 40.3 |
| Latency avg (s) | 14.08 | 7.97 | 5.45 | 2.67 | 6.99 |
| Latency p99 (s) | 32.45 | 14.54 | 10.88 | 6.63 | 17.51 |
| Wall time (s) | 352.9 | 159.1 | 136.9 | 67.4 | 177.1 |

## Total Benchmark Duration

| Framework | llamacpp | ollama | omlx | splash | vllm_metal |
|-----------|--------|--------|--------|--------|--------|
| Duration | 21.8m | 8.5m | 9.1m | 4.4m | 11.6m |
