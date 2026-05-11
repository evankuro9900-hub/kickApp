.class public final synthetic Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/gecko/process/GeckoProcessManager;"
    method = "lambda$preload$1"
    proto = "([Lorg/mozilla/gecko/process/GeckoProcessType;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

.field public final synthetic f$1:[Lorg/mozilla/gecko/process/GeckoProcessType;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iput-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;->f$1:[Lorg/mozilla/gecko/process/GeckoProcessType;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;->f$0:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;->f$1:[Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->$r8$lambda$jpjWbookUHZ-ddEd12NmdDWkLiM(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method
