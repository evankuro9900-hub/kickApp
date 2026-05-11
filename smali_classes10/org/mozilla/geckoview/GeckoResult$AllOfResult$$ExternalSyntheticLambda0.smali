.class public final synthetic Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/GeckoResult$AllOfResult;"
    method = "lambda$new$0"
    proto = "(ILjava/lang/Object;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

    iput p2, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;->$r8$lambda$uVuDqSHQpNSZwzG_jw_Z8nG-ECc(Lorg/mozilla/geckoview/GeckoResult$AllOfResult;ILjava/lang/Object;)V

    return-void
.end method
