.class public final synthetic Lorg/mozilla/geckoview/WebExtension$Action$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/WebExtension$Action;"
    method = "lambda$click$0"
    proto = "(Ljava/lang/String;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/WebExtension$Action;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtension$Action;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/WebExtension$Action;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/WebExtension$Action;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->$r8$lambda$Yxsz_0EmzEZyb_TYeUv_wW0zYKw(Lorg/mozilla/geckoview/WebExtension$Action;Ljava/lang/String;)V

    return-void
.end method
