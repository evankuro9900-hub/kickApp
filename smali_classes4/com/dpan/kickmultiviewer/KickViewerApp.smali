.class public final Lcom/dpan/kickmultiviewer/KickViewerApp;
.super Landroid/app/Application;
.source "KickViewerApp.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00112\u00020\u0001:\u0001\u0011B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u000f\u001a\u00020\u0010H\u0016R\u001e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\u0005@BX\u0086.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u001b\u0010\t\u001a\u00020\n8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\r\u0010\u000e\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/KickViewerApp;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "value",
        "Lcom/dpan/kickmultiviewer/data/AppContainer;",
        "container",
        "getContainer",
        "()Lcom/dpan/kickmultiviewer/data/AppContainer;",
        "engine",
        "Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;",
        "getEngine",
        "()Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;",
        "engine$delegate",
        "Lkotlin/Lazy;",
        "onCreate",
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

.field public static final Companion:Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;

.field private static volatile instance:Lcom/dpan/kickmultiviewer/KickViewerApp;


# instance fields
.field private container:Lcom/dpan/kickmultiviewer/data/AppContainer;

.field private final engine$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/KickViewerApp;->Companion:Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/KickViewerApp;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 11
    new-instance v0, Lcom/dpan/kickmultiviewer/KickViewerApp$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/dpan/kickmultiviewer/KickViewerApp$$ExternalSyntheticLambda0;-><init>(Lcom/dpan/kickmultiviewer/KickViewerApp;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/KickViewerApp;->engine$delegate:Lkotlin/Lazy;

    .line 7
    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/dpan/kickmultiviewer/KickViewerApp;
    .locals 1

    .line 7
    sget-object v0, Lcom/dpan/kickmultiviewer/KickViewerApp;->instance:Lcom/dpan/kickmultiviewer/KickViewerApp;

    return-object v0
.end method

.method static final engine_delegate$lambda$0(Lcom/dpan/kickmultiviewer/KickViewerApp;)Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;
    .locals 2
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/KickViewerApp;

    .line 11
    new-instance v0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public final getContainer()Lcom/dpan/kickmultiviewer/data/AppContainer;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/KickViewerApp;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "container"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    .line 9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getEngine()Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/KickViewerApp;->engine$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .line 14
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 15
    sput-object p0, Lcom/dpan/kickmultiviewer/KickViewerApp;->instance:Lcom/dpan/kickmultiviewer/KickViewerApp;

    .line 16
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AppContainer;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dpan/kickmultiviewer/data/AppContainer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/KickViewerApp;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    .line 17
    return-void
.end method
