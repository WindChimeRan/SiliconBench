#!/bin/bash
# Start mlx_vlm server
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.sh"

VENV_DIR="$VENVS_DIR/mlx_vlm"

if [ ! -d "$VENV_DIR" ]; then
    echo "Error: mlx_vlm venv not found at $VENV_DIR. Run install_mlx_vlm.sh first."
    exit 1
fi

source "$VENV_DIR/bin/activate"

echo "=== Starting mlx_vlm server on port $MLX_VLM_PORT ==="

python -m mlx_vlm.server \
    --model "${MLX_VLM_MODEL:-$MLX_MODEL}" \
    --host 127.0.0.1 \
    --port "$MLX_VLM_PORT" \
    ${MLX_VLM_SERVE_EXTRA_ARGS:-} \
    &> "$PROJECT_DIR/.frameworks/mlx_vlm_server.log" &

echo $! > "$PROJECT_DIR/.frameworks/mlx_vlm_server.pid"
MLX_VLM_PID=$(cat "$PROJECT_DIR/.frameworks/mlx_vlm_server.pid")
echo "PID: $MLX_VLM_PID"

echo "Waiting for server to be ready..."
for i in $(seq 1 300); do
    if ! kill -0 "$MLX_VLM_PID" 2>/dev/null; then
        echo "Error: mlx_vlm server process $MLX_VLM_PID died during startup"
        tail -20 "$PROJECT_DIR/.frameworks/mlx_vlm_server.log"
        exit 1
    fi
    HEALTH=$(curl -sf "http://127.0.0.1:$MLX_VLM_PORT/health" 2>/dev/null || true)
    if echo "$HEALTH" | grep -q '"model_ready":true'; then
        echo "mlx_vlm server is ready on port $MLX_VLM_PORT (pid $MLX_VLM_PID)"
        exit 0
    fi
    sleep 1
done

echo "Error: Server failed to start within 300 seconds"
cat "$PROJECT_DIR/.frameworks/mlx_vlm_server.log"
exit 1
