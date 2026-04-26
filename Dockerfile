FROM runpod/worker-comfyui:5.8.5-base

WORKDIR /comfyui/custom_nodes

# Clone custom nodes
RUN git clone https://github.com/kijai/ComfyUI-Florence2.git
RUN git clone https://github.com/ltdrdata/ComfyUI-Impact-Subpack.git
RUN git clone https://github.com/ltdrdata/ComfyUI-Impact-Pack.git
RUN git clone https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite.git
RUN git clone https://github.com/pythongosssss/ComfyUI-Custom-Scripts.git
RUN git clone https://github.com/rgthree/rgthree-comfy.git
RUN git clone https://github.com/Gourieff/ComfyUI-ReActor.git

# Install custom node requirements
RUN for dir in */ ; do \
    if [ -f "$dir/requirements.txt" ]; then \
        pip install --no-cache-dir -r "$dir/requirements.txt"; \
    fi \
done

WORKDIR /comfyui

# Download models into image
RUN comfy model download \
  --url "https://huggingface.co/HyperX-Sentience/Juggernaut-Reborn/resolve/main/juggernaut_reborn.safetensors?download=true" \
  --relative-path models/checkpoints \
  --filename juggernaut_reborn.safetensors

RUN comfy model download \
  --url "https://huggingface.co/Comfy-Org/flux1-dev/resolve/main/flux1-dev-fp8.safetensors" \
  --relative-path models/checkpoints \
  --filename flux1-dev-fp8.safetensors

RUN comfy model download \
  --url "https://huggingface.co/Comfy-Org/USO_1.0_Repackaged/resolve/main/split_files/loras/uso-flux1-dit-lora-v1.safetensors" \
  --relative-path models/loras \
  --filename uso-flux1-dit-lora-v1.safetensors

RUN comfy model download \
  --url "https://huggingface.co/lokCX/4x-Ultrasharp/resolve/main/4x-UltraSharp.pth?download=true" \
  --relative-path models/upscale_models \
  --filename 4x-UltraSharp.pth

RUN comfy model download \
  --url "https://huggingface.co/Comfy-Org/USO_1.0_Repackaged/resolve/main/split_files/model_patches/uso-flux1-projector-v1.safetensors" \
  --relative-path models/model_patches \
  --filename uso-flux1-projector-v1.safetensors

RUN comfy model download \
  --url "https://huggingface.co/Comfy-Org/sigclip_vision_384/resolve/main/sigclip_vision_patch14_384.safetensors" \
  --relative-path models/clip_vision \
  --filename sigclip_vision_patch14_384.safetensors

# Copy GitHub repo images into ComfyUI input folder inside the image
COPY images/ /comfyui/input/