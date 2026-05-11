.class public final Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;
.super Ljava/lang/Object;
.source "GeckoEngineProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGeckoEngineProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GeckoEngineProvider.kt\ncom/dpan/kickmultiviewer/core/GeckoEngineProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,78:1\n1#2:79\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0008\u001a\u00020\u0007J$\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000c2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u000c2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0006\u0010\u0011\u001a\u00020\u0012R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;",
        "",
        "appContext",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "runtimeInstance",
        "Lorg/mozilla/geckoview/GeckoRuntime;",
        "runtime",
        "newSession",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "accountId",
        "",
        "userAgent",
        "fingerprintProtection",
        "",
        "contextIdFor",
        "shutdown",
        "",
        "Companion",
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

.field public static final Companion:Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider$Companion;

.field public static final DEFAULT_UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Mobile Safari/537.36"

.field private static final TAG:Ljava/lang/String; = "GeckoEngineProvider"


# instance fields
.field private final appContext:Landroid/content/Context;

.field private volatile runtimeInstance:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->Companion:Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "appContext"    # Landroid/content/Context;

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->appContext:Landroid/content/Context;

    return-void
.end method

.method public static synthetic newSession$default(Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 47
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 49
    const/4 p2, 0x0

    .line 47
    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    .line 50
    const/4 p3, 0x0

    .line 47
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->newSession(Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final contextIdFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "accountId"    # Ljava/lang/String;

    const-string v0, "accountId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "kmav-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final newSession(Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoSession;
    .locals 5
    .param p1, "accountId"    # Ljava/lang/String;
    .param p2, "userAgent"    # Ljava/lang/String;
    .param p3, "fingerprintProtection"    # Z

    const-string v0, "accountId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->runtime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 53
    .local v0, "rt":Lorg/mozilla/geckoview/GeckoRuntime;
    new-instance v1, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;-><init>()V

    .line 54
    invoke-virtual {p0, p1}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->contextIdFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->contextId(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v1

    .line 55
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->userAgentMode(I)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v1

    .line 56
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->usePrivateMode(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v1

    .line 57
    invoke-virtual {v1, p3}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->useTrackingProtection(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v1

    .line 58
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->allowJavascript(Z)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    move-result-object v1

    const-string v4, "allowJavascript(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    nop

    .line 59
    .local v1, "builder":Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    move-object v4, p2

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_0

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    move v2, v3

    :cond_1
    if-nez v2, :cond_2

    invoke-virtual {v1, p2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->userAgentOverride(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;

    .line 60
    :cond_2
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;->build()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    .line 61
    .local v2, "session":Lorg/mozilla/geckoview/GeckoSession;
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 62
    return-object v2
.end method

.method public final declared-synchronized runtime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 4

    monitor-enter p0

    .line 23
    :try_start_0
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->runtimeInstance:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    .line 79
    .local v0, "it\\1":Lorg/mozilla/geckoview/GeckoRuntime;
    const/4 v1, 0x0

    .line 23
    .local v1, "$i$a$-let-GeckoEngineProvider$runtime$1\\1\\23\\0":I
    monitor-exit p0

    return-object v0

    .line 25
    .end local v0    # "it\\1":Lorg/mozilla/geckoview/GeckoRuntime;
    .end local v1    # "$i$a$-let-GeckoEngineProvider$runtime$1\\1\\23\\0":I
    :cond_0
    :try_start_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 26
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 27
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->webManifest(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 28
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->aboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 29
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 30
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->preferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 25
    nop

    .line 33
    .local v0, "settings":Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    nop

    .line 34
    :try_start_2
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 33
    nop

    .line 36
    :try_start_3
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 33
    nop

    .line 39
    .local v1, "rt":Lorg/mozilla/geckoview/GeckoRuntime;
    iput-object v1, p0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->runtimeInstance:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 40
    monitor-exit p0

    return-object v1

    .line 35
    .end local v1    # "rt":Lorg/mozilla/geckoview/GeckoRuntime;
    .end local p0    # "this":Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;
    :catchall_0
    move-exception v1

    .line 36
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_4
    const-string v2, "GeckoEngineProvider"

    const-string v3, "Failed to create GeckoRuntime"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 37
    throw v1

    .line 22
    .end local v0    # "settings":Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .end local v1    # "t":Ljava/lang/Throwable;
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public final shutdown()V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->runtimeInstance:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->shutdown()V

    .line 69
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->runtimeInstance:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 70
    return-void
.end method
