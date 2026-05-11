.class public final Lcom/dpan/kickmultiviewer/data/AppSettings;
.super Ljava/lang/Object;
.source "Models.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008$\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0089\u0001\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0012\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J\t\u0010&\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\'\u001a\u00020\u0005H\u00c6\u0003J\t\u0010(\u001a\u00020\u0005H\u00c6\u0003J\t\u0010)\u001a\u00020\u0005H\u00c6\u0003J\t\u0010*\u001a\u00020\u0005H\u00c6\u0003J\t\u0010+\u001a\u00020\u0005H\u00c6\u0003J\t\u0010,\u001a\u00020\u0005H\u00c6\u0003J\t\u0010-\u001a\u00020\u0005H\u00c6\u0003J\t\u0010.\u001a\u00020\u0005H\u00c6\u0003J\t\u0010/\u001a\u00020\u000eH\u00c6\u0003J\t\u00100\u001a\u00020\u000eH\u00c6\u0003J\t\u00101\u001a\u00020\u0005H\u00c6\u0003J\t\u00102\u001a\u00020\u0012H\u00c6\u0003J\u008b\u0001\u00103\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\u00052\u0008\u0008\u0002\u0010\n\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00052\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0012H\u00c6\u0001J\u0013\u00104\u001a\u00020\u00052\u0008\u00105\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00106\u001a\u000207H\u00d6\u0001J\t\u00108\u001a\u00020\u000eH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0018R\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0018R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0018R\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0018R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0018R\u0011\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0018R\u0011\u0010\u000c\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018R\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!R\u0011\u0010\u000f\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010!R\u0011\u0010\u0010\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u0018R\u0011\u0010\u0011\u001a\u00020\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%\u00a8\u00069"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/data/AppSettings;",
        "",
        "globalVolume",
        "",
        "syncRefresh",
        "",
        "muteInactiveTabs",
        "autoClaimDrops",
        "autoReconnect",
        "preventSleep",
        "backgroundPlayback",
        "webrtcDisabled",
        "fingerprintProtection",
        "defaultUserAgent",
        "",
        "defaultQuality",
        "proxyEnabledGlobally",
        "layout",
        "Lcom/dpan/kickmultiviewer/data/LayoutKind;",
        "<init>",
        "(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)V",
        "getGlobalVolume",
        "()F",
        "getSyncRefresh",
        "()Z",
        "getMuteInactiveTabs",
        "getAutoClaimDrops",
        "getAutoReconnect",
        "getPreventSleep",
        "getBackgroundPlayback",
        "getWebrtcDisabled",
        "getFingerprintProtection",
        "getDefaultUserAgent",
        "()Ljava/lang/String;",
        "getDefaultQuality",
        "getProxyEnabledGlobally",
        "getLayout",
        "()Lcom/dpan/kickmultiviewer/data/LayoutKind;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "component13",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final autoClaimDrops:Z

.field private final autoReconnect:Z

.field private final backgroundPlayback:Z

.field private final defaultQuality:Ljava/lang/String;

.field private final defaultUserAgent:Ljava/lang/String;

.field private final fingerprintProtection:Z

.field private final globalVolume:F

.field private final layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

.field private final muteInactiveTabs:Z

.field private final preventSleep:Z

.field private final proxyEnabledGlobally:Z

.field private final syncRefresh:Z

.field private final webrtcDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 16

    const/16 v14, 0x1fff

    const/4 v15, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v15}, Lcom/dpan/kickmultiviewer/data/AppSettings;-><init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)V
    .locals 1
    .param p1, "globalVolume"    # F
    .param p2, "syncRefresh"    # Z
    .param p3, "muteInactiveTabs"    # Z
    .param p4, "autoClaimDrops"    # Z
    .param p5, "autoReconnect"    # Z
    .param p6, "preventSleep"    # Z
    .param p7, "backgroundPlayback"    # Z
    .param p8, "webrtcDisabled"    # Z
    .param p9, "fingerprintProtection"    # Z
    .param p10, "defaultUserAgent"    # Ljava/lang/String;
    .param p11, "defaultQuality"    # Ljava/lang/String;
    .param p12, "proxyEnabledGlobally"    # Z
    .param p13, "layout"    # Lcom/dpan/kickmultiviewer/data/LayoutKind;

    const-string v0, "defaultUserAgent"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultQuality"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layout"

    invoke-static {p13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    .line 34
    iput-boolean p2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    .line 35
    iput-boolean p3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    .line 36
    iput-boolean p4, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    .line 37
    iput-boolean p5, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    .line 38
    iput-boolean p6, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    .line 39
    iput-boolean p7, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    .line 40
    iput-boolean p8, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    .line 41
    iput-boolean p9, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    .line 42
    iput-object p10, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    .line 43
    iput-object p11, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    .line 44
    iput-boolean p12, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    .line 45
    iput-object p13, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    .line 32
    return-void
.end method

.method public synthetic constructor <init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 13

    .line 32
    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 33
    const p1, 0x3f19999a    # 0.6f

    .line 32
    :cond_0
    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 34
    move v1, v2

    goto :goto_0

    .line 32
    :cond_1
    move v1, p2

    :goto_0
    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_2

    .line 35
    move v3, v2

    goto :goto_1

    .line 32
    :cond_2
    move/from16 v3, p3

    :goto_1
    and-int/lit8 v4, v0, 0x8

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    .line 36
    move v4, v5

    goto :goto_2

    .line 32
    :cond_3
    move/from16 v4, p4

    :goto_2
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    .line 37
    move v6, v2

    goto :goto_3

    .line 32
    :cond_4
    move/from16 v6, p5

    :goto_3
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_5

    .line 38
    move v7, v2

    goto :goto_4

    .line 32
    :cond_5
    move/from16 v7, p6

    :goto_4
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_6

    .line 39
    move v8, v2

    goto :goto_5

    .line 32
    :cond_6
    move/from16 v8, p7

    :goto_5
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_7

    .line 40
    move v9, v5

    goto :goto_6

    .line 32
    :cond_7
    move/from16 v9, p8

    :goto_6
    and-int/lit16 v10, v0, 0x100

    if-eqz v10, :cond_8

    .line 41
    goto :goto_7

    .line 32
    :cond_8
    move/from16 v5, p9

    :goto_7
    and-int/lit16 v10, v0, 0x200

    if-eqz v10, :cond_9

    .line 42
    const-string v10, "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Mobile Safari/537.36"

    goto :goto_8

    .line 32
    :cond_9
    move-object/from16 v10, p10

    :goto_8
    and-int/lit16 v11, v0, 0x400

    if-eqz v11, :cond_a

    .line 43
    const-string v11, "auto"

    goto :goto_9

    .line 32
    :cond_a
    move-object/from16 v11, p11

    :goto_9
    and-int/lit16 v12, v0, 0x800

    if-eqz v12, :cond_b

    .line 44
    goto :goto_a

    .line 32
    :cond_b
    move/from16 v2, p12

    :goto_a
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_c

    .line 45
    sget-object v0, Lcom/dpan/kickmultiviewer/data/LayoutKind;->GRID_2X2:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    goto :goto_b

    .line 32
    :cond_c
    move-object/from16 v0, p13

    :goto_b
    move-object p2, p0

    move/from16 p3, p1

    move-object/from16 p15, v0

    move/from16 p4, v1

    move/from16 p14, v2

    move/from16 p5, v3

    move/from16 p6, v4

    move/from16 p11, v5

    move/from16 p7, v6

    move/from16 p8, v7

    move/from16 p9, v8

    move/from16 p10, v9

    move-object/from16 p12, v10

    move-object/from16 p13, v11

    invoke-direct/range {p2 .. p15}, Lcom/dpan/kickmultiviewer/data/AppSettings;-><init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)V

    .line 46
    return-void
.end method

.method public static synthetic copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 12

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    iget p1, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    goto :goto_0

    :cond_1
    move v1, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    goto :goto_1

    :cond_2
    move v2, p3

    :goto_1
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_3

    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    goto :goto_2

    :cond_3
    move/from16 v3, p4

    :goto_2
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_4

    iget-boolean v4, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    goto :goto_3

    :cond_4
    move/from16 v4, p5

    :goto_3
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_5

    iget-boolean v5, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    goto :goto_4

    :cond_5
    move/from16 v5, p6

    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_6

    iget-boolean v6, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    goto :goto_5

    :cond_6
    move/from16 v6, p7

    :goto_5
    and-int/lit16 v7, v0, 0x80

    if-eqz v7, :cond_7

    iget-boolean v7, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    goto :goto_6

    :cond_7
    move/from16 v7, p8

    :goto_6
    and-int/lit16 v8, v0, 0x100

    if-eqz v8, :cond_8

    iget-boolean v8, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    goto :goto_7

    :cond_8
    move/from16 v8, p9

    :goto_7
    and-int/lit16 v9, v0, 0x200

    if-eqz v9, :cond_9

    iget-object v9, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    goto :goto_8

    :cond_9
    move-object/from16 v9, p10

    :goto_8
    and-int/lit16 v10, v0, 0x400

    if-eqz v10, :cond_a

    iget-object v10, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    goto :goto_9

    :cond_a
    move-object/from16 v10, p11

    :goto_9
    and-int/lit16 v11, v0, 0x800

    if-eqz v11, :cond_b

    iget-boolean v11, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    goto :goto_a

    :cond_b
    move/from16 v11, p12

    :goto_a
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    move-object/from16 p15, v0

    goto :goto_b

    :cond_c
    move-object/from16 p15, p13

    :goto_b
    move-object p2, p0

    move p3, p1

    move/from16 p4, v1

    move/from16 p5, v2

    move/from16 p6, v3

    move/from16 p7, v4

    move/from16 p8, v5

    move/from16 p9, v6

    move/from16 p10, v7

    move/from16 p11, v8

    move-object/from16 p12, v9

    move-object/from16 p13, v10

    move/from16 p14, v11

    invoke-virtual/range {p2 .. p15}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 1

    iget v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    return v0
.end method

.method public final component10()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public final component11()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    return-object v0
.end method

.method public final component12()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    return v0
.end method

.method public final component13()Lcom/dpan/kickmultiviewer/data/LayoutKind;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    return-object v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    return v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    return v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    return v0
.end method

.method public final component5()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    return v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    return v0
.end method

.method public final component7()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    return v0
.end method

.method public final component8()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    return v0
.end method

.method public final component9()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    return v0
.end method

.method public final copy(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 15

    const-string v0, "defaultUserAgent"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultQuality"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layout"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/dpan/kickmultiviewer/data/AppSettings;

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v13, p12

    invoke-direct/range {v1 .. v14}, Lcom/dpan/kickmultiviewer/data/AppSettings;-><init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/dpan/kickmultiviewer/data/AppSettings;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/dpan/kickmultiviewer/data/AppSettings;

    iget v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    iget v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    return v2

    :cond_c
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    if-eq v3, v4, :cond_d

    return v2

    :cond_d
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    iget-object v1, v1, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    if-eq v3, v1, :cond_e

    return v2

    :cond_e
    return v0
.end method

.method public final getAutoClaimDrops()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    return v0
.end method

.method public final getAutoReconnect()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    return v0
.end method

.method public final getBackgroundPlayback()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    return v0
.end method

.method public final getDefaultQuality()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    return-object v0
.end method

.method public final getDefaultUserAgent()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public final getFingerprintProtection()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    return v0
.end method

.method public final getGlobalVolume()F
    .locals 1

    .line 33
    iget v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    return v0
.end method

.method public final getLayout()Lcom/dpan/kickmultiviewer/data/LayoutKind;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    return-object v0
.end method

.method public final getMuteInactiveTabs()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    return v0
.end method

.method public final getPreventSleep()Z
    .locals 1

    .line 38
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    return v0
.end method

.method public final getProxyEnabledGlobally()Z
    .locals 1

    .line 44
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    return v0
.end method

.method public final getSyncRefresh()Z
    .locals 1

    .line 34
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    return v0
.end method

.method public final getWebrtcDisabled()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/LayoutKind;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 15

    iget v0, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->globalVolume:F

    iget-boolean v1, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->syncRefresh:Z

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->muteInactiveTabs:Z

    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoClaimDrops:Z

    iget-boolean v4, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->autoReconnect:Z

    iget-boolean v5, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->preventSleep:Z

    iget-boolean v6, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->backgroundPlayback:Z

    iget-boolean v7, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->webrtcDisabled:Z

    iget-boolean v8, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->fingerprintProtection:Z

    iget-object v9, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultUserAgent:Ljava/lang/String;

    iget-object v10, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->defaultQuality:Ljava/lang/String;

    iget-boolean v11, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->proxyEnabledGlobally:Z

    iget-object v12, p0, Lcom/dpan/kickmultiviewer/data/AppSettings;->layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "AppSettings(globalVolume="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", syncRefresh="

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", muteInactiveTabs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", autoClaimDrops="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", autoReconnect="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", preventSleep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", backgroundPlayback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", webrtcDisabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fingerprintProtection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defaultUserAgent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defaultQuality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proxyEnabledGlobally="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", layout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
