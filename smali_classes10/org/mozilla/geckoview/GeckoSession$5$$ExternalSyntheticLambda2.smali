.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/GeckoSession$5;"
    method = "lambda$handleMessage$0"
    proto = "(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$5;

.field public final synthetic f$1:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$5;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$5;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/gecko/util/GeckoBundle;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->$r8$lambda$uwMtO_pFJZAXU2FpXW_qUQTsIcQ(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V

    return-void
.end method
