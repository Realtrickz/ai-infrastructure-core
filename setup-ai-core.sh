#!/bin/bash

# =========================================================================
#   __        __              _         ____                            
#   \ \      / /_ _ _   _  __| | ___   / ___|___  _ __ _ __  ___        
#    \ \    / / _` | | | |/ _` |/ _ \ | |   / _ \| '__| '_ \/ __|       
#     \ \  / / (_| | |_| | (_| |  __/ | |__| (_) | |  | |_) \__ \       
#      \/  \/ \__,_|\__, |\__,_|\___|  \____\___/|_|  | .__/|___/       
#                   |___/                             |_|               
# =========================================================================
# SYSTEM STACK: Ubuntu 24.04 LTS + NVIDIA CUDA + vLLM Docker Architecture
# DEVELOPED BY: Wayde Corps Technology Innovation Lab
# =========================================================================

clear
echo -e "\e[1;34m=========================================================================\e[0m"
echo -e "\e[1;36m🚀 INITIATING WAYDE CORPS MULTI-MODEL DEPLOYMENT INTERFACE\e[0m"
echo -e "\e[1;34m=========================================================================\e[0m"

# 1. Hardware Safeguard Layer (Check for NVIDIA GPU)
if ! command -v nvidia-smi &> /dev/null; then
    echo -e "\e[1;31m❌ SYSTEM ERROR: NVIDIA Graphics Drivers not detected on this host.\e[0m"
    echo "Aborting deployment to prevent core infrastructure crash."
    exit 1
fi

TOTAL_VRAM=$(nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits | awk '{print $1}')
echo -e "\e[1;32mℹ️  HARDWARE VERIFICATION SUCCESSFUL: Detected $TOTAL_VRAM MiB VRAM\e[0m"
echo "-------------------------------------------------------------------------"

# 2. Model Selection Matrix
echo "Select the target AI Model for deployment:"
echo -e "1) \e[1;33mQwen 2.5 (7B Instruct)\e[0m    -> [Best for Coding/Logic | Open Architecture]"
echo -e "2) \e[1;33mMistral (7B Instruct)\e[0m    -> [Best for General Business | Highly Stable]"
echo -e "3) \e[1;33mGemma 3 (4B IT)\e[0m          -> [Ultra-Fast Lightweight | Low VRAM Footprint]"
echo "-------------------------------------------------------------------------"
read -p "Enter choice [1-3] (Default option is 2): " MODEL_CHOICE < /dev/tty

# Fallback/Default Logic to avoid configuration crashes
case $MODEL_CHOICE in
    1)
        MODEL_NAME="Qwen/Qwen2.5-7B-Instruct"
        ;;
    3)
        MODEL_NAME="google/gemma-3-4b-it"
        ;;
    2|*)
        MODEL_NAME="mistralai/Mistral-7B-Instruct-v0.2"
        ;;
esac

echo -e "\e[1;32m🎯 TARGET SELECTED:\e[0m $MODEL_NAME"
echo "-------------------------------------------------------------------------"

# 3. Environment Preparation
echo "🔄 Re-aligning system configurations..."
sudo systemctl restart docker

echo "🧹 Evicting old container layers to release port 8000 allocations..."
docker stop $(docker ps -a -q) 2>/dev/null
docker rm $(docker ps -a -q) 2>/dev/null

# 4. Engine Spawning Core
echo -e "\e[1;35m📦 SPINNING UP CONTAINERS & MOUNTING MATRIX WEIGHTS...\e[0m"
echo "Please wait, model mapping engine loading in background..."

docker run -d --gpus all \
  --restart always \
  -v ~/.cache/huggingface:/root/.cache/huggingface \
  -p 8000:8000 \
  --ipc=host \
  vllm/vllm-openai:latest \
  --model "$MODEL_NAME" \
  --gpu-memory-utilization 0.90

echo -e "\e[1;32m=========================================================================\e[0m"
echo -e "\e[1;36m✅ WAYDE CORPS ENGINE CORE STACK DEPLOYED SUCCESFULLY!\e[0m"
echo -e "\e[1;34m=========================================================================\e[0m"
echo "To spectate the live AI brain matrix allocation streams, execute:"
echo -e "\e[1;33m👉 docker logs -f \$(docker ps -q)\e[0m"
echo -e "\e[1;34m=========================================================================\e[0m"
