.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/gecko/process/GeckoProcessManager;"
    method = "lambda$start$6"
    proto = "(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:Lorg/mozilla/gecko/process/GeckoProcessType;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    iput-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;->f$2:Lorg/mozilla/gecko/process/GeckoProcessType;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;->f$2:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$start$6(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method
