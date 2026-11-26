#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="${1:-/tmp/facefusion}"

echo "[1/3] Installing ffmpeg..."
apt-get update -qq && apt-get install -y -qq ffmpeg > /dev/null

echo "[2/3] Cloning FaceFusion into ${INSTALL_DIR}..."
if [ ! -d "${INSTALL_DIR}" ]; then
  git clone https://github.com/facefusion/facefusion.git "${INSTALL_DIR}"
fi

cd "${INSTALL_DIR}"

echo "[3/3] Installing FaceFusion with CUDA ONNX Runtime..."
python install.py --onnxruntime cuda --skip-conda

echo "Setup complete! FaceFusion is ready in ${INSTALL_DIR}."
