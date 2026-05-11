.class public final synthetic Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;"
    method = "ViewerScreen$lambda$45$lambda$44"
    proto = "(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/Account;Landroidx/compose/runtime/MutableState;Ljava/lang/String;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

.field public final synthetic f$1:Lcom/dpan/kickmultiviewer/data/Account;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/Account;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;->f$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    iput-object p2, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;->f$1:Lcom/dpan/kickmultiviewer/data/Account;

    iput-object p3, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;->f$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;->f$1:Lcom/dpan/kickmultiviewer/data/Account;

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/runtime/MutableState;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen$lambda$45$lambda$44(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/Account;Landroidx/compose/runtime/MutableState;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
