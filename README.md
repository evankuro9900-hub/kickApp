# Kick Multi Viewer — Decompiled APK Source/Patch Tree

This repository is based on an `apktool` decompile of the provided `app-debug.apk` (`com.dpan.kickmultiviewer.debug`, version `0.1.0`). It is **not** the original Gradle/Kotlin project; most app logic is in smali bytecode.

If this GitHub repo only contains the curated patch/source files, download the full apktool tree from the release asset named `kick-multi-viewer-decompiled-patched-source.tar.gz`.

## Current patch status

Applied patches:

1. Stream pages now target Kick player embed URLs instead of the full Kick website:
   - `https://kick.com/{slug}` -> `https://player.kick.com/{slug}`
2. The previous static `ChatPanel` placeholder was replaced with a GeckoView-backed chat panel that loads Kick's per-channel chatroom URL:
   - `https://kick.com/{slug}/chatroom`
3. Default account names humanised so the auto-generated placeholders match the rest of the UI before the user renames them:
   - Seeded account: `akun_utama` -> `Akun`
   - Fallback for blank input in add-account flow: `akun_baru` -> `Akun`
   - Auto-numbered "Tab baru" accounts: `akun_<n>` -> `Akun <n>`

The user asked to stop before rebuilding the APK, so this repo contains the source/decompile tree and documentation, not a rebuilt APK.

## Important files

- `smali_classes4/com/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt.smali`
  - Main stream GeckoSession renderer.
  - Patched stream base URL at the `const-string` for `https://player.kick.com/`.
- `smali_classes6/com/dpan/kickmultiviewer/ui/screens/ViewerScreenKt.smali`
  - Viewer screen URL normalization and channel slug parsing.
  - Patched default/generated URL base to `https://player.kick.com/`.
  - Patched the "Tab baru" account-name builder from `"akun_" + n` to `"Akun " + n`.
- `smali_classes4/com/dpan/kickmultiviewer/ui/components/StreamGridKt.smali`
  - Stream cell/grid and chat panel UI.
  - `ChatPanel(...)` now builds `https://kick.com/{slug}/chatroom` and embeds it via `LiveWebSurfaceKt.LoginWebSurface(...)`.
- `smali_classes3/com/dpan/kickmultiviewer/data/repo/AccountRepository.smali`
  - `ensureSeed(...)`: seeded account name is `"Akun"`.
  - `addAccount(...)`: blank-input fallback name is `"Akun"`.
- `smali_classes4/com/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1.smali`
  - Submit handler's blank-input fallback name is `"Akun"`.
- `smali_classes7/com/dpan/kickmultiviewer/core/GeckoEngineProvider.smali`
  - GeckoSession creation, per-account context, JavaScript/user-agent settings.

## Not yet patched

Two follow-up requests still need work and are intentionally out of scope of this patch because they require non-trivial new smali (anonymous inner classes for GeckoSession delegates and/or new Compose components) and the previous session explicitly paused the rebuild/test loop:

- Auto-rename each account to the Kick username that is logged into that account's `GeckoSession` (needs a `NavigationDelegate`/`ContentDelegate` hook or a JS-injection bridge plus a `MainViewModel.renameAccount(...)` call).
- A built-in "Follow channel" affordance on each stream cell (needs a new `Composable` button in `StreamGridKt` plus either a Kick-API `fetch` from inside the active account's session or a deep-link into `https://kick.com/{slug}`).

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
