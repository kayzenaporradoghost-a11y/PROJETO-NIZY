# NIZY — Nemotron Bolt workstream

This directory is an isolated model workstream. It does not change the existing ZIP-Sem-Senha Android app on `main`, and it does not modify Nova-network.

## Target requested

- NIZY conversational model for Android ARM64 / Galaxy A7 2018 (Android 10).
- Final downloadable model target: approximately 1.3–2.0 GB.
- Portuguese-BR conversation must be tested, not assumed.
- Speech recognition (STT) and speech synthesis (TTS) are separate runtime components; the Nemotron checkpoint itself is text-in/text-out.
- Deliverable must include actual trained student weights in GGUF plus checksums and a reproducible test report. A script or app shell is not the model.

## Teacher/base checkpoint

Official NVIDIA source:
- Repository: https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-4GB
- File: `Nemotron-3.5-Bolt-E4B-Q4_K_M.gguf`
- Architecture: Gemma-4-E4B; 8B total / 4B effective; Q4_K_M.
- License: OpenMDW-1.1 (Gemma 4 component: Apache-2.0).
- Model card describes text input and text output.

The official Q4 checkpoint is about 6.18 GB, so it is **not** the final 1.3–2.0 GB deliverable and is not a realistic direct load on a phone with roughly 3.8 GB RAM. Do not rename or relabel this teacher file as NIZY.

## Required route to the requested size

A smaller student model must be trained/distilled from permitted teacher outputs and/or licensed training data, then quantized and evaluated. Quantizing the 4B-effective/8B-total teacher cannot be represented as equivalent to producing a 1.3–2.0 GB student. Training the student requires a suitable GPU training environment; the known 10-vCPU CPU-only VPS is suitable for data preparation, evaluation and conversion experiments, not practical full distillation of this model.

## Current status

- [x] Isolated Git branch created.
- [x] Official teacher checkpoint and license identified.
- [x] Download script prepared.
- [ ] Teacher weights downloaded into a build environment.
- [ ] Portuguese-BR dataset prepared and license-checked.
- [ ] Student architecture and distillation run selected.
- [ ] Student weights trained.
- [ ] GGUF quantized to 1.3–2.0 GB (only if quality/size tests pass).
- [ ] STT/TTS chosen and integrated as separate offline components.
- [ ] Android 10 / SM-A750G latency, RAM and stability tests passed.

No final NIZY weights have been created yet.