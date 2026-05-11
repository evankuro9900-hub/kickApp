.class public final synthetic Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;"
    method = "ViewerScreen$lambda$41$lambda$29$lambda$28$lambda$27"
    proto = "(FLcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:F


# direct methods
.method public synthetic constructor <init>(F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda1;->f$0:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget v0, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda1;->f$0:F

    check-cast p1, Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-static {v0, p1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen$lambda$41$lambda$29$lambda$28$lambda$27(FLcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object p1

    return-object p1
.end method
