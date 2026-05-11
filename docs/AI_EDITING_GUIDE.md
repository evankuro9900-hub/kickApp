# AI Editing Guide

Use this guide when another AI/developer continues editing this APK decompile.

## Goal of the patch

The user reported two issues:

1. Live chat is missing (`livechat gada`).
2. Streams display the full Kick website instead of only the stream/player.

## Architecture discovered

- UI is Jetpack Compose compiled into smali.
- Web rendering uses Mozilla GeckoView, not Android `WebView`.
- `GeckoEngineProvider.newSession(accountId, userAgent, fingerprintProtection)` creates isolated Gecko sessions per account/profile.
- Stream cells call `LiveWebSurfaceKt.LiveWebSurface(slug, accountId, modifier, composer, changed, default)` to load stream content.
- Login sheet uses `LiveWebSurfaceKt.LoginWebSurface(accountId, initialUrl, modifier, composer, changed, default)` to load arbitrary Kick pages in an account-scoped Gecko session.

## Patch locations

### Stream-only player

File: `smali_classes4/com/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt.smali`

Look for:

```smali
const-string v7, "https://player.kick.com/"
```

This used to be `https://kick.com/`. It is the direct stream load URL prefix.

File: `smali_classes6/com/dpan/kickmultiviewer/ui/screens/ViewerScreenKt.smali`

Look for both occurrences of:

```smali
const-string v2, "https://player.kick.com/"
```

These used to be `https://kick.com/` and control generated/default normalized URLs.

### Live chat

File: `smali_classes4/com/dpan/kickmultiviewer/ui/components/StreamGridKt.smali`

The method:

```smali
.method private static final ChatPanel(Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V
```

was simplified/replaced. It now:

1. Builds `https://kick.com/popout/{slug}/chat`.
2. Creates a full-width `Modifier` with fixed `360dp` height.
3. Calls:

```smali
Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt;->LoginWebSurface(
    Ljava/lang/String;
    Ljava/lang/String;
    Landroidx/compose/ui/Modifier;
    Landroidx/compose/runtime/Composer;
    II
)V
```

The first argument is currently the `slug`, reused as Gecko `accountId` for chat session isolation. If future source is available, prefer passing the actual selected `accountId` into `ChatPanel`.

## Known caveats

- This is a smali patch, so it is fragile compared with editing original Kotlin/Gradle source.
- The chat uses Kick's documented OBS popout URL, not an unofficial third-party chat service.
- The chat popout may show a disconnected/login state when not logged in, but Kick documentation says messages can still appear.
- The patch has not been rebuilt/tested because the user explicitly requested no rebuild.

## Recommended next steps

1. If original Kotlin source is found, port these changes there instead of continuing smali edits.
2. If continuing smali: rebuild with apktool, sign, install on a test device, and watch logcat for VerifyError/ClassCastException/Compose runtime errors.
3. Test with a known live channel slug.
4. If chat needs sending messages, ensure the Gecko account/session used by chat is logged into Kick.
