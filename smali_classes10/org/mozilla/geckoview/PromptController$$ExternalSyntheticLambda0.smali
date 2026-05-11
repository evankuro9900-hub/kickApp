.class public final synthetic Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/PromptController;"
    method = "lambda$handleEvent$0"
    proto = "(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/util/EventCallback;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/gecko/util/EventCallback;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/gecko/util/EventCallback;

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/PromptController;->lambda$handleEvent$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    return-void
.end method
