# Composants tiers

Ce dossier contient des fichiers non modifiés, utilisés pour lire le texte d'une photo de paquet directement sur le téléphone :

- `tesseract.min.js`, `worker.min.js` : Tesseract.js 7.0.0 (licence Apache 2.0) — https://github.com/naptha/tesseract.js
- `tesseract-core-simd-lstm.wasm.js` : tesseract.js-core 7.0.0 (licence Apache 2.0) — https://github.com/naptha/tesseract.js-core
- `fra.traineddata.gz` : données de langue française de Tesseract, variante `4.0.0_best_int` (licence Apache 2.0) — https://github.com/tesseract-ocr/tessdata_best

Ces fichiers ne sont téléchargés par l'app qu'à la première lecture de photo.
