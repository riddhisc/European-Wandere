#!/bin/sh
# Downloads the three.js files used by the game and creates index-offline.html
set -e
mkdir -p libs
B=https://cdn.jsdelivr.net/npm/three@0.128.0
curl -L -o libs/three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js
for f in shaders/CopyShader shaders/LuminosityHighPassShader shaders/GammaCorrectionShader postprocessing/EffectComposer postprocessing/RenderPass postprocessing/ShaderPass postprocessing/MaskPass postprocessing/UnrealBloomPass; do
  curl -L -o libs/$(basename $f).js $B/examples/js/$f.js
done
sed -e 's#https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js#libs/three.min.js#' \
    -e 's#https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/[a-z]*/#libs/#' index.html > index-offline.html
echo "Done. Open index-offline.html"
