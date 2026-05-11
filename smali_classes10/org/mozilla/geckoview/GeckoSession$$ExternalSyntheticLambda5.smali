.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/GeckoSession;"
    method = "lambda$didPrintPageContent$8"
    proto = "(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    check-cast p1, Ljava/io/InputStream;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$didPrintPageContent$8(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
