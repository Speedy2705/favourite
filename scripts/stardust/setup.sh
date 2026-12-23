#!/usr/bin/env bash
# Sets up everything needed to build the stardust page. Safe to run again.
set -euo pipefail
cd "$(dirname "$0")/../.."

npm ci
npm ci --prefix scripts/stardust   # complete font files, used only for subsetting

# MediaPipe needs these two system libraries on a bare Linux machine
if command -v apt-get >/dev/null && ! ldconfig -p | grep -q libEGL.so.1; then
  (apt-get update -q && apt-get install -y -q libegl1 libgles2) || echo "Install libegl1 and libgles2 by hand"
fi

python3 -m venv scripts/stardust/.venv
scripts/stardust/.venv/bin/pip install -q -r scripts/stardust/requirements.txt

models=scripts/stardust/models
base=https://storage.googleapis.com/mediapipe-models
mkdir -p "$models"
curl -sSfL -o "$models/face_landmarker.task" "$base/face_landmarker/face_landmarker/float16/1/face_landmarker.task"
curl -sSfL -o "$models/selfie_multiclass.tflite" "$base/image_segmenter/selfie_multiclass_256x256/float32/latest/selfie_multiclass_256x256.tflite"
if command -v sha256sum >/dev/null; then check="sha256sum"; else check="shasum -a 256"; fi
(cd "$models" && $check -c ../models.sha256)
echo "Stardust tools ready."
