.class public final synthetic Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/GeckoRuntime;"
    method = "lambda$lockScreenOrientation$6"
    proto = "(Lorg/mozilla/geckoview/GeckoResult;I)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoRuntime;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput p3, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;->f$2:I

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->$r8$lambda$5SyltMLLqNZAI90v96jT1b-egMI(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V

    return-void
.end method
