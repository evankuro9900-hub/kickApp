.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/GeckoSession$3;"
    method = "lambda$handleMessage$0"
    proto = "(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$3;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

.field public final synthetic f$2:Lorg/mozilla/geckoview/WebResponse;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$3;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/WebResponse;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$3;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/WebResponse;

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$3;->$r8$lambda$uD0qg4lk6VP5IhOLmmUW0X3CZ6k(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method
