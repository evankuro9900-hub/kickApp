---
name: kick-multi-viewer-smali
description: Work on the decompiled Kick Multi Viewer APK smali tree and update stream/chat behavior safely.
---

# Kick Multi Viewer smali workflow

This repo is an apktool decompile, not the original Kotlin/Gradle source. Prefer small, targeted smali edits and document every changed method.

## Key files

- `smali_classes4/com/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt.smali`: Gecko stream renderer; stream URL prefix should be `https://player.kick.com/` for player-only display.
- `smali_classes6/com/dpan/kickmultiviewer/ui/screens/ViewerScreenKt.smali`: viewer URL normalization; generated Kick URLs should also use `https://player.kick.com/`.
- `smali_classes4/com/dpan/kickmultiviewer/ui/components/StreamGridKt.smali`: grid/cell/chat UI; `ChatPanel` should load `https://kick.com/{slug}/chatroom`.
- `smali_classes3/com/dpan/kickmultiviewer/data/repo/AccountRepository.smali`: seeded and fallback account names should be `"Akun"` (not `akun_utama` / `akun_baru`).
- `smali_classes6/com/dpan/kickmultiviewer/ui/screens/ViewerScreenKt.smali`: "Tab baru" auto-naming uses the `"Akun "` prefix so new accounts read `Akun 1`, `Akun 2`, ... (not `akun_1`).
- `smali_classes7/com/dpan/kickmultiviewer/core/GeckoEngineProvider.smali`: GeckoSession settings and per-account context IDs.

## Verification commands

Search patch points:

```bash
rg 'https://player\.kick\.com/|https://kick\.com/[^"]*/chatroom|ChatPanel\(|"Akun"|"Akun "' \
   smali_classes3 smali_classes4 smali_classes6
```

Rebuild only when requested:

```bash
apktool b . -o dist/kick-multi-viewer-patched-unsigned.apk
zipalign -p -f 4 dist/kick-multi-viewer-patched-unsigned.apk dist/kick-multi-viewer-patched-aligned.apk
apksigner sign --ks <keystore.jks> --out dist/kick-multi-viewer-patched-signed.apk dist/kick-multi-viewer-patched-aligned.apk
apksigner verify --verbose dist/kick-multi-viewer-patched-signed.apk
```

Do not commit keystores, signed APK outputs, or other credentials. Large GeckoView binaries require Git LFS.
