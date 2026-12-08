# Model profile: Inkling-2-Mini (4-bit / NVFP4 release)
#
# Official release is thinkingmachines/Inkling-2-Mini (NVFP4 via
# hf_quant_config.json), loaded directly by vllm-metal (with DFlash2
# speculative decoding from PR #1517) and splash. MLX engines use
# mlx-community/Inkling-2-Mini-4bit; llama.cpp uses Unsloth UD-Q4_K_M;
# Ollama uses the official inkling-2-mini tag.
MODEL_NAME="Inkling-2-Mini"
GGUF_REPO="unsloth/Inkling-2-Mini-GGUF"
GGUF_FILE="Inkling-2-Mini-UD-Q4_K_M.gguf"
MLX_REPO="mlx-community/Inkling-2-Mini-4bit"
MLX_DIR_NAME="Inkling-2-Mini-4bit-mlx"
HF_REPO="thinkingmachines/Inkling-2-Mini"
HF_DIR_NAME="Inkling-2-Mini"
MLX_VLM_MODEL="$MODELS_DIR/$HF_DIR_NAME"
OLLAMA_MODEL_NAME="inkling-2-mini:latest"
VLLM_METAL_SPECULATIVE_CONFIG='{"method":"dflash","model":"RedHatAI/Inkling-2-Mini-speculator.dflash2","num_speculative_tokens":8}'
