# SiliconBench Results — Qwen3-0.6B (chat)

**Model:** Qwen3-0.6B
**Split:** chat
**Generated:** 2026-12-06 14:39:14

## Concurrency: 1

| Metric | vllm_metal | llamacpp | omlx | mlx_vlm | ollama |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 100 / 0 | 100 / 0 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 33.2 | 54.2 | 69.7 | 47.1 | 50.3 |
| TTFT p50 (ms) | 23.5 | 31.3 | 54.5 | 25.9 | 32.5 |
| TTFT p99 (ms) | 119.6 | 217.1 | 230.6 | 250.6 | 194.2 |
| Throughput avg (tok/s) | 250.7 | 266.2 | 277.7 | 291.2 | 271.0 |
| Output throughput (tok/s) | 214.5 | 202.6 | 199.0 | 224.4 | 205.9 |
| Input throughput (tok/s) | 4488.7 | 4423.5 | 4242.2 | 4694.4 | 4805.6 |
| Total token throughput (tok/s) | 4703.2 | 4626.2 | 4441.2 | 4918.7 | 5011.5 |
| ITL avg (ms) | 4.0 | 3.8 | 3.6 | 3.4 | 3.7 |
| ITL p50 (ms) | 3.9 | 3.6 | 3.8 | 3.2 | 3.5 |
| Latency avg (s) | 0.22 | 0.23 | 0.23 | 0.21 | 0.21 |
| Latency p99 (s) | 1.16 | 0.95 | 0.99 | 0.93 | 0.92 |
| Wall time (s) | 22.2 | 22.5 | 23.5 | 21.2 | 20.8 |

## Concurrency: 8

| Metric | vllm_metal | llamacpp | omlx | mlx_vlm | ollama |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 100 / 0 | 100 / 0 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 70.1 | 504.8 | 253.1 | 351.8 | 106.5 |
| TTFT p50 (ms) | 43.3 | 511.0 | 188.3 | 286.7 | 83.4 |
| TTFT p99 (ms) | 188.0 | 999.9 | 1289.0 | 939.0 | 290.5 |
| Throughput avg (tok/s) | 107.2 | 116.2 | 48.4 | 50.9 | 39.1 |
| Output throughput (tok/s) | 729.3 | 395.5 | 299.7 | 288.8 | 278.5 |
| Input throughput (tok/s) | 15272.8 | 8584.9 | 6544.8 | 6196.7 | 6371.0 |
| Total token throughput (tok/s) | 16002.2 | 8980.4 | 6844.5 | 6485.5 | 6649.5 |
| ITL avg (ms) | 9.3 | 8.6 | 20.6 | 19.6 | 25.6 |
| ITL p50 (ms) | 8.7 | 8.0 | 19.8 | 19.4 | 23.5 |
| Latency avg (s) | 0.51 | 0.90 | 1.20 | 1.27 | 1.22 |
| Latency p99 (s) | 2.33 | 2.73 | 5.42 | 6.03 | 5.69 |
| Wall time (s) | 6.5 | 11.6 | 15.2 | 16.1 | 15.7 |

## Concurrency: 16

| Metric | vllm_metal | llamacpp | omlx | mlx_vlm | ollama |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 100 / 0 | 100 / 0 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 115.4 | 1335.9 | 1241.4 | 1266.1 | 138.3 |
| TTFT p50 (ms) | 76.4 | 1518.3 | 1290.1 | 1251.7 | 99.2 |
| TTFT p99 (ms) | 296.0 | 1951.5 | 1873.7 | 3237.4 | 608.9 |
| Throughput avg (tok/s) | 70.9 | 115.5 | 43.8 | 31.3 | 36.3 |
| Output throughput (tok/s) | 873.2 | 399.2 | 303.3 | 260.8 | 467.9 |
| Input throughput (tok/s) | 18095.9 | 8677.7 | 6540.4 | 5378.9 | 10933.4 |
| Total token throughput (tok/s) | 18969.2 | 9077.0 | 6843.7 | 5639.7 | 11401.3 |
| ITL avg (ms) | 14.1 | 8.7 | 22.8 | 31.9 | 27.5 |
| ITL p50 (ms) | 13.8 | 7.7 | 22.3 | 29.7 | 28.2 |
| Latency avg (s) | 0.79 | 1.73 | 2.30 | 2.81 | 1.31 |
| Latency p99 (s) | 2.93 | 3.81 | 7.08 | 12.17 | 4.07 |
| Wall time (s) | 5.5 | 11.5 | 15.2 | 18.5 | 9.2 |

## Total Benchmark Duration

| Framework | vllm_metal | llamacpp | omlx | mlx_vlm | ollama |
|-----------|--------|--------|--------|--------|--------|
| Duration | 38.4s | 48.0s | 58.6s | 58.0s | 54.2s |
