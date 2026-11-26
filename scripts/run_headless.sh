#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <source_image> <target_video> [output_video]"
  echo "Example: $0 /kaggle/input/data/face.jpg /kaggle/input/data/video.mp4 /kaggle/working/output.mp4"
  exit 1
fi

SOURCE_IMAGE="$1"
TARGET_VIDEO="$2"
OUTPUT_VIDEO="${3:-/kaggle/working/output.mp4}"
FACEFUSION_DIR="${FACEFUSION_DIR:-/tmp/facefusion}"

cd "${FACEFUSION_DIR}"

python facefusion.py headless-run \
  --source-paths "${SOURCE_IMAGE}" \
  --target-path "${TARGET_VIDEO}" \
  --output-path "${OUTPUT_VIDEO}" \
  --processors face_swapper face_enhancer \
  --face-swapper-model inswapper_128_fp16 \
  --face-enhancer-model gfpgan_1.4 \
  --face-enhancer-blend 80 \
  --execution-providers cuda
