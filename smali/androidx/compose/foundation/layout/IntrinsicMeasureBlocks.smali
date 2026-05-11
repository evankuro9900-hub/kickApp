.class public final Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;
.super Ljava/lang/Object;
.source "RowColumnImpl.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRowColumnImpl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RowColumnImpl.kt\nandroidx/compose/foundation/layout/IntrinsicMeasureBlocks\n+ 2 RowColumnImpl.kt\nandroidx/compose/foundation/layout/RowColumnImplKt\n+ 3 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,699:1\n421#2,5:700\n426#2,7:708\n434#2:716\n435#2,3:718\n447#2,5:721\n452#2,15:729\n470#2,6:745\n469#2,27:752\n447#2,5:779\n452#2,15:787\n470#2,6:803\n469#2,27:810\n421#2,5:837\n426#2,7:845\n434#2:853\n435#2,3:855\n421#2,5:858\n426#2,7:866\n434#2:874\n435#2,3:876\n447#2,5:879\n452#2,15:887\n470#2,6:903\n469#2,27:910\n447#2,5:937\n452#2,15:945\n470#2,6:961\n469#2,27:968\n421#2,5:995\n426#2,7:1003\n434#2:1011\n435#2,3:1013\n35#3,3:705\n39#3:717\n35#3,3:726\n39#3:744\n35#3,3:784\n39#3:802\n35#3,3:842\n39#3:854\n35#3,3:863\n39#3:875\n35#3,3:884\n39#3:902\n35#3,3:942\n39#3:960\n35#3,3:1000\n39#3:1012\n26#4:715\n26#4:751\n26#4:809\n26#4:852\n26#4:873\n26#4:909\n26#4:967\n26#4:1010\n*S KotlinDebug\n*F\n+ 1 RowColumnImpl.kt\nandroidx/compose/foundation/layout/IntrinsicMeasureBlocks\n*L\n311#1:700,5\n311#1:708,7\n311#1:716\n311#1:718,3\n324#1:721,5\n324#1:729,15\n324#1:745,6\n324#1:752,27\n338#1:779,5\n338#1:787,15\n338#1:803,6\n338#1:810,27\n352#1:837,5\n352#1:845,7\n352#1:853\n352#1:855,3\n365#1:858,5\n365#1:866,7\n365#1:874\n365#1:876,3\n378#1:879,5\n378#1:887,15\n378#1:903,6\n378#1:910,27\n392#1:937,5\n392#1:945,15\n392#1:961,6\n392#1:968,27\n406#1:995,5\n406#1:1003,7\n406#1:1011\n406#1:1013,3\n311#1:705,3\n311#1:717\n324#1:726,3\n324#1:744\n338#1:784,3\n338#1:802\n352#1:842,3\n352#1:854\n365#1:863,3\n365#1:875\n378#1:884,3\n378#1:902\n392#1:942,3\n392#1:960\n406#1:1000,3\n406#1:1012\n311#1:715\n324#1:751\n338#1:809\n352#1:852\n365#1:873\n378#1:909\n392#1:967\n406#1:1010\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J$\u0010\u0004\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u000b\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u000c\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u000e\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u000f\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u0010\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u0011\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005J$\u0010\u0012\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005\u00a8\u0006\u0013"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;",
        "",
        "<init>",
        "()V",
        "HorizontalMinWidth",
        "",
        "measurables",
        "",
        "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
        "availableHeight",
        "mainAxisSpacing",
        "VerticalMinWidth",
        "HorizontalMinHeight",
        "availableWidth",
        "VerticalMinHeight",
        "HorizontalMaxWidth",
        "VerticalMaxWidth",
        "HorizontalMaxHeight",
        "VerticalMaxHeight",
        "foundation-layout"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;

    invoke-direct {v0}, Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;-><init>()V

    sput-object v0, Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;->INSTANCE:Landroidx/compose/foundation/layout/IntrinsicMeasureBlocks;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 305
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final HorizontalMaxHeight(Ljava/util/List;II)I
    .locals 19
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableWidth"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 392
    move/from16 v0, p2

    const/4 v1, 0x0

    .line 937
    .local v1, "$i$f$intrinsicCrossAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    goto/16 :goto_8

    .line 938
    :cond_0
    const/4 v2, 0x0

    .local v2, "fixedSpace$iv":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    mul-int v4, v4, p3

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 939
    const/4 v4, 0x0

    .line 940
    .local v4, "crossAxisMax$iv":I
    const/4 v6, 0x0

    .line 941
    .local v6, "totalWeight$iv":F
    move-object/from16 v7, p1

    .local v7, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v8, 0x0

    .line 942
    .local v8, "$i$f$fastForEach":I
    const/4 v9, 0x0

    .local v9, "index$iv$iv":I
    move-object v10, v7

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10

    :goto_0
    const/4 v11, 0x0

    const v12, 0x7fffffff

    if-ge v9, v10, :cond_5

    .line 943
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 944
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v14, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v15, 0x0

    .line 945
    .local v15, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    invoke-static {v14}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v16

    .line 946
    .local v16, "weight$iv":F
    cmpg-float v17, v16, v11

    if-nez v17, :cond_1

    move/from16 v17, v5

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    :goto_1
    if-eqz v17, :cond_3

    .line 950
    if-ne v0, v12, :cond_2

    goto :goto_2

    .line 951
    :cond_2
    sub-int v12, v0, v2

    .line 950
    :goto_2
    nop

    .line 949
    nop

    .line 952
    .local v12, "remaining$iv":I
    const v11, 0x7fffffff

    .local v11, "h":I
    move-object/from16 v17, v14

    .local v17, "$this$HorizontalMaxHeight_u24lambda_u249":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$HorizontalMaxHeight_u24lambda_u249":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$HorizontalMaxHeight_u24lambda_u249":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 394
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMaxHeight$1":I
    move-object/from16 v5, v18

    .end local v18    # "$this$HorizontalMaxHeight_u24lambda_u249":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v5, "$this$HorizontalMaxHeight_u24lambda_u249":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v5, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicWidth(I)I

    move-result v5

    .line 952
    .end local v5    # "$this$HorizontalMaxHeight_u24lambda_u249":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "h":I
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMaxHeight$1":I
    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 953
    .local v5, "mainAxisSpace$iv":I
    add-int/2addr v2, v5

    .line 955
    move v11, v5

    .local v11, "w":I
    move-object/from16 v17, v14

    .local v17, "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v18, 0x0

    .line 395
    .local v18, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMaxHeight$2":I
    move-object/from16 v3, v17

    .end local v17    # "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v3, "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v3, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicHeight(I)I

    move-result v3

    .line 955
    .end local v3    # "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "w":I
    .end local v18    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMaxHeight$2":I
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v4, v3

    .end local v4    # "crossAxisMax$iv":I
    .end local v5    # "mainAxisSpace$iv":I
    .end local v12    # "remaining$iv":I
    .local v3, "crossAxisMax$iv":I
    goto :goto_3

    .line 956
    .end local v3    # "crossAxisMax$iv":I
    .restart local v4    # "crossAxisMax$iv":I
    :cond_3
    cmpl-float v3, v16, v11

    if-lez v3, :cond_4

    .line 957
    add-float v6, v6, v16

    .line 959
    :cond_4
    :goto_3
    nop

    .line 944
    .end local v14    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    .end local v16    # "weight$iv":F
    nop

    .line 942
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x1

    goto :goto_0

    .line 960
    .end local v9    # "index$iv$iv":I
    :cond_5
    nop

    .line 961
    .end local v7    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v8    # "$i$f$fastForEach":I
    cmpg-float v3, v6, v11

    if-nez v3, :cond_6

    const/4 v5, 0x1

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_7

    .line 962
    const/4 v3, 0x0

    goto :goto_5

    .line 963
    :cond_7
    if-ne v0, v12, :cond_8

    .line 964
    move v3, v12

    goto :goto_5

    .line 966
    :cond_8
    sub-int v3, v0, v2

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    .local v3, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 967
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    move v3, v7

    .line 961
    .end local v3    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    :goto_5
    nop

    .line 968
    nop

    .line 977
    .local v3, "weightUnitSpace$iv":I
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 942
    .local v7, "$i$f$fastForEach":I
    const/4 v8, 0x0

    .local v8, "index$iv$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_6
    if-ge v8, v9, :cond_b

    .line 943
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 944
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v10

    check-cast v13, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v13, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v14, 0x0

    .line 978
    .local v14, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v15

    invoke-static {v15}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v15

    .line 980
    .local v15, "weight$iv":F
    cmpl-float v16, v15, v11

    if-lez v16, :cond_a

    .line 981
    nop

    .line 983
    nop

    .line 984
    nop

    .line 985
    if-eq v3, v12, :cond_9

    .line 986
    int-to-float v11, v3

    mul-float/2addr v11, v15

    .local v11, "$this$fastRoundToInt$iv$iv":F
    const/16 v17, 0x0

    .line 967
    .local v17, "$i$f$fastRoundToInt":I
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .end local v11    # "$this$fastRoundToInt$iv$iv":F
    .end local v17    # "$i$f$fastRoundToInt":I
    goto :goto_7

    .line 988
    :cond_9
    move v11, v12

    .line 984
    :goto_7
    move-object/from16 v17, v13

    .local v11, "w":I
    .local v17, "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 395
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMaxHeight$2":I
    move-object/from16 v12, v18

    .end local v18    # "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v12, "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v12, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicHeight(I)I

    move-result v11

    .line 984
    .end local v11    # "w":I
    .end local v12    # "$this$HorizontalMaxHeight_u24lambda_u2410":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMaxHeight$2":I
    nop

    .line 982
    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 981
    move v4, v11

    .line 993
    :cond_a
    nop

    .line 944
    .end local v13    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v14    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    .end local v15    # "weight$iv":F
    nop

    .line 942
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    const/4 v11, 0x0

    const v12, 0x7fffffff

    goto :goto_6

    .line 960
    .end local v8    # "index$iv$iv":I
    :cond_b
    nop

    .line 994
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastForEach":I
    move v3, v4

    .line 392
    .end local v1    # "$i$f$intrinsicCrossAxisSize":I
    .end local v2    # "fixedSpace$iv":I
    .end local v3    # "weightUnitSpace$iv":I
    .end local v4    # "crossAxisMax$iv":I
    .end local v6    # "totalWeight$iv":F
    :goto_8
    return v3
.end method

.method public final HorizontalMaxWidth(Ljava/util/List;II)I
    .locals 17
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableHeight"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 365
    const/4 v0, 0x0

    .line 858
    .local v0, "$i$f$intrinsicMainAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_3

    .line 859
    :cond_0
    const/4 v1, 0x0

    .line 860
    .local v1, "weightUnitSpace$iv":I
    const/4 v3, 0x0

    .line 861
    .local v3, "fixedSpace$iv":I
    const/4 v4, 0x0

    .line 862
    .local v4, "totalWeight$iv":F
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 863
    .local v6, "$i$f$fastForEach":I
    const/4 v7, 0x0

    .local v7, "index$iv$iv":I
    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_0
    const/4 v9, 0x1

    if-ge v7, v8, :cond_4

    .line 864
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 865
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v11, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v12, 0x0

    .line 866
    .local v12, "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    invoke-static {v11}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v13

    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v13

    .line 867
    .local v13, "weight$iv":F
    move-object v14, v11

    .local v14, "$this$HorizontalMaxWidth_u24lambda_u246":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move/from16 v15, p2

    .local v15, "h":I
    const/16 v16, 0x0

    .line 367
    .local v16, "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$HorizontalMaxWidth$1":I
    invoke-interface {v14, v15}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicWidth(I)I

    move-result v14

    .line 867
    .end local v14    # "$this$HorizontalMaxWidth_u24lambda_u246":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "h":I
    .end local v16    # "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$HorizontalMaxWidth$1":I
    nop

    .line 868
    .local v14, "size$iv":I
    const/4 v15, 0x0

    cmpg-float v16, v13, v15

    if-nez v16, :cond_1

    goto :goto_1

    :cond_1
    move v9, v2

    :goto_1
    if-eqz v9, :cond_2

    .line 869
    add-int/2addr v3, v14

    goto :goto_2

    .line 870
    :cond_2
    cmpl-float v9, v13, v15

    if-lez v9, :cond_3

    .line 871
    add-float/2addr v4, v13

    .line 872
    int-to-float v9, v14

    div-float/2addr v9, v13

    .local v9, "$this$fastRoundToInt$iv$iv":F
    const/4 v15, 0x0

    .line 873
    .local v15, "$i$f$fastRoundToInt":I
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 872
    .end local v9    # "$this$fastRoundToInt$iv$iv":F
    .end local v15    # "$i$f$fastRoundToInt":I
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 874
    :cond_3
    :goto_2
    nop

    .line 865
    .end local v11    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v12    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    .end local v13    # "weight$iv":F
    .end local v14    # "size$iv":I
    nop

    .line 863
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 875
    .end local v7    # "index$iv$iv":I
    :cond_4
    nop

    .line 876
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    int-to-float v2, v1

    mul-float/2addr v2, v4

    .local v2, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 873
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 877
    .end local v2    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    nop

    .line 876
    add-int/2addr v2, v3

    .line 878
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v9

    mul-int v5, v5, p3

    .line 876
    add-int/2addr v2, v5

    .line 365
    .end local v0    # "$i$f$intrinsicMainAxisSize":I
    .end local v1    # "weightUnitSpace$iv":I
    .end local v3    # "fixedSpace$iv":I
    .end local v4    # "totalWeight$iv":F
    :goto_3
    return v2
.end method

.method public final HorizontalMinHeight(Ljava/util/List;II)I
    .locals 19
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableWidth"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 338
    move/from16 v0, p2

    const/4 v1, 0x0

    .line 779
    .local v1, "$i$f$intrinsicCrossAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    goto/16 :goto_8

    .line 780
    :cond_0
    const/4 v2, 0x0

    .local v2, "fixedSpace$iv":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    mul-int v4, v4, p3

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 781
    const/4 v4, 0x0

    .line 782
    .local v4, "crossAxisMax$iv":I
    const/4 v6, 0x0

    .line 783
    .local v6, "totalWeight$iv":F
    move-object/from16 v7, p1

    .local v7, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v8, 0x0

    .line 784
    .local v8, "$i$f$fastForEach":I
    const/4 v9, 0x0

    .local v9, "index$iv$iv":I
    move-object v10, v7

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10

    :goto_0
    const/4 v11, 0x0

    const v12, 0x7fffffff

    if-ge v9, v10, :cond_5

    .line 785
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 786
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v14, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v15, 0x0

    .line 787
    .local v15, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    invoke-static {v14}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v16

    .line 788
    .local v16, "weight$iv":F
    cmpg-float v17, v16, v11

    if-nez v17, :cond_1

    move/from16 v17, v5

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    :goto_1
    if-eqz v17, :cond_3

    .line 792
    if-ne v0, v12, :cond_2

    goto :goto_2

    .line 793
    :cond_2
    sub-int v12, v0, v2

    .line 792
    :goto_2
    nop

    .line 791
    nop

    .line 794
    .local v12, "remaining$iv":I
    const v11, 0x7fffffff

    .local v11, "h":I
    move-object/from16 v17, v14

    .local v17, "$this$HorizontalMinHeight_u24lambda_u243":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$HorizontalMinHeight_u24lambda_u243":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$HorizontalMinHeight_u24lambda_u243":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 340
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMinHeight$1":I
    move-object/from16 v5, v18

    .end local v18    # "$this$HorizontalMinHeight_u24lambda_u243":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v5, "$this$HorizontalMinHeight_u24lambda_u243":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v5, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicWidth(I)I

    move-result v5

    .line 794
    .end local v5    # "$this$HorizontalMinHeight_u24lambda_u243":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "h":I
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMinHeight$1":I
    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 795
    .local v5, "mainAxisSpace$iv":I
    add-int/2addr v2, v5

    .line 797
    move v11, v5

    .local v11, "w":I
    move-object/from16 v17, v14

    .local v17, "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v18, 0x0

    .line 341
    .local v18, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMinHeight$2":I
    move-object/from16 v3, v17

    .end local v17    # "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v3, "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v3, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicHeight(I)I

    move-result v3

    .line 797
    .end local v3    # "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "w":I
    .end local v18    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMinHeight$2":I
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v4, v3

    .end local v4    # "crossAxisMax$iv":I
    .end local v5    # "mainAxisSpace$iv":I
    .end local v12    # "remaining$iv":I
    .local v3, "crossAxisMax$iv":I
    goto :goto_3

    .line 798
    .end local v3    # "crossAxisMax$iv":I
    .restart local v4    # "crossAxisMax$iv":I
    :cond_3
    cmpl-float v3, v16, v11

    if-lez v3, :cond_4

    .line 799
    add-float v6, v6, v16

    .line 801
    :cond_4
    :goto_3
    nop

    .line 786
    .end local v14    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    .end local v16    # "weight$iv":F
    nop

    .line 784
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x1

    goto :goto_0

    .line 802
    .end local v9    # "index$iv$iv":I
    :cond_5
    nop

    .line 803
    .end local v7    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v8    # "$i$f$fastForEach":I
    cmpg-float v3, v6, v11

    if-nez v3, :cond_6

    const/4 v5, 0x1

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_7

    .line 804
    const/4 v3, 0x0

    goto :goto_5

    .line 805
    :cond_7
    if-ne v0, v12, :cond_8

    .line 806
    move v3, v12

    goto :goto_5

    .line 808
    :cond_8
    sub-int v3, v0, v2

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    .local v3, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 809
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    move v3, v7

    .line 803
    .end local v3    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    :goto_5
    nop

    .line 810
    nop

    .line 819
    .local v3, "weightUnitSpace$iv":I
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 784
    .local v7, "$i$f$fastForEach":I
    const/4 v8, 0x0

    .local v8, "index$iv$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_6
    if-ge v8, v9, :cond_b

    .line 785
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 786
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v10

    check-cast v13, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v13, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v14, 0x0

    .line 820
    .local v14, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v15

    invoke-static {v15}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v15

    .line 822
    .local v15, "weight$iv":F
    cmpl-float v16, v15, v11

    if-lez v16, :cond_a

    .line 823
    nop

    .line 825
    nop

    .line 826
    nop

    .line 827
    if-eq v3, v12, :cond_9

    .line 828
    int-to-float v11, v3

    mul-float/2addr v11, v15

    .local v11, "$this$fastRoundToInt$iv$iv":F
    const/16 v17, 0x0

    .line 809
    .local v17, "$i$f$fastRoundToInt":I
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .end local v11    # "$this$fastRoundToInt$iv$iv":F
    .end local v17    # "$i$f$fastRoundToInt":I
    goto :goto_7

    .line 830
    :cond_9
    move v11, v12

    .line 826
    :goto_7
    move-object/from16 v17, v13

    .local v11, "w":I
    .local v17, "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 341
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMinHeight$2":I
    move-object/from16 v12, v18

    .end local v18    # "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v12, "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v12, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicHeight(I)I

    move-result v11

    .line 826
    .end local v11    # "w":I
    .end local v12    # "$this$HorizontalMinHeight_u24lambda_u244":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$HorizontalMinHeight$2":I
    nop

    .line 824
    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 823
    move v4, v11

    .line 835
    :cond_a
    nop

    .line 786
    .end local v13    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v14    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    .end local v15    # "weight$iv":F
    nop

    .line 784
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    const/4 v11, 0x0

    const v12, 0x7fffffff

    goto :goto_6

    .line 802
    .end local v8    # "index$iv$iv":I
    :cond_b
    nop

    .line 836
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastForEach":I
    move v3, v4

    .line 338
    .end local v1    # "$i$f$intrinsicCrossAxisSize":I
    .end local v2    # "fixedSpace$iv":I
    .end local v3    # "weightUnitSpace$iv":I
    .end local v4    # "crossAxisMax$iv":I
    .end local v6    # "totalWeight$iv":F
    :goto_8
    return v3
.end method

.method public final HorizontalMinWidth(Ljava/util/List;II)I
    .locals 17
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableHeight"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 311
    const/4 v0, 0x0

    .line 700
    .local v0, "$i$f$intrinsicMainAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_3

    .line 701
    :cond_0
    const/4 v1, 0x0

    .line 702
    .local v1, "weightUnitSpace$iv":I
    const/4 v3, 0x0

    .line 703
    .local v3, "fixedSpace$iv":I
    const/4 v4, 0x0

    .line 704
    .local v4, "totalWeight$iv":F
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 705
    .local v6, "$i$f$fastForEach":I
    const/4 v7, 0x0

    .local v7, "index$iv$iv":I
    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_0
    const/4 v9, 0x1

    if-ge v7, v8, :cond_4

    .line 706
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 707
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v11, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v12, 0x0

    .line 708
    .local v12, "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    invoke-static {v11}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v13

    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v13

    .line 709
    .local v13, "weight$iv":F
    move-object v14, v11

    .local v14, "$this$HorizontalMinWidth_u24lambda_u240":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move/from16 v15, p2

    .local v15, "h":I
    const/16 v16, 0x0

    .line 313
    .local v16, "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$HorizontalMinWidth$1":I
    invoke-interface {v14, v15}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicWidth(I)I

    move-result v14

    .line 709
    .end local v14    # "$this$HorizontalMinWidth_u24lambda_u240":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "h":I
    .end local v16    # "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$HorizontalMinWidth$1":I
    nop

    .line 710
    .local v14, "size$iv":I
    const/4 v15, 0x0

    cmpg-float v16, v13, v15

    if-nez v16, :cond_1

    goto :goto_1

    :cond_1
    move v9, v2

    :goto_1
    if-eqz v9, :cond_2

    .line 711
    add-int/2addr v3, v14

    goto :goto_2

    .line 712
    :cond_2
    cmpl-float v9, v13, v15

    if-lez v9, :cond_3

    .line 713
    add-float/2addr v4, v13

    .line 714
    int-to-float v9, v14

    div-float/2addr v9, v13

    .local v9, "$this$fastRoundToInt$iv$iv":F
    const/4 v15, 0x0

    .line 715
    .local v15, "$i$f$fastRoundToInt":I
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 714
    .end local v9    # "$this$fastRoundToInt$iv$iv":F
    .end local v15    # "$i$f$fastRoundToInt":I
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 716
    :cond_3
    :goto_2
    nop

    .line 707
    .end local v11    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v12    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    .end local v13    # "weight$iv":F
    .end local v14    # "size$iv":I
    nop

    .line 705
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 717
    .end local v7    # "index$iv$iv":I
    :cond_4
    nop

    .line 718
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    int-to-float v2, v1

    mul-float/2addr v2, v4

    .local v2, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 715
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 719
    .end local v2    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    nop

    .line 718
    add-int/2addr v2, v3

    .line 720
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v9

    mul-int v5, v5, p3

    .line 718
    add-int/2addr v2, v5

    .line 311
    .end local v0    # "$i$f$intrinsicMainAxisSize":I
    .end local v1    # "weightUnitSpace$iv":I
    .end local v3    # "fixedSpace$iv":I
    .end local v4    # "totalWeight$iv":F
    :goto_3
    return v2
.end method

.method public final VerticalMaxHeight(Ljava/util/List;II)I
    .locals 17
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableWidth"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 406
    const/4 v0, 0x0

    .line 995
    .local v0, "$i$f$intrinsicMainAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_3

    .line 996
    :cond_0
    const/4 v1, 0x0

    .line 997
    .local v1, "weightUnitSpace$iv":I
    const/4 v3, 0x0

    .line 998
    .local v3, "fixedSpace$iv":I
    const/4 v4, 0x0

    .line 999
    .local v4, "totalWeight$iv":F
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 1000
    .local v6, "$i$f$fastForEach":I
    const/4 v7, 0x0

    .local v7, "index$iv$iv":I
    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_0
    const/4 v9, 0x1

    if-ge v7, v8, :cond_4

    .line 1001
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 1002
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v11, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v12, 0x0

    .line 1003
    .local v12, "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    invoke-static {v11}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v13

    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v13

    .line 1004
    .local v13, "weight$iv":F
    move-object v14, v11

    .local v14, "$this$VerticalMaxHeight_u24lambda_u2411":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move/from16 v15, p2

    .local v15, "w":I
    const/16 v16, 0x0

    .line 408
    .local v16, "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$VerticalMaxHeight$1":I
    invoke-interface {v14, v15}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicHeight(I)I

    move-result v14

    .line 1004
    .end local v14    # "$this$VerticalMaxHeight_u24lambda_u2411":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "w":I
    .end local v16    # "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$VerticalMaxHeight$1":I
    nop

    .line 1005
    .local v14, "size$iv":I
    const/4 v15, 0x0

    cmpg-float v16, v13, v15

    if-nez v16, :cond_1

    goto :goto_1

    :cond_1
    move v9, v2

    :goto_1
    if-eqz v9, :cond_2

    .line 1006
    add-int/2addr v3, v14

    goto :goto_2

    .line 1007
    :cond_2
    cmpl-float v9, v13, v15

    if-lez v9, :cond_3

    .line 1008
    add-float/2addr v4, v13

    .line 1009
    int-to-float v9, v14

    div-float/2addr v9, v13

    .local v9, "$this$fastRoundToInt$iv$iv":F
    const/4 v15, 0x0

    .line 1010
    .local v15, "$i$f$fastRoundToInt":I
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 1009
    .end local v9    # "$this$fastRoundToInt$iv$iv":F
    .end local v15    # "$i$f$fastRoundToInt":I
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1011
    :cond_3
    :goto_2
    nop

    .line 1002
    .end local v11    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v12    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    .end local v13    # "weight$iv":F
    .end local v14    # "size$iv":I
    nop

    .line 1000
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1012
    .end local v7    # "index$iv$iv":I
    :cond_4
    nop

    .line 1013
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    int-to-float v2, v1

    mul-float/2addr v2, v4

    .local v2, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 1010
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1014
    .end local v2    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    nop

    .line 1013
    add-int/2addr v2, v3

    .line 1015
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v9

    mul-int v5, v5, p3

    .line 1013
    add-int/2addr v2, v5

    .line 406
    .end local v0    # "$i$f$intrinsicMainAxisSize":I
    .end local v1    # "weightUnitSpace$iv":I
    .end local v3    # "fixedSpace$iv":I
    .end local v4    # "totalWeight$iv":F
    :goto_3
    return v2
.end method

.method public final VerticalMaxWidth(Ljava/util/List;II)I
    .locals 19
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableHeight"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 378
    move/from16 v0, p2

    const/4 v1, 0x0

    .line 879
    .local v1, "$i$f$intrinsicCrossAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    goto/16 :goto_8

    .line 880
    :cond_0
    const/4 v2, 0x0

    .local v2, "fixedSpace$iv":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    mul-int v4, v4, p3

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 881
    const/4 v4, 0x0

    .line 882
    .local v4, "crossAxisMax$iv":I
    const/4 v6, 0x0

    .line 883
    .local v6, "totalWeight$iv":F
    move-object/from16 v7, p1

    .local v7, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v8, 0x0

    .line 884
    .local v8, "$i$f$fastForEach":I
    const/4 v9, 0x0

    .local v9, "index$iv$iv":I
    move-object v10, v7

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10

    :goto_0
    const/4 v11, 0x0

    const v12, 0x7fffffff

    if-ge v9, v10, :cond_5

    .line 885
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 886
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v14, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v15, 0x0

    .line 887
    .local v15, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    invoke-static {v14}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v16

    .line 888
    .local v16, "weight$iv":F
    cmpg-float v17, v16, v11

    if-nez v17, :cond_1

    move/from16 v17, v5

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    :goto_1
    if-eqz v17, :cond_3

    .line 892
    if-ne v0, v12, :cond_2

    goto :goto_2

    .line 893
    :cond_2
    sub-int v12, v0, v2

    .line 892
    :goto_2
    nop

    .line 891
    nop

    .line 894
    .local v12, "remaining$iv":I
    const v11, 0x7fffffff

    .local v11, "w":I
    move-object/from16 v17, v14

    .local v17, "$this$VerticalMaxWidth_u24lambda_u247":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$VerticalMaxWidth_u24lambda_u247":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$VerticalMaxWidth_u24lambda_u247":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 380
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMaxWidth$1":I
    move-object/from16 v5, v18

    .end local v18    # "$this$VerticalMaxWidth_u24lambda_u247":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v5, "$this$VerticalMaxWidth_u24lambda_u247":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v5, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicHeight(I)I

    move-result v5

    .line 894
    .end local v5    # "$this$VerticalMaxWidth_u24lambda_u247":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "w":I
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMaxWidth$1":I
    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 895
    .local v5, "mainAxisSpace$iv":I
    add-int/2addr v2, v5

    .line 897
    move v11, v5

    .local v11, "h":I
    move-object/from16 v17, v14

    .local v17, "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v18, 0x0

    .line 381
    .local v18, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMaxWidth$2":I
    move-object/from16 v3, v17

    .end local v17    # "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v3, "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v3, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicWidth(I)I

    move-result v3

    .line 897
    .end local v3    # "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "h":I
    .end local v18    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMaxWidth$2":I
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v4, v3

    .end local v4    # "crossAxisMax$iv":I
    .end local v5    # "mainAxisSpace$iv":I
    .end local v12    # "remaining$iv":I
    .local v3, "crossAxisMax$iv":I
    goto :goto_3

    .line 898
    .end local v3    # "crossAxisMax$iv":I
    .restart local v4    # "crossAxisMax$iv":I
    :cond_3
    cmpl-float v3, v16, v11

    if-lez v3, :cond_4

    .line 899
    add-float v6, v6, v16

    .line 901
    :cond_4
    :goto_3
    nop

    .line 886
    .end local v14    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    .end local v16    # "weight$iv":F
    nop

    .line 884
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x1

    goto :goto_0

    .line 902
    .end local v9    # "index$iv$iv":I
    :cond_5
    nop

    .line 903
    .end local v7    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v8    # "$i$f$fastForEach":I
    cmpg-float v3, v6, v11

    if-nez v3, :cond_6

    const/4 v5, 0x1

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_7

    .line 904
    const/4 v3, 0x0

    goto :goto_5

    .line 905
    :cond_7
    if-ne v0, v12, :cond_8

    .line 906
    move v3, v12

    goto :goto_5

    .line 908
    :cond_8
    sub-int v3, v0, v2

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    .local v3, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 909
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    move v3, v7

    .line 903
    .end local v3    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    :goto_5
    nop

    .line 910
    nop

    .line 919
    .local v3, "weightUnitSpace$iv":I
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 884
    .local v7, "$i$f$fastForEach":I
    const/4 v8, 0x0

    .local v8, "index$iv$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_6
    if-ge v8, v9, :cond_b

    .line 885
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 886
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v10

    check-cast v13, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v13, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v14, 0x0

    .line 920
    .local v14, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v15

    invoke-static {v15}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v15

    .line 922
    .local v15, "weight$iv":F
    cmpl-float v16, v15, v11

    if-lez v16, :cond_a

    .line 923
    nop

    .line 925
    nop

    .line 926
    nop

    .line 927
    if-eq v3, v12, :cond_9

    .line 928
    int-to-float v11, v3

    mul-float/2addr v11, v15

    .local v11, "$this$fastRoundToInt$iv$iv":F
    const/16 v17, 0x0

    .line 909
    .local v17, "$i$f$fastRoundToInt":I
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .end local v11    # "$this$fastRoundToInt$iv$iv":F
    .end local v17    # "$i$f$fastRoundToInt":I
    goto :goto_7

    .line 930
    :cond_9
    move v11, v12

    .line 926
    :goto_7
    move-object/from16 v17, v13

    .local v11, "h":I
    .local v17, "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 381
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMaxWidth$2":I
    move-object/from16 v12, v18

    .end local v18    # "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v12, "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v12, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicWidth(I)I

    move-result v11

    .line 926
    .end local v11    # "h":I
    .end local v12    # "$this$VerticalMaxWidth_u24lambda_u248":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMaxWidth$2":I
    nop

    .line 924
    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 923
    move v4, v11

    .line 935
    :cond_a
    nop

    .line 886
    .end local v13    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v14    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    .end local v15    # "weight$iv":F
    nop

    .line 884
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    const/4 v11, 0x0

    const v12, 0x7fffffff

    goto :goto_6

    .line 902
    .end local v8    # "index$iv$iv":I
    :cond_b
    nop

    .line 936
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastForEach":I
    move v3, v4

    .line 378
    .end local v1    # "$i$f$intrinsicCrossAxisSize":I
    .end local v2    # "fixedSpace$iv":I
    .end local v3    # "weightUnitSpace$iv":I
    .end local v4    # "crossAxisMax$iv":I
    .end local v6    # "totalWeight$iv":F
    :goto_8
    return v3
.end method

.method public final VerticalMinHeight(Ljava/util/List;II)I
    .locals 17
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableWidth"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 352
    const/4 v0, 0x0

    .line 837
    .local v0, "$i$f$intrinsicMainAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_3

    .line 838
    :cond_0
    const/4 v1, 0x0

    .line 839
    .local v1, "weightUnitSpace$iv":I
    const/4 v3, 0x0

    .line 840
    .local v3, "fixedSpace$iv":I
    const/4 v4, 0x0

    .line 841
    .local v4, "totalWeight$iv":F
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 842
    .local v6, "$i$f$fastForEach":I
    const/4 v7, 0x0

    .local v7, "index$iv$iv":I
    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_0
    const/4 v9, 0x1

    if-ge v7, v8, :cond_4

    .line 843
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 844
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v11, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v12, 0x0

    .line 845
    .local v12, "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    invoke-static {v11}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v13

    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v13

    .line 846
    .local v13, "weight$iv":F
    move-object v14, v11

    .local v14, "$this$VerticalMinHeight_u24lambda_u245":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move/from16 v15, p2

    .local v15, "w":I
    const/16 v16, 0x0

    .line 354
    .local v16, "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$VerticalMinHeight$1":I
    invoke-interface {v14, v15}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicHeight(I)I

    move-result v14

    .line 846
    .end local v14    # "$this$VerticalMinHeight_u24lambda_u245":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "w":I
    .end local v16    # "$i$a$-intrinsicMainAxisSize-IntrinsicMeasureBlocks$VerticalMinHeight$1":I
    nop

    .line 847
    .local v14, "size$iv":I
    const/4 v15, 0x0

    cmpg-float v16, v13, v15

    if-nez v16, :cond_1

    goto :goto_1

    :cond_1
    move v9, v2

    :goto_1
    if-eqz v9, :cond_2

    .line 848
    add-int/2addr v3, v14

    goto :goto_2

    .line 849
    :cond_2
    cmpl-float v9, v13, v15

    if-lez v9, :cond_3

    .line 850
    add-float/2addr v4, v13

    .line 851
    int-to-float v9, v14

    div-float/2addr v9, v13

    .local v9, "$this$fastRoundToInt$iv$iv":F
    const/4 v15, 0x0

    .line 852
    .local v15, "$i$f$fastRoundToInt":I
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 851
    .end local v9    # "$this$fastRoundToInt$iv$iv":F
    .end local v15    # "$i$f$fastRoundToInt":I
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 853
    :cond_3
    :goto_2
    nop

    .line 844
    .end local v11    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v12    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicMainAxisSize$1$iv":I
    .end local v13    # "weight$iv":F
    .end local v14    # "size$iv":I
    nop

    .line 842
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 854
    .end local v7    # "index$iv$iv":I
    :cond_4
    nop

    .line 855
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    int-to-float v2, v1

    mul-float/2addr v2, v4

    .local v2, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 852
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 856
    .end local v2    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    nop

    .line 855
    add-int/2addr v2, v3

    .line 857
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v9

    mul-int v5, v5, p3

    .line 855
    add-int/2addr v2, v5

    .line 352
    .end local v0    # "$i$f$intrinsicMainAxisSize":I
    .end local v1    # "weightUnitSpace$iv":I
    .end local v3    # "fixedSpace$iv":I
    .end local v4    # "totalWeight$iv":F
    :goto_3
    return v2
.end method

.method public final VerticalMinWidth(Ljava/util/List;II)I
    .locals 19
    .param p1, "measurables"    # Ljava/util/List;
    .param p2, "availableHeight"    # I
    .param p3, "mainAxisSpacing"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
            ">;II)I"
        }
    .end annotation

    .line 324
    move/from16 v0, p2

    const/4 v1, 0x0

    .line 721
    .local v1, "$i$f$intrinsicCrossAxisSize":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    goto/16 :goto_8

    .line 722
    :cond_0
    const/4 v2, 0x0

    .local v2, "fixedSpace$iv":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    mul-int v4, v4, p3

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 723
    const/4 v4, 0x0

    .line 724
    .local v4, "crossAxisMax$iv":I
    const/4 v6, 0x0

    .line 725
    .local v6, "totalWeight$iv":F
    move-object/from16 v7, p1

    .local v7, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v8, 0x0

    .line 726
    .local v8, "$i$f$fastForEach":I
    const/4 v9, 0x0

    .local v9, "index$iv$iv":I
    move-object v10, v7

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10

    :goto_0
    const/4 v11, 0x0

    const v12, 0x7fffffff

    if-ge v9, v10, :cond_5

    .line 727
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 728
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v14, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v15, 0x0

    .line 729
    .local v15, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    invoke-static {v14}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v16

    .line 730
    .local v16, "weight$iv":F
    cmpg-float v17, v16, v11

    if-nez v17, :cond_1

    move/from16 v17, v5

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    :goto_1
    if-eqz v17, :cond_3

    .line 734
    if-ne v0, v12, :cond_2

    goto :goto_2

    .line 735
    :cond_2
    sub-int v12, v0, v2

    .line 734
    :goto_2
    nop

    .line 733
    nop

    .line 736
    .local v12, "remaining$iv":I
    const v11, 0x7fffffff

    .local v11, "w":I
    move-object/from16 v17, v14

    .local v17, "$this$VerticalMinWidth_u24lambda_u241":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$VerticalMinWidth_u24lambda_u241":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$VerticalMinWidth_u24lambda_u241":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 326
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMinWidth$1":I
    move-object/from16 v5, v18

    .end local v18    # "$this$VerticalMinWidth_u24lambda_u241":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v5, "$this$VerticalMinWidth_u24lambda_u241":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v5, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicHeight(I)I

    move-result v5

    .line 736
    .end local v5    # "$this$VerticalMinWidth_u24lambda_u241":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "w":I
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMinWidth$1":I
    invoke-static {v5, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 737
    .local v5, "mainAxisSpace$iv":I
    add-int/2addr v2, v5

    .line 739
    move v11, v5

    .local v11, "h":I
    move-object/from16 v17, v14

    .local v17, "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v18, 0x0

    .line 327
    .local v18, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMinWidth$2":I
    move-object/from16 v3, v17

    .end local v17    # "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v3, "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v3, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicWidth(I)I

    move-result v3

    .line 739
    .end local v3    # "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v11    # "h":I
    .end local v18    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMinWidth$2":I
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v4, v3

    .end local v4    # "crossAxisMax$iv":I
    .end local v5    # "mainAxisSpace$iv":I
    .end local v12    # "remaining$iv":I
    .local v3, "crossAxisMax$iv":I
    goto :goto_3

    .line 740
    .end local v3    # "crossAxisMax$iv":I
    .restart local v4    # "crossAxisMax$iv":I
    :cond_3
    cmpl-float v3, v16, v11

    if-lez v3, :cond_4

    .line 741
    add-float v6, v6, v16

    .line 743
    :cond_4
    :goto_3
    nop

    .line 728
    .end local v14    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v15    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$1$iv":I
    .end local v16    # "weight$iv":F
    nop

    .line 726
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x1

    goto :goto_0

    .line 744
    .end local v9    # "index$iv$iv":I
    :cond_5
    nop

    .line 745
    .end local v7    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v8    # "$i$f$fastForEach":I
    cmpg-float v3, v6, v11

    if-nez v3, :cond_6

    const/4 v5, 0x1

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_7

    .line 746
    const/4 v3, 0x0

    goto :goto_5

    .line 747
    :cond_7
    if-ne v0, v12, :cond_8

    .line 748
    move v3, v12

    goto :goto_5

    .line 750
    :cond_8
    sub-int v3, v0, v2

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    .local v3, "$this$fastRoundToInt$iv$iv":F
    const/4 v5, 0x0

    .line 751
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    move v3, v7

    .line 745
    .end local v3    # "$this$fastRoundToInt$iv$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    :goto_5
    nop

    .line 752
    nop

    .line 761
    .local v3, "weightUnitSpace$iv":I
    move-object/from16 v5, p1

    .local v5, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 726
    .local v7, "$i$f$fastForEach":I
    const/4 v8, 0x0

    .local v8, "index$iv$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_6
    if-ge v8, v9, :cond_b

    .line 727
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 728
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v10

    check-cast v13, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    .local v13, "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/4 v14, 0x0

    .line 762
    .local v14, "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    invoke-static {v13}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getRowColumnParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/foundation/layout/RowColumnParentData;

    move-result-object v15

    invoke-static {v15}, Landroidx/compose/foundation/layout/RowColumnImplKt;->getWeight(Landroidx/compose/foundation/layout/RowColumnParentData;)F

    move-result v15

    .line 764
    .local v15, "weight$iv":F
    cmpl-float v16, v15, v11

    if-lez v16, :cond_a

    .line 765
    nop

    .line 767
    nop

    .line 768
    nop

    .line 769
    if-eq v3, v12, :cond_9

    .line 770
    int-to-float v11, v3

    mul-float/2addr v11, v15

    .local v11, "$this$fastRoundToInt$iv$iv":F
    const/16 v17, 0x0

    .line 751
    .local v17, "$i$f$fastRoundToInt":I
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .end local v11    # "$this$fastRoundToInt$iv$iv":F
    .end local v17    # "$i$f$fastRoundToInt":I
    goto :goto_7

    .line 772
    :cond_9
    move v11, v12

    .line 768
    :goto_7
    move-object/from16 v17, v13

    .local v11, "h":I
    .local v17, "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    move-object/from16 v18, v17

    .end local v17    # "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v18, "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    const/16 v17, 0x0

    .line 327
    .local v17, "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMinWidth$2":I
    move-object/from16 v12, v18

    .end local v18    # "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .local v12, "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    invoke-interface {v12, v11}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicWidth(I)I

    move-result v11

    .line 768
    .end local v11    # "h":I
    .end local v12    # "$this$VerticalMinWidth_u24lambda_u242":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v17    # "$i$a$-intrinsicCrossAxisSize-IntrinsicMeasureBlocks$VerticalMinWidth$2":I
    nop

    .line 766
    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 765
    move v4, v11

    .line 777
    :cond_a
    nop

    .line 728
    .end local v13    # "child$iv":Landroidx/compose/ui/layout/IntrinsicMeasurable;
    .end local v14    # "$i$a$-fastForEach-RowColumnImplKt$intrinsicCrossAxisSize$2$iv":I
    .end local v15    # "weight$iv":F
    nop

    .line 726
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    const/4 v11, 0x0

    const v12, 0x7fffffff

    goto :goto_6

    .line 744
    .end local v8    # "index$iv$iv":I
    :cond_b
    nop

    .line 778
    .end local v5    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastForEach":I
    move v3, v4

    .line 324
    .end local v1    # "$i$f$intrinsicCrossAxisSize":I
    .end local v2    # "fixedSpace$iv":I
    .end local v3    # "weightUnitSpace$iv":I
    .end local v4    # "crossAxisMax$iv":I
    .end local v6    # "totalWeight$iv":F
    :goto_8
    return v3
.end method
