# Kick Multi Viewer — Decompiled APK Source/Patch Tree

This repository is based on an `apktool` decompile of the provided `app-debug.apk` (`com.dpan.kickmultiviewer.debug`, version `0.1.0`). It is **not** the original Gradle/Kotlin project; most app logic is in smali bytecode.

If this GitHub repo only contains the curated patch/source files, download the full apktool tree from the release asset named `kick-multi-viewer-decompiled-patched-source.tar.gz`.

## Current patch status

Applied patches:

1. Stream pages now target Kick player embed URLs instead of the full Kick website:
   - `https://kick.com/{slug}` -> `https://player.kick.com/{slug}`
2. The previous static `ChatPanel` placeholder was replaced with a GeckoView-backed chat panel that loads Kick's official OBS/chat popout URL:
   - `https://kick.com/popout/{slug}/chat`

The user asked to stop before rebuilding the APK, so this repo contains the source/decompile tree and documentation, not a rebuilt APK.

## Important files

- `smali_classes4/com/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt.smali`
  - Main stream GeckoSession renderer.
  - Patched stream base URL at the `const-string` for `https://player.kick.com/`.
- `smali_classes6/com/dpan/kickmultiviewer/ui/screens/ViewerScreenKt.smali`
  - Viewer screen URL normalization and channel slug parsing.
  - Patched default/generated URL base to `https://player.kick.com/`.
- `smali_classes4/com/dpan/kickmultiviewer/ui/components/StreamGridKt.smali`
  - Stream cell/grid and chat panel UI.
  - `ChatPanel(...)` now builds `https://kick.com/popout/{slug}/chat` and embeds it via `LiveWebSurfaceKt.LoginWebSurface(...)`.
- `smali_classes7/com/dpan/kickmultiviewer/core/GeckoEngineProvider.smali`
  - GeckoSession creation, per-account context, JavaScript/user-agent settings.

## Rebuild notes

If you want to rebuild later:

```bash
apktool b . -o dist/kick-multi-viewer-patched-unsigned.apk
zipalign -p -f 4 dist/kick-multi-viewer-patched-unsigned.apk dist/kick-multi-viewer-patched-aligned.apk
apksigner sign --ks <keystore.jks> --out dist/kick-multi-viewer-patched-signed.apk dist/kick-multi-viewer-patched-aligned.apk
apksigner verify --verbose dist/kick-multi-viewer-patched-signed.apk
```

For quick local debug signing, create/use a debug keystore. Do not commit keystores or signed APKs unless intentionally distributing a build.

## GitHub size note

The full apktool tree contains GeckoView native binaries. `lib/arm64-v8a/libxul.so` is over 100MB, so pushing the complete tree as normal Git history requires Git LFS for native binaries (`*.so`) and `assets/omni.ja`. `.gitattributes` is configured for that workflow, but a release asset is the simplest way to share the complete decompiled package.
