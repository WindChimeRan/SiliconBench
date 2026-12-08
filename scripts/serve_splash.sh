#!/bin/bash
# Start Splash server (https://github.com/incoai/splash)
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.sh"

if ! command -v splash &>/dev/null; then
    echo "Error: splash not found. Run install_splash.sh first."
    exit 1
fi

echo "=== Starting splash server on port $SPLASH_PORT ==="

# Splash supports quantized MLX / GGUF / NVFP4 checkpoints for its supported
# model families (Qwen3.6-35B-A3B, Qwen3.8-27B, Qwen4-35B-A3B, etc.) and refuses
# whole-BF16/F16 models. Prefer local $MLX_MODEL when available; callers can
# override with SPLASH_MODEL / SPLASH_MODEL_DIR / SPLASH_SERVE_EXTRA_ARGS.
SPLASH_ARGS=(
    --host 127.0.0.1
    --port "$SPLASH_PORT"
    --no-webui
)

if [ -n "${SPLASH_MODEL:-}" ]; then
    SPLASH_ARGS+=(--model "$SPLASH_MODEL")
    if [ -n "${SPLASH_MODEL_DIR:-}" ]; then
        SPLASH_ARGS+=(--model-dir "$SPLASH_MODEL_DIR")
    fi
elif [ -d "$MLX_MODEL" ] && [ -n "${MLX_REPO:-}" ]; then
    SPLASH_ARGS+=(--model "$MLX_REPO" --model-dir "$MLX_MODEL")
elif [ -f "$GGUF_MODEL" ]; then
    SPLASH_ARGS+=(--model "${GGUF_REPO:-local/model}" --model-dir "$GGUF_MODEL")
else
    echo "Error: no local MLX or GGUF model found for splash (set SPLASH_MODEL to pull from Hub)"
    exit 1
fi

if [ -n "${SPLASH_DRAFT_MODEL:-}" ]; then
    SPLASH_ARGS+=(--draft-model "$SPLASH_DRAFT_MODEL")
elif [ -n "${HF_HUB_CACHE:-}" ] && [ -n "${MODEL_NAME:-}" ]; then
    # Auto-detect cached incoai DFlash2 draft when serving a local --model-dir
    # (Splash's --model-dir mode runs offline and won't resolve Hub refs).
    _family=""
    case "$MODEL_NAME" in
        Qwen3.6-35B-A3B*) _family="Qwen3.6-35B-A3B" ;;
        Qwen3.8-27B*)     _family="Qwen3.8-27B" ;;
        Qwen4-35B-A3B*)   _family="Qwen4-35B-A3B" ;;
        Inkling-2-Mini*)  _family="Inkling-2-Mini" ;;
    esac
    if [ -n "$_family" ]; then
        _snap=$(ls -dt "$HF_HUB_CACHE/models--incoai--${_family}-DFlash2/snapshots/"* 2>/dev/null | head -n 1 || true)
        if [ -n "$_snap" ] && [ -d "$_snap" ]; then
            SPLASH_ARGS+=(--draft-model "$_snap")
        fi
    fi
fi

if [ "${SPLASH_ENABLE_VISION:-0}" != "1" ]; then
    SPLASH_ARGS+=(--language-only)
fi

if [ -n "${SPLASH_MAX_CONTEXT:-}" ]; then
    SPLASH_ARGS+=(--max-context "$SPLASH_MAX_CONTEXT")
fi

splash serve \
    "${SPLASH_ARGS[@]}" \
    ${SPLASH_SERVE_EXTRA_ARGS:-} \
    &> "$PROJECT_DIR/.frameworks/splash_server.log" &

echo $! > "$PROJECT_DIR/.frameworks/splash_server.pid"
SPLASH_PID=$(cat "$PROJECT_DIR/.frameworks/splash_server.pid")
echo "PID: $SPLASH_PID"

echo "Waiting for server to be ready..."
# Splash downloads its matching DFlash2 draft and compiles Metal pipelines on
# first start, so allow up to 600s while polling /ready.
for i in $(seq 1 600); do
    if ! kill -0 "$SPLASH_PID" 2>/dev/null; then
        echo "Error: splash server process $SPLASH_PID died during startup"
        tail -25 "$PROJECT_DIR/.frameworks/splash_server.log"
        exit 1
    fi
    if curl -sf "http://127.0.0.1:$SPLASH_PORT/ready" > /dev/null 2>&1; then
        echo "splash server is ready on port $SPLASH_PORT (pid $SPLASH_PID)"
        exit 0
    fi
    sleep 1
done

echo "Error: Server failed to start within 600 seconds"
tail -40 "$PROJECT_DIR/.frameworks/splash_server.log"
exit 1
