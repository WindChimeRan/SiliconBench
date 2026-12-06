# SiliconBench Results — Qwen3-0.6B (agent)

**Model:** Qwen3-0.6B
**Split:** agent
**Generated:** 2026-12-06 14:45:23

## Concurrency: 1

| Metric | omlx | llamacpp | ollama | mlx_vlm | vllm_metal |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 99 / 1 | 99 / 1 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 240.0 | 265.3 | 214.6 | 191.5 | 96.7 |
| TTFT p50 (ms) | 219.2 | 189.3 | 155.1 | 148.9 | 65.5 |
| TTFT p99 (ms) | 521.1 | 900.9 | 761.4 | 474.3 | 402.5 |
| Throughput avg (tok/s) | 228.7 | 220.0 | 224.2 | 229.7 | 204.2 |
| Output throughput (tok/s) | 120.0 | 111.1 | 128.4 | 130.3 | 153.3 |
| Input throughput (tok/s) | 8584.4 | 7998.9 | 8223.1 | 9499.5 | 11096.5 |
| Total token throughput (tok/s) | 8704.4 | 8110.0 | 8351.4 | 9629.9 | 11249.8 |
| ITL avg (ms) | 4.4 | 4.5 | 4.5 | 4.4 | 4.9 |
| ITL p50 (ms) | 4.4 | 4.4 | 4.3 | 4.1 | 4.7 |
| Latency avg (s) | 0.50 | 0.54 | 0.50 | 0.45 | 0.38 |
| Latency p99 (s) | 1.51 | 1.74 | 1.39 | 1.58 | 1.62 |
| Wall time (s) | 49.7 | 53.1 | 50.0 | 44.9 | 38.5 |

## Concurrency: 8

| Metric | omlx | llamacpp | ollama | mlx_vlm | vllm_metal |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 99 / 1 | 99 / 1 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 755.5 | 1856.6 | 353.5 | 2424.3 | 189.7 |
| TTFT p50 (ms) | 586.2 | 1795.4 | 244.9 | 2153.0 | 106.2 |
| TTFT p99 (ms) | 2704.7 | 3806.2 | 1406.9 | 6606.6 | 725.9 |
| Throughput avg (tok/s) | 24.4 | 47.6 | 22.9 | 34.5 | 52.7 |
| Output throughput (tok/s) | 144.7 | 152.9 | 160.8 | 115.4 | 350.2 |
| Input throughput (tok/s) | 10575.8 | 10964.9 | 10285.4 | 8075.5 | 24122.6 |
| Total token throughput (tok/s) | 10720.5 | 11117.8 | 10446.2 | 8190.9 | 24472.8 |
| ITL avg (ms) | 41.0 | 21.0 | 43.7 | 29.0 | 19.0 |
| ITL p50 (ms) | 40.6 | 18.3 | 41.1 | 28.3 | 17.7 |
| Latency avg (s) | 3.16 | 3.11 | 3.19 | 4.20 | 1.37 |
| Latency p99 (s) | 14.35 | 8.95 | 13.75 | 12.93 | 6.60 |
| Wall time (s) | 40.4 | 38.7 | 40.0 | 52.8 | 17.7 |

## Concurrency: 16

| Metric | omlx | llamacpp | ollama | mlx_vlm | vllm_metal |
|--------|--------|--------|--------|--------|--------|
| Successful / Failed | 100 / 0 | 99 / 1 | 99 / 1 | 100 / 0 | 100 / 0 |
| TTFT avg (ms) | 3797.9 | 4719.8 | 599.1 | 6980.0 | 332.3 |
| TTFT p50 (ms) | 3698.5 | 4761.4 | 324.7 | 7039.7 | 160.9 |
| TTFT p99 (ms) | 7216.2 | 8264.1 | 4756.5 | 16967.5 | 1419.7 |
| Throughput avg (tok/s) | 22.2 | 48.0 | 15.5 | 36.0 | 29.7 |
| Output throughput (tok/s) | 136.1 | 154.1 | 209.3 | 101.6 | 384.2 |
| Input throughput (tok/s) | 10237.9 | 11089.8 | 13384.4 | 7627.9 | 25761.0 |
| Total token throughput (tok/s) | 10374.1 | 11243.8 | 13593.7 | 7729.5 | 26145.2 |
| ITL avg (ms) | 45.0 | 20.8 | 64.7 | 27.7 | 33.7 |
| ITL p50 (ms) | 46.4 | 18.5 | 60.9 | 25.4 | 33.2 |
| Latency avg (s) | 6.38 | 5.96 | 4.80 | 8.56 | 2.48 |
| Latency p99 (s) | 15.86 | 11.88 | 20.94 | 19.06 | 10.58 |
| Wall time (s) | 41.7 | 38.3 | 30.7 | 55.9 | 16.6 |

## Total Benchmark Duration

| Framework | omlx | llamacpp | ollama | mlx_vlm | vllm_metal |
|-----------|--------|--------|--------|--------|--------|
| Duration | 2.3m | 2.3m | 2.2m | 2.6m | 1.3m |
