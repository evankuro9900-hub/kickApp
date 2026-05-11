.class public final synthetic Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt;"
    method = "BottomNav$lambda$4$lambda$3$lambda$2$lambda$1$lambda$0"
    proto = "(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/ui/components/Screen;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Lcom/dpan/kickmultiviewer/ui/components/Screen;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/ui/components/Screen;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt$$ExternalSyntheticLambda1;->f$1:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt$$ExternalSyntheticLambda1;->f$1:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    invoke-static {v0, v1}, Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt;->BottomNav$lambda$4$lambda$3$lambda$2$lambda$1$lambda$0(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/ui/components/Screen;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
