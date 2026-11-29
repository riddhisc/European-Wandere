@echo off
REM Downloads the three.js files used by the game and creates index-offline.html (needs Windows 10+ for curl/PowerShell)
if not exist libs mkdir libs
curl -L -o libs\three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js
set B=https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js
curl -L -o libs\CopyShader.js %B%/shaders/CopyShader.js
curl -L -o libs\LuminosityHighPassShader.js %B%/shaders/LuminosityHighPassShader.js
curl -L -o libs\GammaCorrectionShader.js %B%/shaders/GammaCorrectionShader.js
curl -L -o libs\EffectComposer.js %B%/postprocessing/EffectComposer.js
curl -L -o libs\RenderPass.js %B%/postprocessing/RenderPass.js
curl -L -o libs\ShaderPass.js %B%/postprocessing/ShaderPass.js
curl -L -o libs\MaskPass.js %B%/postprocessing/MaskPass.js
curl -L -o libs\UnrealBloomPass.js %B%/postprocessing/UnrealBloomPass.js
powershell -Command "(Get-Content index.html) -replace 'https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js','libs/three.min.js' -replace 'https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/[a-z]+/','libs/' | Set-Content index-offline.html"
echo Done. Open index-offline.html
