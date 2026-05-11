.class public final synthetic Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Landroidx/compose/foundation/layout/PaddingKt;"
    method = "absolutePadding_qDBjuR0$lambda$4"
    proto = "(FFFFLandroidx/compose/ui/platform/InspectorInfo;)Lkotlin/Unit;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:F

.field public final synthetic f$2:F

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(FFFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$0:F

    iput p2, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$1:F

    iput p3, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$2:F

    iput p4, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$3:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 0
    iget v0, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$0:F

    iget v1, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$1:F

    iget v2, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$2:F

    iget v3, p0, Landroidx/compose/foundation/layout/PaddingKt$$ExternalSyntheticLambda2;->f$3:F

    check-cast p1, Landroidx/compose/ui/platform/InspectorInfo;

    invoke-static {v0, v1, v2, v3, p1}, Landroidx/compose/foundation/layout/PaddingKt;->absolutePadding_qDBjuR0$lambda$4(FFFFLandroidx/compose/ui/platform/InspectorInfo;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
