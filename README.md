# OpenRCD — Hybris GPU Packages (`OpenRCD/external_package_hybris`)

Buildroot packages enabling hardware-accelerated OpenGL ES 3.2 / EGL on the AutoChips AC8257 PowerVR Rogue GE8300 (`DDK 1.10@5130912`) using stock Android 9 Bionic vendor blobs:

- `android-headers/` — Android API 28 (`9.0 Pie`) system/hardware headers required by `libhybris`.
- `libhybris/` — `libhybris` bridge configured for `arm64` with `fbdev`, `hwcomposer`, and `wayland` EGL platforms.
