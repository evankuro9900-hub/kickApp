.class public final Landroidx/compose/foundation/pager/PagerMeasureKt;
.super Ljava/lang/Object;
.source "PagerMeasure.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPagerMeasure.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PagerMeasure.kt\nandroidx/compose/foundation/pager/PagerMeasureKt\n+ 2 InlineClassHelper.kt\nandroidx/compose/foundation/internal/InlineClassHelperKt\n+ 3 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,720:1\n716#1,4:729\n716#1,4:733\n716#1,4:737\n716#1,4:741\n716#1,4:745\n716#1,4:749\n716#1,4:791\n97#2,4:721\n97#2,4:725\n97#2,4:753\n51#2,4:818\n97#2,4:822\n35#3,5:757\n35#3,5:762\n231#3,2:767\n35#3,5:769\n233#3:774\n231#3,2:775\n35#3,5:777\n233#3:782\n231#3,2:783\n35#3,5:785\n233#3:790\n35#3,5:795\n35#3,5:800\n169#3,12:805\n35#3,5:826\n35#3,5:831\n35#3,5:836\n35#3,5:841\n1#4:817\n*S KotlinDebug\n*F\n+ 1 PagerMeasure.kt\nandroidx/compose/foundation/pager/PagerMeasureKt\n*L\n75#1:729,4\n143#1:733,4\n164#1:737,4\n186#1:741,4\n225#1:745,4\n250#1:749,4\n465#1:791,4\n69#1:721,4\n70#1:725,4\n308#1:753,4\n644#1:818,4\n652#1:822,4\n356#1:757,5\n382#1:762,5\n419#1:767,2\n419#1:769,5\n419#1:774\n426#1:775,2\n426#1:777,5\n426#1:782\n430#1:783,2\n430#1:785,5\n430#1:790\n525#1:795,5\n550#1:800,5\n569#1:805,12\n690#1:826,5\n697#1:831,5\n703#1:836,5\n483#1:841,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ae\u0001\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\u001a\u0082\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"2/\u0010#\u001a+\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0015\u0012\u0013\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020\'0%\u00a2\u0006\u0002\u0008(\u0012\u0004\u0012\u00020)0$2\u0012\u0010*\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020,0\u001c0+H\u0000\u00a2\u0006\u0004\u0008-\u0010.\u001aH\u0010/\u001a\u0008\u0012\u0004\u0012\u0002000\u001c2\u0006\u00101\u001a\u00020\u00042\u0006\u00102\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u001c2\u0012\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u0002000%H\u0002\u001a@\u00104\u001a\u0008\u0012\u0004\u0012\u0002000\u001c2\u0006\u00105\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u001c2\u0012\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u0002000%H\u0002\u001aH\u00106\u001a\u0004\u0018\u0001002\u0006\u00107\u001a\u00020\u00042\u000c\u00108\u001a\u0008\u0012\u0004\u0012\u0002000\u001c2\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u00042\u0006\u00109\u001a\u00020\u00042\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0003\u001a\u00020\u0004H\u0002\u001a{\u00103\u001a\u000200*\u00020\u00022\u0006\u0010:\u001a\u00020\u00042\u0006\u0010;\u001a\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010<\u001a\u00020=2\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0019\u001a\u00020\u00042\u0012\u0010*\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020,0\u001c0+H\u0002\u00a2\u0006\u0004\u0008>\u0010?\u001a\u008c\u0001\u0010@\u001a\u0008\u0012\u0004\u0012\u0002000A*\u00020\u00022\u000c\u0010B\u001a\u0008\u0012\u0004\u0012\u0002000\u001c2\u000c\u0010C\u001a\u0008\u0012\u0004\u0012\u0002000\u001c2\u000c\u0010D\u001a\u0008\u0012\u0004\u0012\u0002000\u001c2\u0006\u0010E\u001a\u00020\u00042\u0006\u0010F\u001a\u00020\u00042\u0006\u0010G\u001a\u00020\u00042\u0006\u0010H\u001a\u00020\u00042\u0006\u0010I\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010J\u001a\u00020K2\u0006\u0010\n\u001a\u00020\u00042\u0006\u0010\u0019\u001a\u00020\u0004H\u0002\u001a\u0017\u0010O\u001a\u00020\'2\u000c\u0010P\u001a\u0008\u0012\u0004\u0012\u00020R0QH\u0082\u0008\"\u000e\u0010L\u001a\u00020MX\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010N\u001a\u00020MX\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006S"
    }
    d2 = {
        "measurePager",
        "Landroidx/compose/foundation/pager/PagerMeasureResult;",
        "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;",
        "pageCount",
        "",
        "pagerItemProvider",
        "Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;",
        "mainAxisAvailableSize",
        "beforeContentPadding",
        "afterContentPadding",
        "spaceBetweenPages",
        "currentPage",
        "currentPageOffset",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "orientation",
        "Landroidx/compose/foundation/gestures/Orientation;",
        "verticalAlignment",
        "Landroidx/compose/ui/Alignment$Vertical;",
        "horizontalAlignment",
        "Landroidx/compose/ui/Alignment$Horizontal;",
        "reverseLayout",
        "",
        "visualPageOffset",
        "Landroidx/compose/ui/unit/IntOffset;",
        "pageAvailableSize",
        "beyondViewportPageCount",
        "pinnedPages",
        "",
        "snapPosition",
        "Landroidx/compose/foundation/gestures/snapping/SnapPosition;",
        "placementScopeInvalidator",
        "Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;",
        "coroutineScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "layout",
        "Lkotlin/Function3;",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/layout/Placeable$PlacementScope;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "Landroidx/compose/ui/layout/MeasureResult;",
        "placeablesCache",
        "Landroidx/collection/MutableIntObjectMap;",
        "Landroidx/compose/ui/layout/Placeable;",
        "measurePager-BiYVr7A",
        "(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;ILandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;IIIIIIJLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/Alignment$Horizontal;ZJIILjava/util/List;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function3;Landroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/PagerMeasureResult;",
        "createPagesAfterList",
        "Landroidx/compose/foundation/pager/MeasuredPage;",
        "currentLastPage",
        "pagesCount",
        "getAndMeasure",
        "createPagesBeforeList",
        "currentFirstPage",
        "calculateNewCurrentPage",
        "viewportSize",
        "visiblePagesInfo",
        "itemSize",
        "index",
        "childConstraints",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "getAndMeasure-G5IdpRk",
        "(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;",
        "calculatePagesOffsets",
        "",
        "pages",
        "extraPagesBefore",
        "extraPagesAfter",
        "layoutWidth",
        "layoutHeight",
        "finalMainAxisOffset",
        "maxOffset",
        "pagesScrollOffset",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "MinPageOffset",
        "",
        "MaxPageOffset",
        "debugLog",
        "generateMsg",
        "Lkotlin/Function0;",
        "",
        "foundation_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final MaxPageOffset:F = 0.5f

.field public static final MinPageOffset:F = -0.5f


# direct methods
.method private static final calculateNewCurrentPage(ILjava/util/List;IIILandroidx/compose/foundation/gestures/snapping/SnapPosition;I)Landroidx/compose/foundation/pager/MeasuredPage;
    .locals 18
    .param p0, "viewportSize"    # I
    .param p1, "visiblePagesInfo"    # Ljava/util/List;
    .param p2, "beforeContentPadding"    # I
    .param p3, "afterContentPadding"    # I
    .param p4, "itemSize"    # I
    .param p5, "snapPosition"    # Landroidx/compose/foundation/gestures/snapping/SnapPosition;
    .param p6, "pageCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;III",
            "Landroidx/compose/foundation/gestures/snapping/SnapPosition;",
            "I)",
            "Landroidx/compose/foundation/pager/MeasuredPage;"
        }
    .end annotation

    .line 569
    move-object/from16 v0, p1

    .local v0, "$this$fastMaxBy$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 805
    .local v1, "$i$f$fastMaxBy":I
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto/16 :goto_1

    .line 806
    :cond_0
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 807
    .local v2, "maxElem$iv":Ljava/lang/Object;
    move-object v3, v2

    check-cast v3, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v3, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v4, 0x0

    .line 570
    .local v4, "$i$a$-fastMaxBy-PagerMeasureKt$calculateNewCurrentPage$1":I
    nop

    .line 572
    nop

    .line 573
    nop

    .line 574
    nop

    .line 575
    nop

    .line 576
    invoke-virtual {v3}, Landroidx/compose/foundation/pager/MeasuredPage;->getOffset()I

    move-result v9

    .line 577
    invoke-virtual {v3}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v10

    .line 578
    nop

    .line 579
    nop

    .line 571
    move/from16 v5, p0

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v11, p5

    move/from16 v12, p6

    invoke-static/range {v5 .. v12}, Landroidx/compose/foundation/gestures/snapping/SnapPositionKt;->calculateDistanceToDesiredSnapPosition(IIIIIILandroidx/compose/foundation/gestures/snapping/SnapPosition;I)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 570
    neg-float v5, v5

    .line 581
    nop

    .line 807
    .end local v3    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v4    # "$i$a$-fastMaxBy-PagerMeasureKt$calculateNewCurrentPage$1":I
    nop

    .line 808
    .local v5, "maxValue$iv":F
    const/4 v3, 0x1

    .local v3, "i$iv":I
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v4

    if-gt v3, v4, :cond_2

    .line 809
    :goto_0
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 810
    .local v6, "e$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v7, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v8, 0x0

    .line 570
    .local v8, "$i$a$-fastMaxBy-PagerMeasureKt$calculateNewCurrentPage$1":I
    nop

    .line 572
    nop

    .line 573
    nop

    .line 574
    nop

    .line 575
    nop

    .line 576
    invoke-virtual {v7}, Landroidx/compose/foundation/pager/MeasuredPage;->getOffset()I

    move-result v14

    .line 577
    invoke-virtual {v7}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v15

    .line 578
    nop

    .line 579
    nop

    .line 571
    move/from16 v10, p0

    move/from16 v11, p2

    move/from16 v12, p3

    move/from16 v13, p4

    move-object/from16 v16, p5

    move/from16 v17, p6

    invoke-static/range {v10 .. v17}, Landroidx/compose/foundation/gestures/snapping/SnapPositionKt;->calculateDistanceToDesiredSnapPosition(IIIIIILandroidx/compose/foundation/gestures/snapping/SnapPosition;I)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    .line 570
    neg-float v9, v9

    .line 581
    nop

    .line 810
    .end local v7    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v8    # "$i$a$-fastMaxBy-PagerMeasureKt$calculateNewCurrentPage$1":I
    nop

    .line 811
    .local v9, "v$iv":F
    invoke-static {v5, v9}, Ljava/lang/Float;->compare(FF)I

    move-result v7

    if-gez v7, :cond_1

    .line 812
    move-object v2, v6

    .line 813
    move v5, v9

    .line 808
    .end local v6    # "e$iv":Ljava/lang/Object;
    .end local v9    # "v$iv":F
    :cond_1
    if-eq v3, v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 816
    .end local v3    # "i$iv":I
    :cond_2
    nop

    .end local v0    # "$this$fastMaxBy$iv":Ljava/util/List;
    .end local v1    # "$i$f$fastMaxBy":I
    .end local v2    # "maxElem$iv":Ljava/lang/Object;
    .end local v5    # "maxValue$iv":F
    :goto_1
    check-cast v2, Landroidx/compose/foundation/pager/MeasuredPage;

    .line 569
    return-object v2
.end method

.method private static final calculatePagesOffsets(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIIILandroidx/compose/foundation/gestures/Orientation;ZLandroidx/compose/ui/unit/Density;II)Ljava/util/List;
    .locals 22
    .param p0, "$this$calculatePagesOffsets"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;
    .param p1, "pages"    # Ljava/util/List;
    .param p2, "extraPagesBefore"    # Ljava/util/List;
    .param p3, "extraPagesAfter"    # Ljava/util/List;
    .param p4, "layoutWidth"    # I
    .param p5, "layoutHeight"    # I
    .param p6, "finalMainAxisOffset"    # I
    .param p7, "maxOffset"    # I
    .param p8, "pagesScrollOffset"    # I
    .param p9, "orientation"    # Landroidx/compose/foundation/gestures/Orientation;
    .param p10, "reverseLayout"    # Z
    .param p11, "density"    # Landroidx/compose/ui/unit/Density;
    .param p12, "spaceBetweenPages"    # I
    .param p13, "pageAvailableSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;IIIII",
            "Landroidx/compose/foundation/gestures/Orientation;",
            "Z",
            "Landroidx/compose/ui/unit/Density;",
            "II)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;"
        }
    .end annotation

    .line 640
    move/from16 v0, p4

    move/from16 v1, p5

    move/from16 v2, p8

    move-object/from16 v3, p9

    move/from16 v4, p10

    move/from16 v5, p12

    add-int v6, p13, v5

    .line 641
    .local v6, "pageSizeWithSpacing":I
    sget-object v7, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v3, v7, :cond_0

    move v7, v1

    goto :goto_0

    :cond_0
    move v7, v0

    :goto_0
    move v10, v7

    .line 642
    .local v10, "mainAxisLayoutSize":I
    move/from16 v7, p7

    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v8

    move/from16 v14, p6

    if-ge v14, v8, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    move v15, v8

    .line 643
    .local v15, "hasSpareSpace":Z
    if-eqz v15, :cond_4

    .line 644
    if-nez v2, :cond_2

    const/4 v8, 0x1

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    .local v8, "value$iv":Z
    :goto_2
    const/4 v12, 0x0

    .line 818
    .local v12, "$i$f$checkPrecondition":I
    if-nez v8, :cond_3

    .line 819
    const/4 v13, 0x0

    .line 645
    .local v13, "$i$a$-checkPrecondition-PagerMeasureKt$calculatePagesOffsets$1":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "non-zero pagesScrollOffset="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 819
    .end local v13    # "$i$a$-checkPrecondition-PagerMeasureKt$calculatePagesOffsets$1":I
    invoke-static {v9}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 821
    :cond_3
    nop

    .line 649
    .end local v8    # "value$iv":Z
    .end local v12    # "$i$f$checkPrecondition":I
    :cond_4
    new-instance v8, Ljava/util/ArrayList;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v11

    add-int/2addr v9, v11

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v11

    add-int/2addr v9, v11

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 648
    nop

    .line 651
    .local v8, "positionedPages":Ljava/util/ArrayList;
    if-eqz v15, :cond_e

    .line 652
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    const/4 v11, 0x1

    goto :goto_3

    :cond_5
    const/4 v11, 0x0

    .local v11, "value$iv":Z
    :goto_3
    const/4 v9, 0x0

    .line 822
    .local v9, "$i$f$requirePrecondition":I
    if-nez v11, :cond_6

    .line 823
    const/4 v12, 0x0

    .line 653
    .local v12, "$i$a$-requirePrecondition-PagerMeasureKt$calculatePagesOffsets$2":I
    nop

    .line 823
    .end local v12    # "$i$a$-requirePrecondition-PagerMeasureKt$calculatePagesOffsets$2":I
    const-string/jumbo v12, "No extra pages"

    invoke-static {v12}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 825
    :cond_6
    nop

    .line 656
    .end local v9    # "$i$f$requirePrecondition":I
    .end local v11    # "value$iv":Z
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    .line 659
    .local v9, "pagesCount":I
    new-array v11, v9, [I

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v9, :cond_7

    aput p13, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 660
    .local v11, "sizes":[I
    :cond_7
    new-array v13, v9, [I

    .line 662
    .local v13, "offsets":[I
    sget-object v12, Landroidx/compose/foundation/layout/Arrangement$Absolute;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement$Absolute;

    move-object/from16 v2, p0

    move/from16 v16, v6

    .end local v6    # "pageSizeWithSpacing":I
    .local v16, "pageSizeWithSpacing":I
    invoke-interface {v2, v5}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->toDp-u2uoSUM(I)F

    move-result v6

    invoke-virtual {v12, v6}, Landroidx/compose/foundation/layout/Arrangement$Absolute;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v6

    .line 663
    .local v6, "arrangement":Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;
    sget-object v12, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v3, v12, :cond_8

    .line 664
    move-object v12, v6

    .line 817
    .local v12, "$this$calculatePagesOffsets_u24lambda_u2428":Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;
    const/16 v17, 0x0

    .line 664
    .local v17, "$i$a$-with-PagerMeasureKt$calculatePagesOffsets$3":I
    move-object/from16 v2, p11

    invoke-interface {v12, v2, v10, v11, v13}, Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;->arrange(Landroidx/compose/ui/unit/Density;I[I[I)V

    move-object v2, v8

    move v3, v9

    .end local v12    # "$this$calculatePagesOffsets_u24lambda_u2428":Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;
    .end local v17    # "$i$a$-with-PagerMeasureKt$calculatePagesOffsets$3":I
    goto :goto_5

    .line 666
    :cond_8
    move-object/from16 v2, p11

    move-object v12, v8

    .end local v8    # "positionedPages":Ljava/util/ArrayList;
    .local v12, "positionedPages":Ljava/util/ArrayList;
    move-object v8, v6

    .local v8, "$this$calculatePagesOffsets_u24lambda_u2429":Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;
    const/16 v17, 0x0

    .line 668
    .local v17, "$i$a$-with-PagerMeasureKt$calculatePagesOffsets$4":I
    move-object/from16 v18, v12

    .end local v12    # "positionedPages":Ljava/util/ArrayList;
    .local v18, "positionedPages":Ljava/util/ArrayList;
    sget-object v12, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    move v3, v9

    move-object v9, v2

    move-object/from16 v2, v18

    .end local v9    # "pagesCount":I
    .end local v18    # "positionedPages":Ljava/util/ArrayList;
    .local v2, "positionedPages":Ljava/util/ArrayList;
    .local v3, "pagesCount":I
    invoke-interface/range {v8 .. v13}, Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;->arrange(Landroidx/compose/ui/unit/Density;I[ILandroidx/compose/ui/unit/LayoutDirection;[I)V

    .line 669
    nop

    .line 666
    .end local v8    # "$this$calculatePagesOffsets_u24lambda_u2429":Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;
    .end local v17    # "$i$a$-with-PagerMeasureKt$calculatePagesOffsets$4":I
    nop

    .line 673
    :goto_5
    invoke-static {v13}, Lkotlin/collections/ArraysKt;->getIndices([I)Lkotlin/ranges/IntRange;

    move-result-object v8

    check-cast v8, Lkotlin/ranges/IntProgression;

    if-nez v4, :cond_9

    goto :goto_6

    :cond_9
    invoke-static {v8}, Lkotlin/ranges/RangesKt;->reversed(Lkotlin/ranges/IntProgression;)Lkotlin/ranges/IntProgression;

    move-result-object v8

    .line 672
    :goto_6
    nop

    .line 674
    .local v8, "reverseAwareOffsetIndices":Lkotlin/ranges/IntProgression;
    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v9

    .local v9, "index":I
    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v12

    invoke-virtual {v8}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v17

    if-lez v17, :cond_a

    if-le v9, v12, :cond_b

    :cond_a
    if-gez v17, :cond_d

    if-gt v12, v9, :cond_d

    .line 675
    :cond_b
    :goto_7
    aget v18, v13, v9

    .line 677
    .local v18, "absoluteOffset":I
    invoke-static {v9, v4, v3}, Landroidx/compose/foundation/pager/PagerMeasureKt;->calculatePagesOffsets$reverseAware(IZI)I

    move-result v5

    move/from16 v19, v3

    move-object/from16 v3, p1

    .end local v3    # "pagesCount":I
    .local v19, "pagesCount":I
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/foundation/pager/MeasuredPage;

    .line 679
    .local v5, "page":Landroidx/compose/foundation/pager/MeasuredPage;
    if-eqz v4, :cond_c

    .line 681
    sub-int v20, v10, v18

    invoke-virtual {v5}, Landroidx/compose/foundation/pager/MeasuredPage;->getSize()I

    move-result v21

    sub-int v20, v20, v21

    goto :goto_8

    .line 683
    :cond_c
    move/from16 v20, v18

    .line 679
    :goto_8
    nop

    .line 678
    move/from16 v21, v20

    .line 685
    .local v21, "relativeOffset":I
    move/from16 v3, v21

    .end local v21    # "relativeOffset":I
    .local v3, "relativeOffset":I
    invoke-virtual {v5, v3, v0, v1}, Landroidx/compose/foundation/pager/MeasuredPage;->position(III)V

    .line 686
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 674
    .end local v3    # "relativeOffset":I
    .end local v5    # "page":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v18    # "absoluteOffset":I
    if-eq v9, v12, :cond_12

    add-int v9, v9, v17

    move/from16 v5, p12

    move/from16 v3, v19

    goto :goto_7

    .end local v19    # "pagesCount":I
    .local v3, "pagesCount":I
    :cond_d
    move/from16 v19, v3

    .end local v3    # "pagesCount":I
    .restart local v19    # "pagesCount":I
    goto/16 :goto_c

    .line 689
    .end local v2    # "positionedPages":Ljava/util/ArrayList;
    .end local v9    # "index":I
    .end local v11    # "sizes":[I
    .end local v13    # "offsets":[I
    .end local v16    # "pageSizeWithSpacing":I
    .end local v19    # "pagesCount":I
    .local v6, "pageSizeWithSpacing":I
    .local v8, "positionedPages":Ljava/util/ArrayList;
    :cond_e
    move/from16 v16, v6

    move-object v2, v8

    .end local v6    # "pageSizeWithSpacing":I
    .end local v8    # "positionedPages":Ljava/util/ArrayList;
    .restart local v2    # "positionedPages":Ljava/util/ArrayList;
    .restart local v16    # "pageSizeWithSpacing":I
    const/4 v3, 0x0

    .local v3, "currentMainAxis":I
    move/from16 v3, p8

    .line 690
    move-object/from16 v5, p2

    .local v5, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 826
    .local v6, "$i$f$fastForEach":I
    const/4 v8, 0x0

    .local v8, "index$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_9
    if-ge v8, v9, :cond_f

    .line 827
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    .line 828
    .local v11, "item$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v12, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v13, 0x0

    .line 691
    .local v13, "$i$a$-fastForEach-PagerMeasureKt$calculatePagesOffsets$5":I
    sub-int v3, v3, v16

    .line 692
    invoke-virtual {v12, v3, v0, v1}, Landroidx/compose/foundation/pager/MeasuredPage;->position(III)V

    .line 693
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 694
    nop

    .line 828
    .end local v12    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v13    # "$i$a$-fastForEach-PagerMeasureKt$calculatePagesOffsets$5":I
    nop

    .line 826
    .end local v11    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    .line 830
    .end local v8    # "index$iv":I
    :cond_f
    nop

    .line 696
    .end local v5    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    move/from16 v3, p8

    .line 697
    move-object/from16 v5, p1

    .restart local v5    # "$this$fastForEach$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 831
    .restart local v6    # "$i$f$fastForEach":I
    const/4 v8, 0x0

    .restart local v8    # "index$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_a
    if-ge v8, v9, :cond_10

    .line 832
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    .line 833
    .restart local v11    # "item$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Landroidx/compose/foundation/pager/MeasuredPage;

    .restart local v12    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v13, 0x0

    .line 698
    .local v13, "$i$a$-fastForEach-PagerMeasureKt$calculatePagesOffsets$6":I
    invoke-virtual {v12, v3, v0, v1}, Landroidx/compose/foundation/pager/MeasuredPage;->position(III)V

    .line 699
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 700
    add-int v3, v3, v16

    .line 701
    nop

    .line 833
    .end local v12    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v13    # "$i$a$-fastForEach-PagerMeasureKt$calculatePagesOffsets$6":I
    nop

    .line 831
    .end local v11    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 835
    .end local v8    # "index$iv":I
    :cond_10
    nop

    .line 703
    .end local v5    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    move-object/from16 v5, p3

    .restart local v5    # "$this$fastForEach$iv":Ljava/util/List;
    const/4 v6, 0x0

    .line 836
    .restart local v6    # "$i$f$fastForEach":I
    const/4 v8, 0x0

    .restart local v8    # "index$iv":I
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_b
    if-ge v8, v9, :cond_11

    .line 837
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    .line 838
    .restart local v11    # "item$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Landroidx/compose/foundation/pager/MeasuredPage;

    .restart local v12    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v13, 0x0

    .line 704
    .local v13, "$i$a$-fastForEach-PagerMeasureKt$calculatePagesOffsets$7":I
    invoke-virtual {v12, v3, v0, v1}, Landroidx/compose/foundation/pager/MeasuredPage;->position(III)V

    .line 705
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 706
    add-int v3, v3, v16

    .line 707
    nop

    .line 838
    .end local v12    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v13    # "$i$a$-fastForEach-PagerMeasureKt$calculatePagesOffsets$7":I
    nop

    .line 836
    .end local v11    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    .line 840
    .end local v8    # "index$iv":I
    :cond_11
    nop

    .line 709
    .end local v3    # "currentMainAxis":I
    .end local v5    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v6    # "$i$f$fastForEach":I
    :cond_12
    :goto_c
    move-object v3, v2

    check-cast v3, Ljava/util/List;

    return-object v3
.end method

.method private static final calculatePagesOffsets$reverseAware(IZI)I
    .locals 1
    .param p0, "$this$calculatePagesOffsets_u24reverseAware"    # I
    .param p1, "$reverseLayout"    # Z
    .param p2, "pagesCount"    # I

    .line 657
    if-nez p1, :cond_0

    move v0, p0

    goto :goto_0

    :cond_0
    sub-int v0, p2, p0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    return v0
.end method

.method private static final createPagesAfterList(IIILjava/util/List;Lkotlin/jvm/functions/Function1;)Ljava/util/List;
    .locals 15
    .param p0, "currentLastPage"    # I
    .param p1, "pagesCount"    # I
    .param p2, "beyondViewportPageCount"    # I
    .param p3, "pinnedPages"    # Ljava/util/List;
    .param p4, "getAndMeasure"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;"
        }
    .end annotation

    .line 516
    move/from16 v0, p1

    move-object/from16 v1, p4

    const/4 v2, 0x0

    .line 518
    .local v2, "list":Ljava/lang/Object;
    sub-int v3, v0, p0

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    move/from16 v5, p2

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v3, p0

    .line 520
    .local v3, "end":I
    add-int/lit8 v6, p0, 0x1

    .local v6, "i":I
    if-gt v6, v3, :cond_1

    .line 521
    :goto_0
    if-nez v2, :cond_0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v7

    check-cast v2, Ljava/util/List;

    .line 522
    :cond_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 520
    if-eq v6, v3, :cond_1

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 525
    .end local v6    # "i":I
    :cond_1
    move-object/from16 v6, p3

    .local v6, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 795
    .local v7, "$i$f$fastForEach":I
    const/4 v8, 0x0

    .local v8, "index$iv":I
    move-object v9, v6

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    :goto_1
    if-ge v8, v9, :cond_5

    .line 796
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 797
    .local v10, "item$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .local v11, "pageIndex":I
    const/4 v12, 0x0

    .line 526
    .local v12, "$i$a$-fastForEach-PagerMeasureKt$createPagesAfterList$1":I
    add-int/lit8 v13, v3, 0x1

    const/4 v14, 0x0

    if-gt v13, v11, :cond_2

    if-ge v11, v0, :cond_2

    move v14, v4

    :cond_2
    if-eqz v14, :cond_4

    .line 527
    if-nez v2, :cond_3

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v13

    check-cast v2, Ljava/util/List;

    .line 528
    :cond_3
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v1, v13}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 530
    :cond_4
    nop

    .line 797
    .end local v11    # "pageIndex":I
    .end local v12    # "$i$a$-fastForEach-PagerMeasureKt$createPagesAfterList$1":I
    nop

    .line 795
    .end local v10    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 799
    .end local v8    # "index$iv":I
    :cond_5
    nop

    .line 532
    .end local v6    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastForEach":I
    if-nez v2, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_2

    :cond_6
    move-object v4, v2

    :goto_2
    return-object v4
.end method

.method private static final createPagesBeforeList(IILjava/util/List;Lkotlin/jvm/functions/Function1;)Ljava/util/List;
    .locals 10
    .param p0, "currentFirstPage"    # I
    .param p1, "beyondViewportPageCount"    # I
    .param p2, "pinnedPages"    # Ljava/util/List;
    .param p3, "getAndMeasure"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/pager/MeasuredPage;",
            ">;"
        }
    .end annotation

    .line 541
    const/4 v0, 0x0

    .line 543
    .local v0, "list":Ljava/lang/Object;
    const/4 v1, 0x0

    sub-int v2, p0, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 545
    .local v1, "start":I
    add-int/lit8 v2, p0, -0x1

    .local v2, "i":I
    if-gt v1, v2, :cond_1

    .line 546
    :goto_0
    if-nez v0, :cond_0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 547
    :cond_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p3, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    if-eq v2, v1, :cond_1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 550
    .end local v2    # "i":I
    :cond_1
    move-object v2, p2

    .local v2, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v3, 0x0

    .line 800
    .local v3, "$i$f$fastForEach":I
    const/4 v4, 0x0

    .local v4, "index$iv":I
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    :goto_1
    if-ge v4, v5, :cond_4

    .line 801
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 802
    .local v6, "item$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .local v7, "pageIndex":I
    const/4 v8, 0x0

    .line 551
    .local v8, "$i$a$-fastForEach-PagerMeasureKt$createPagesBeforeList$1":I
    if-ge v7, v1, :cond_3

    .line 552
    if-nez v0, :cond_2

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v9

    check-cast v0, Ljava/util/List;

    .line 553
    :cond_2
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {p3, v9}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 555
    :cond_3
    nop

    .line 802
    .end local v7    # "pageIndex":I
    .end local v8    # "$i$a$-fastForEach-PagerMeasureKt$createPagesBeforeList$1":I
    nop

    .line 800
    .end local v6    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 804
    .end local v4    # "index$iv":I
    :cond_4
    nop

    .line 557
    .end local v2    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v3    # "$i$f$fastForEach":I
    if-nez v0, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_2

    :cond_5
    move-object v2, v0

    :goto_2
    return-object v2
.end method

.method private static final debugLog(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .param p0, "generateMsg"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 716
    .local v0, "$i$f$debugLog":I
    nop

    .line 719
    return-void
.end method

.method private static final getAndMeasure-G5IdpRk(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;
    .locals 16
    .param p0, "$this$getAndMeasure_u2dG5IdpRk"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;
    .param p1, "index"    # I
    .param p2, "childConstraints"    # J
    .param p4, "pagerItemProvider"    # Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;
    .param p5, "visualPageOffset"    # J
    .param p7, "orientation"    # Landroidx/compose/foundation/gestures/Orientation;
    .param p8, "horizontalAlignment"    # Landroidx/compose/ui/Alignment$Horizontal;
    .param p9, "verticalAlignment"    # Landroidx/compose/ui/Alignment$Vertical;
    .param p10, "layoutDirection"    # Landroidx/compose/ui/unit/LayoutDirection;
    .param p11, "reverseLayout"    # Z
    .param p12, "pageAvailableSize"    # I
    .param p13, "placeablesCache"    # Landroidx/collection/MutableIntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;",
            "IJ",
            "Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;",
            "J",
            "Landroidx/compose/foundation/gestures/Orientation;",
            "Landroidx/compose/ui/Alignment$Horizontal;",
            "Landroidx/compose/ui/Alignment$Vertical;",
            "Landroidx/compose/ui/unit/LayoutDirection;",
            "ZI",
            "Landroidx/collection/MutableIntObjectMap<",
            "Ljava/util/List<",
            "Landroidx/compose/ui/layout/Placeable;",
            ">;>;)",
            "Landroidx/compose/foundation/pager/MeasuredPage;"
        }
    .end annotation

    .line 599
    move/from16 v1, p1

    move-object/from16 v13, p13

    move-object/from16 v14, p4

    invoke-virtual {v14, v1}, Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;->getKey(I)Ljava/lang/Object;

    move-result-object v6

    .line 600
    .local v6, "key":Ljava/lang/Object;
    invoke-virtual {v13, v1}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/util/List;

    .line 602
    .local v15, "cachedPlaceables":Ljava/util/List;
    if-eqz v15, :cond_0

    .line 603
    move-wide/from16 v9, p2

    move-object v3, v15

    goto :goto_1

    .line 605
    :cond_0
    invoke-interface/range {p0 .. p1}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->compose(I)Ljava/util/List;

    move-result-object v0

    .line 606
    .local v0, "measurables":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    .line 817
    move v5, v4

    .local v5, "i":I
    const/4 v7, 0x0

    .line 606
    .local v7, "$i$a$-List-PagerMeasureKt$getAndMeasure$placeable$1":I
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/compose/ui/layout/Measurable;

    move-wide/from16 v9, p2

    invoke-interface {v8, v9, v10}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v5

    .end local v5    # "i":I
    .end local v7    # "$i$a$-List-PagerMeasureKt$getAndMeasure$placeable$1":I
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move-wide/from16 v9, p2

    check-cast v3, Ljava/util/List;

    .line 607
    move-object v2, v3

    .line 817
    .local v2, "it":Ljava/util/List;
    const/4 v4, 0x0

    .line 607
    .local v4, "$i$a$-also-PagerMeasureKt$getAndMeasure$placeable$2":I
    invoke-virtual {v13, v1, v2}, Landroidx/collection/MutableIntObjectMap;->set(ILjava/lang/Object;)V

    .line 602
    .end local v0    # "measurables":Ljava/util/List;
    .end local v2    # "it":Ljava/util/List;
    .end local v4    # "$i$a$-also-PagerMeasureKt$getAndMeasure$placeable$2":I
    :goto_1
    nop

    .line 601
    nop

    .line 610
    .local v3, "placeable":Ljava/util/List;
    new-instance v0, Landroidx/compose/foundation/pager/MeasuredPage;

    .line 611
    nop

    .line 618
    nop

    .line 612
    nop

    .line 613
    nop

    .line 620
    nop

    .line 619
    nop

    .line 614
    nop

    .line 615
    nop

    .line 616
    nop

    .line 617
    nop

    .line 610
    const/4 v12, 0x0

    move-wide/from16 v4, p5

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    move/from16 v2, p12

    invoke-direct/range {v0 .. v12}, Landroidx/compose/foundation/pager/MeasuredPage;-><init>(IILjava/util/List;JLjava/lang/Object;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public static final measurePager-BiYVr7A(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;ILandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;IIIIIIJLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/Alignment$Horizontal;ZJIILjava/util/List;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function3;Landroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/PagerMeasureResult;
    .locals 51
    .param p0, "$this$measurePager_u2dBiYVr7A"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;
    .param p1, "pageCount"    # I
    .param p2, "pagerItemProvider"    # Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;
    .param p3, "mainAxisAvailableSize"    # I
    .param p4, "beforeContentPadding"    # I
    .param p5, "afterContentPadding"    # I
    .param p6, "spaceBetweenPages"    # I
    .param p7, "currentPage"    # I
    .param p8, "currentPageOffset"    # I
    .param p9, "constraints"    # J
    .param p11, "orientation"    # Landroidx/compose/foundation/gestures/Orientation;
    .param p12, "verticalAlignment"    # Landroidx/compose/ui/Alignment$Vertical;
    .param p13, "horizontalAlignment"    # Landroidx/compose/ui/Alignment$Horizontal;
    .param p14, "reverseLayout"    # Z
    .param p15, "visualPageOffset"    # J
    .param p17, "pageAvailableSize"    # I
    .param p18, "beyondViewportPageCount"    # I
    .param p19, "pinnedPages"    # Ljava/util/List;
    .param p20, "snapPosition"    # Landroidx/compose/foundation/gestures/snapping/SnapPosition;
    .param p21, "placementScopeInvalidator"    # Landroidx/compose/runtime/MutableState;
    .param p22, "coroutineScope"    # Lkotlinx/coroutines/CoroutineScope;
    .param p23, "layout"    # Lkotlin/jvm/functions/Function3;
    .param p24, "placeablesCache"    # Landroidx/collection/MutableIntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;",
            "I",
            "Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;",
            "IIIIIIJ",
            "Landroidx/compose/foundation/gestures/Orientation;",
            "Landroidx/compose/ui/Alignment$Vertical;",
            "Landroidx/compose/ui/Alignment$Horizontal;",
            "ZJII",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/foundation/gestures/snapping/SnapPosition;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/layout/Placeable$PlacementScope;",
            "Lkotlin/Unit;",
            ">;+",
            "Landroidx/compose/ui/layout/MeasureResult;",
            ">;",
            "Landroidx/collection/MutableIntObjectMap<",
            "Ljava/util/List<",
            "Landroidx/compose/ui/layout/Placeable;",
            ">;>;)",
            "Landroidx/compose/foundation/pager/PagerMeasureResult;"
        }
    .end annotation

    .line 69
    move/from16 v6, p1

    move/from16 v2, p4

    move-wide/from16 v7, p9

    move-object/from16 v0, p19

    move-object/from16 v1, p23

    const/4 v3, 0x0

    const/16 v23, 0x1

    if-ltz v2, :cond_0

    move/from16 v4, v23

    goto :goto_0

    :cond_0
    move v4, v3

    .local v4, "value$iv":Z
    :goto_0
    const/4 v5, 0x0

    .line 721
    .local v5, "$i$f$requirePrecondition":I
    if-nez v4, :cond_1

    .line 722
    const/4 v9, 0x0

    .line 69
    .local v9, "$i$a$-requirePrecondition-PagerMeasureKt$measurePager$1":I
    nop

    .line 722
    .end local v9    # "$i$a$-requirePrecondition-PagerMeasureKt$measurePager$1":I
    const-string/jumbo v9, "negative beforeContentPadding"

    invoke-static {v9}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 724
    :cond_1
    nop

    .line 70
    .end local v4    # "value$iv":Z
    .end local v5    # "$i$f$requirePrecondition":I
    if-ltz p5, :cond_2

    move/from16 v4, v23

    goto :goto_1

    :cond_2
    move v4, v3

    .restart local v4    # "value$iv":Z
    :goto_1
    const/4 v5, 0x0

    .line 725
    .restart local v5    # "$i$f$requirePrecondition":I
    if-nez v4, :cond_3

    .line 726
    const/4 v9, 0x0

    .line 70
    .local v9, "$i$a$-requirePrecondition-PagerMeasureKt$measurePager$2":I
    nop

    .line 726
    .end local v9    # "$i$a$-requirePrecondition-PagerMeasureKt$measurePager$2":I
    const-string/jumbo v9, "negative afterContentPadding"

    invoke-static {v9}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 728
    :cond_3
    nop

    .line 71
    .end local v4    # "value$iv":Z
    .end local v5    # "$i$f$requirePrecondition":I
    add-int v4, p17, p6

    invoke-static {v4, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 73
    .local v4, "pageSizeWithSpacing":I
    move/from16 v5, p18

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v18

    .line 75
    .local v18, "coercedBeyondViewportPageCount":I
    const/4 v9, 0x0

    .line 729
    .local v9, "$i$f$debugLog":I
    nop

    .line 732
    nop

    .line 82
    .end local v9    # "$i$f$debugLog":I
    if-gtz v6, :cond_4

    .line 84
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v10

    .line 89
    neg-int v15, v2

    .line 90
    add-int v16, p3, p5

    .line 91
    invoke-static {v7, v8}, Landroidx/compose/ui/unit/Constraints;->getMinWidth-impl(J)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v7, v8}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v11, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v3, v9, v11}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Landroidx/compose/ui/layout/MeasureResult;

    .line 83
    new-instance v9, Landroidx/compose/foundation/pager/PagerMeasureResult;

    .line 84
    nop

    .line 85
    nop

    .line 86
    nop

    .line 87
    nop

    .line 88
    nop

    .line 89
    nop

    .line 90
    nop

    .line 94
    nop

    .line 95
    nop

    .line 92
    nop

    .line 97
    nop

    .line 98
    nop

    .line 93
    nop

    .line 96
    nop

    .line 99
    nop

    .line 91
    nop

    .line 100
    nop

    .line 83
    nop

    .line 101
    nop

    .line 83
    const/high16 v30, 0x60000

    const/16 v31, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move/from16 v13, p5

    move/from16 v12, p6

    move-object/from16 v14, p11

    move/from16 v11, p17

    move-object/from16 v24, p20

    move-object/from16 v29, p22

    invoke-direct/range {v9 .. v31}, Landroidx/compose/foundation/pager/PagerMeasureResult;-><init>(Ljava/util/List;IIILandroidx/compose/foundation/gestures/Orientation;IIZILandroidx/compose/foundation/pager/MeasuredPage;Landroidx/compose/foundation/pager/MeasuredPage;FIZLandroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/ui/layout/MeasureResult;ZLjava/util/List;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 82
    return-object v9

    .line 106
    :cond_4
    move-object/from16 v14, p11

    .line 108
    sget-object v9, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v14, v9, :cond_5

    .line 109
    invoke-static {v7, v8}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v9

    move/from16 v25, v9

    goto :goto_2

    .line 111
    :cond_5
    move/from16 v25, p17

    .line 106
    :goto_2
    nop

    .line 114
    sget-object v9, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-eq v14, v9, :cond_6

    .line 115
    invoke-static {v7, v8}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v9

    move/from16 v27, v9

    goto :goto_3

    .line 117
    :cond_6
    move/from16 v27, p17

    .line 106
    :goto_3
    const/16 v28, 0x5

    const/16 v29, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    invoke-static/range {v24 .. v29}, Landroidx/compose/ui/unit/ConstraintsKt;->Constraints$default(IIIIILjava/lang/Object;)J

    move-result-wide v11

    .line 105
    nop

    .line 121
    .local v11, "childConstraints":J
    const/4 v9, 0x0

    .local v9, "firstVisiblePage":I
    move/from16 v9, p7

    .line 122
    move/from16 v10, p8

    move/from16 v30, v9

    move/from16 v31, v10

    .line 126
    .end local v9    # "firstVisiblePage":I
    .local v30, "firstVisiblePage":I
    .local v31, "firstVisiblePageOffset":I
    :goto_4
    if-lez v30, :cond_7

    if-lez v31, :cond_7

    .line 127
    add-int/lit8 v30, v30, -0x1

    .line 128
    sub-int v31, v31, v4

    goto :goto_4

    .line 132
    :cond_7
    mul-int/lit8 v32, v31, -0x1

    .line 134
    .local v32, "firstVisiblePageScrollOffset":I
    move/from16 v9, v30

    .line 135
    .local v9, "currentFirstPage":I
    const/4 v10, 0x0

    .local v10, "currentFirstPageScrollOffset":I
    move/from16 v10, v32

    .line 136
    if-lt v9, v6, :cond_8

    .line 139
    add-int/lit8 v9, v6, -0x1

    .line 140
    const/4 v10, 0x0

    .line 143
    :cond_8
    const/4 v13, 0x0

    .line 733
    .local v13, "$i$f$debugLog":I
    nop

    .line 736
    nop

    .line 150
    .end local v13    # "$i$f$debugLog":I
    new-instance v13, Lkotlin/collections/ArrayDeque;

    invoke-direct {v13}, Lkotlin/collections/ArrayDeque;-><init>()V

    .line 153
    .local v13, "visiblePages":Lkotlin/collections/ArrayDeque;
    neg-int v15, v2

    if-gez p6, :cond_9

    move/from16 v16, p6

    goto :goto_5

    :cond_9
    move/from16 v16, v3

    :goto_5
    add-int v15, v15, v16

    .line 154
    .local v15, "minOffset":I
    move/from16 v24, p3

    .line 159
    .local v24, "maxOffset":I
    add-int/2addr v10, v15

    .line 162
    const/16 v16, 0x0

    .line 164
    .local v16, "maxCrossAxis":I
    const/16 v17, 0x0

    .line 737
    .local v17, "$i$f$debugLog":I
    nop

    .line 740
    move/from16 v25, v9

    .line 169
    .end local v9    # "currentFirstPage":I
    .end local v17    # "$i$f$debugLog":I
    .local v25, "currentFirstPage":I
    :goto_6
    if-gez v10, :cond_a

    if-lez v25, :cond_a

    .line 170
    move v9, v10

    .end local v10    # "currentFirstPageScrollOffset":I
    .local v9, "currentFirstPageScrollOffset":I
    add-int/lit8 v10, v25, -0x1

    .line 172
    .local v10, "previous":I
    nop

    .line 173
    nop

    .line 174
    nop

    .line 175
    nop

    .line 176
    nop

    .line 177
    nop

    .line 178
    nop

    .line 179
    nop

    .line 180
    invoke-interface/range {p0 .. p0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v19

    .line 181
    nop

    .line 182
    nop

    .line 183
    nop

    .line 172
    move-object/from16 v17, p13

    move/from16 v20, p14

    move/from16 v21, p17

    move-object/from16 v22, p24

    move/from16 v33, v9

    move-object v1, v13

    move/from16 v36, v15

    move/from16 v34, v16

    move/from16 v35, v18

    move-object/from16 v9, p0

    move-object/from16 v13, p2

    move-object/from16 v18, p12

    move-object/from16 v16, v14

    move-wide/from16 v14, p15

    .end local v9    # "currentFirstPageScrollOffset":I
    .end local v13    # "visiblePages":Lkotlin/collections/ArrayDeque;
    .end local v15    # "minOffset":I
    .end local v16    # "maxCrossAxis":I
    .end local v18    # "coercedBeyondViewportPageCount":I
    .local v1, "visiblePages":Lkotlin/collections/ArrayDeque;
    .local v33, "currentFirstPageScrollOffset":I
    .local v34, "maxCrossAxis":I
    .local v35, "coercedBeyondViewportPageCount":I
    .local v36, "minOffset":I
    invoke-static/range {v9 .. v22}, Landroidx/compose/foundation/pager/PagerMeasureKt;->getAndMeasure-G5IdpRk(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;

    move-result-object v19

    .line 171
    move-object/from16 v9, v19

    .line 186
    .local v9, "measuredPage":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v13, 0x0

    .line 741
    .local v13, "$i$f$debugLog":I
    nop

    .line 744
    nop

    .line 188
    .end local v13    # "$i$f$debugLog":I
    invoke-virtual {v1, v3, v9}, Lkotlin/collections/ArrayDeque;->add(ILjava/lang/Object;)V

    .line 189
    invoke-virtual {v9}, Landroidx/compose/foundation/pager/MeasuredPage;->getCrossAxisSize()I

    move-result v13

    move/from16 v14, v34

    .end local v34    # "maxCrossAxis":I
    .local v14, "maxCrossAxis":I
    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 190
    .end local v14    # "maxCrossAxis":I
    .restart local v16    # "maxCrossAxis":I
    move/from16 v13, v33

    .end local v33    # "currentFirstPageScrollOffset":I
    .local v13, "currentFirstPageScrollOffset":I
    add-int/2addr v13, v4

    .line 191
    move/from16 v25, v10

    move-object/from16 v14, p11

    move v10, v13

    move/from16 v18, v35

    move/from16 v15, v36

    move-object v13, v1

    move-object/from16 v1, p23

    .end local v9    # "measuredPage":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v10    # "previous":I
    goto :goto_6

    .line 169
    .end local v1    # "visiblePages":Lkotlin/collections/ArrayDeque;
    .end local v35    # "coercedBeyondViewportPageCount":I
    .end local v36    # "minOffset":I
    .local v10, "currentFirstPageScrollOffset":I
    .local v13, "visiblePages":Lkotlin/collections/ArrayDeque;
    .restart local v15    # "minOffset":I
    .restart local v18    # "coercedBeyondViewportPageCount":I
    :cond_a
    move-object v1, v13

    move/from16 v36, v15

    move/from16 v14, v16

    move/from16 v35, v18

    move v13, v10

    .line 194
    .end local v10    # "currentFirstPageScrollOffset":I
    .end local v15    # "minOffset":I
    .end local v16    # "maxCrossAxis":I
    .end local v18    # "coercedBeyondViewportPageCount":I
    .restart local v1    # "visiblePages":Lkotlin/collections/ArrayDeque;
    .local v13, "currentFirstPageScrollOffset":I
    .restart local v14    # "maxCrossAxis":I
    .restart local v35    # "coercedBeyondViewportPageCount":I
    .restart local v36    # "minOffset":I
    move/from16 v9, v36

    .end local v36    # "minOffset":I
    .local v9, "minOffset":I
    if-ge v13, v9, :cond_b

    .line 195
    move v10, v9

    .end local v13    # "currentFirstPageScrollOffset":I
    .restart local v10    # "currentFirstPageScrollOffset":I
    goto :goto_7

    .line 194
    .end local v10    # "currentFirstPageScrollOffset":I
    .restart local v13    # "currentFirstPageScrollOffset":I
    :cond_b
    move v10, v13

    .line 199
    .end local v13    # "currentFirstPageScrollOffset":I
    .restart local v10    # "currentFirstPageScrollOffset":I
    :goto_7
    sub-int/2addr v10, v9

    .line 201
    const/4 v13, 0x0

    .local v13, "index":I
    move/from16 v13, v25

    .line 202
    add-int v15, v24, p5

    invoke-static {v15, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v15

    .line 203
    .local v15, "maxMainAxis":I
    neg-int v3, v10

    .line 208
    .local v3, "currentMainAxisOffset":I
    const/16 v16, 0x0

    .line 211
    .local v16, "remeasureNeeded":Z
    const/16 v17, 0x0

    move/from16 v27, v4

    move/from16 v4, v17

    .line 213
    .local v4, "indexInVisibleItems":I
    .local v27, "pageSizeWithSpacing":I
    :goto_8
    invoke-virtual {v1}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v5

    if-ge v4, v5, :cond_d

    .line 214
    if-lt v3, v15, :cond_c

    .line 216
    invoke-virtual {v1, v4}, Lkotlin/collections/ArrayDeque;->remove(I)Ljava/lang/Object;

    .line 217
    const/4 v5, 0x1

    .end local v16    # "remeasureNeeded":Z
    .local v5, "remeasureNeeded":Z
    sget-object v16, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v16, v5

    goto :goto_9

    .line 219
    .end local v5    # "remeasureNeeded":Z
    .restart local v16    # "remeasureNeeded":Z
    :cond_c
    add-int/lit8 v13, v13, 0x1

    .line 220
    add-int v3, v3, v27

    .line 221
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "indexInVisibleItems":I
    .local v5, "indexInVisibleItems":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move v4, v5

    .end local v5    # "indexInVisibleItems":I
    .restart local v4    # "indexInVisibleItems":I
    :goto_9
    move/from16 v5, p18

    goto :goto_8

    .line 225
    :cond_d
    const/4 v5, 0x0

    .line 745
    .local v5, "$i$f$debugLog":I
    nop

    .line 748
    move v5, v10

    move v10, v13

    move/from16 v26, v16

    const/16 v28, 0x0

    move/from16 v16, v14

    .line 230
    .end local v13    # "index":I
    .end local v14    # "maxCrossAxis":I
    .local v5, "currentFirstPageScrollOffset":I
    .local v10, "index":I
    .local v16, "maxCrossAxis":I
    .local v26, "remeasureNeeded":Z
    :goto_a
    if-ge v10, v6, :cond_12

    .line 231
    if-lt v3, v15, :cond_f

    .line 232
    if-lez v3, :cond_f

    .line 233
    invoke-virtual {v1}, Lkotlin/collections/ArrayDeque;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_e

    goto :goto_b

    :cond_e
    move/from16 v29, v4

    move/from16 v33, v5

    move v5, v9

    move v9, v10

    move/from16 v34, v15

    move/from16 v4, v16

    goto/16 :goto_e

    .line 236
    :cond_f
    :goto_b
    nop

    .line 237
    nop

    .line 238
    nop

    .line 239
    nop

    .line 240
    nop

    .line 241
    nop

    .line 242
    nop

    .line 243
    nop

    .line 244
    invoke-interface/range {p0 .. p0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v19

    .line 245
    nop

    .line 246
    nop

    .line 247
    nop

    .line 236
    move-object/from16 v13, p2

    move-object/from16 v18, p12

    move-object/from16 v17, p13

    move/from16 v20, p14

    move/from16 v21, p17

    move-object/from16 v22, p24

    move/from16 v29, v4

    move/from16 v33, v5

    move v5, v9

    move/from16 v34, v15

    move/from16 v4, v16

    move-object/from16 v9, p0

    move-object/from16 v16, p11

    move-wide/from16 v14, p15

    .end local v9    # "minOffset":I
    .end local v15    # "maxMainAxis":I
    .end local v16    # "maxCrossAxis":I
    .local v4, "maxCrossAxis":I
    .local v5, "minOffset":I
    .local v29, "indexInVisibleItems":I
    .restart local v33    # "currentFirstPageScrollOffset":I
    .local v34, "maxMainAxis":I
    invoke-static/range {v9 .. v22}, Landroidx/compose/foundation/pager/PagerMeasureKt;->getAndMeasure-G5IdpRk(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;

    move-result-object v19

    .line 235
    move v9, v10

    .end local v10    # "index":I
    .local v9, "index":I
    move-object/from16 v10, v19

    .line 250
    .local v10, "measuredPage":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v13, 0x0

    .line 749
    .local v13, "$i$f$debugLog":I
    nop

    .line 752
    nop

    .line 253
    .end local v13    # "$i$f$debugLog":I
    nop

    .line 254
    add-int/lit8 v13, v6, -0x1

    if-ne v9, v13, :cond_10

    .line 255
    move/from16 v13, p17

    goto :goto_c

    .line 257
    :cond_10
    move/from16 v13, v27

    .line 253
    :goto_c
    add-int/2addr v3, v13

    .line 260
    if-gt v3, v5, :cond_11

    add-int/lit8 v13, v6, -0x1

    if-eq v9, v13, :cond_11

    .line 262
    add-int/lit8 v13, v9, 0x1

    .line 263
    .end local v25    # "currentFirstPage":I
    .local v13, "currentFirstPage":I
    sub-int v14, v33, v27

    .line 264
    .end local v33    # "currentFirstPageScrollOffset":I
    .local v14, "currentFirstPageScrollOffset":I
    const/4 v15, 0x1

    .end local v26    # "remeasureNeeded":Z
    .local v15, "remeasureNeeded":Z
    sget-object v16, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v25, v13

    move/from16 v26, v15

    move/from16 v16, v4

    goto :goto_d

    .line 266
    .end local v13    # "currentFirstPage":I
    .end local v14    # "currentFirstPageScrollOffset":I
    .end local v15    # "remeasureNeeded":Z
    .restart local v25    # "currentFirstPage":I
    .restart local v26    # "remeasureNeeded":Z
    .restart local v33    # "currentFirstPageScrollOffset":I
    :cond_11
    invoke-virtual {v10}, Landroidx/compose/foundation/pager/MeasuredPage;->getCrossAxisSize()I

    move-result v13

    invoke-static {v4, v13}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 267
    invoke-virtual {v1, v10}, Lkotlin/collections/ArrayDeque;->add(Ljava/lang/Object;)Z

    move-result v13

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move/from16 v14, v33

    move/from16 v16, v4

    .line 270
    .end local v4    # "maxCrossAxis":I
    .end local v33    # "currentFirstPageScrollOffset":I
    .restart local v14    # "currentFirstPageScrollOffset":I
    .restart local v16    # "maxCrossAxis":I
    :goto_d
    add-int/lit8 v10, v9, 0x1

    move v9, v5

    move v5, v14

    move/from16 v4, v29

    move/from16 v15, v34

    .end local v9    # "index":I
    .local v10, "index":I
    goto/16 :goto_a

    .line 230
    .end local v14    # "currentFirstPageScrollOffset":I
    .end local v29    # "indexInVisibleItems":I
    .end local v34    # "maxMainAxis":I
    .local v4, "indexInVisibleItems":I
    .local v5, "currentFirstPageScrollOffset":I
    .local v9, "minOffset":I
    .local v15, "maxMainAxis":I
    :cond_12
    move/from16 v29, v4

    move/from16 v33, v5

    move v5, v9

    move v9, v10

    move/from16 v34, v15

    move/from16 v4, v16

    .line 275
    .end local v10    # "index":I
    .end local v15    # "maxMainAxis":I
    .end local v16    # "maxCrossAxis":I
    .local v4, "maxCrossAxis":I
    .local v5, "minOffset":I
    .local v9, "index":I
    .restart local v29    # "indexInVisibleItems":I
    .restart local v33    # "currentFirstPageScrollOffset":I
    .restart local v34    # "maxMainAxis":I
    :goto_e
    move/from16 v10, v24

    .end local v24    # "maxOffset":I
    .local v10, "maxOffset":I
    if-ge v3, v10, :cond_14

    .line 276
    sub-int v24, v10, v3

    .line 277
    .local v24, "toScrollBack":I
    sub-int v13, v33, v24

    .line 278
    .end local v33    # "currentFirstPageScrollOffset":I
    .local v13, "currentFirstPageScrollOffset":I
    add-int v3, v3, v24

    move/from16 v16, v4

    move v4, v13

    .line 279
    .end local v13    # "currentFirstPageScrollOffset":I
    .local v4, "currentFirstPageScrollOffset":I
    .restart local v16    # "maxCrossAxis":I
    :goto_f
    if-ge v4, v2, :cond_13

    if-lez v25, :cond_13

    .line 280
    move v13, v10

    .end local v10    # "maxOffset":I
    .local v13, "maxOffset":I
    add-int/lit8 v10, v25, -0x1

    .line 282
    .local v10, "previousIndex":I
    nop

    .line 283
    nop

    .line 284
    nop

    .line 285
    nop

    .line 286
    nop

    .line 287
    nop

    .line 288
    nop

    .line 289
    nop

    .line 290
    invoke-interface/range {p0 .. p0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v19

    .line 291
    nop

    .line 292
    nop

    .line 293
    nop

    .line 282
    move-object/from16 v18, p12

    move-object/from16 v17, p13

    move/from16 v20, p14

    move-wide/from16 v14, p15

    move/from16 v21, p17

    move-object/from16 v22, p24

    move/from16 v37, v9

    move/from16 v36, v13

    move/from16 v2, v16

    move-object/from16 v9, p0

    move-object/from16 v13, p2

    move-object/from16 v16, p11

    .end local v9    # "index":I
    .end local v13    # "maxOffset":I
    .end local v16    # "maxCrossAxis":I
    .local v2, "maxCrossAxis":I
    .local v36, "maxOffset":I
    .local v37, "index":I
    invoke-static/range {v9 .. v22}, Landroidx/compose/foundation/pager/PagerMeasureKt;->getAndMeasure-G5IdpRk(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;

    move-result-object v19

    .line 281
    move-object/from16 v9, v19

    .line 295
    .local v9, "measuredPage":Landroidx/compose/foundation/pager/MeasuredPage;
    move/from16 v13, v28

    invoke-virtual {v1, v13, v9}, Lkotlin/collections/ArrayDeque;->add(ILjava/lang/Object;)V

    .line 296
    invoke-virtual {v9}, Landroidx/compose/foundation/pager/MeasuredPage;->getCrossAxisSize()I

    move-result v14

    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 297
    .end local v2    # "maxCrossAxis":I
    .restart local v16    # "maxCrossAxis":I
    add-int v4, v4, v27

    .line 298
    move/from16 v25, v10

    move/from16 v2, p4

    move/from16 v10, v36

    move/from16 v9, v37

    .end local v9    # "measuredPage":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v10    # "previousIndex":I
    goto :goto_f

    .line 279
    .end local v36    # "maxOffset":I
    .end local v37    # "index":I
    .local v9, "index":I
    .local v10, "maxOffset":I
    :cond_13
    move/from16 v37, v9

    move/from16 v36, v10

    move/from16 v2, v16

    move/from16 v13, v28

    .line 301
    .end local v9    # "index":I
    .end local v10    # "maxOffset":I
    .end local v16    # "maxCrossAxis":I
    .restart local v2    # "maxCrossAxis":I
    .restart local v36    # "maxOffset":I
    .restart local v37    # "index":I
    if-gez v4, :cond_15

    .line 302
    add-int/2addr v3, v4

    .line 303
    const/4 v4, 0x0

    goto :goto_10

    .line 275
    .end local v2    # "maxCrossAxis":I
    .end local v24    # "toScrollBack":I
    .end local v36    # "maxOffset":I
    .end local v37    # "index":I
    .local v4, "maxCrossAxis":I
    .restart local v9    # "index":I
    .restart local v10    # "maxOffset":I
    .restart local v33    # "currentFirstPageScrollOffset":I
    :cond_14
    move/from16 v37, v9

    move/from16 v36, v10

    move/from16 v13, v28

    .end local v9    # "index":I
    .end local v10    # "maxOffset":I
    .restart local v36    # "maxOffset":I
    .restart local v37    # "index":I
    move v2, v4

    move/from16 v4, v33

    .line 308
    .end local v33    # "currentFirstPageScrollOffset":I
    .restart local v2    # "maxCrossAxis":I
    .local v4, "currentFirstPageScrollOffset":I
    :cond_15
    :goto_10
    if-ltz v4, :cond_16

    move/from16 v28, v23

    goto :goto_11

    :cond_16
    move/from16 v28, v13

    .local v28, "value$iv":Z
    :goto_11
    const/4 v9, 0x0

    .line 753
    .local v9, "$i$f$requirePrecondition":I
    if-nez v28, :cond_17

    .line 754
    const/4 v10, 0x0

    .line 309
    .local v10, "$i$a$-requirePrecondition-PagerMeasureKt$measurePager$10":I
    nop

    .line 754
    .end local v10    # "$i$a$-requirePrecondition-PagerMeasureKt$measurePager$10":I
    const-string/jumbo v10, "invalid currentFirstPageScrollOffset"

    invoke-static {v10}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 756
    :cond_17
    nop

    .line 311
    .end local v9    # "$i$f$requirePrecondition":I
    .end local v28    # "value$iv":Z
    neg-int v9, v4

    .line 313
    .local v9, "visiblePagesScrollOffset":I
    invoke-virtual {v1}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/compose/foundation/pager/MeasuredPage;

    .line 317
    .local v10, "firstPage":Landroidx/compose/foundation/pager/MeasuredPage;
    if-gtz p4, :cond_19

    if-gez p6, :cond_18

    goto :goto_12

    :cond_18
    move/from16 v22, v2

    move/from16 v24, v4

    move-object v2, v10

    goto :goto_16

    .line 318
    :cond_19
    :goto_12
    const/4 v14, 0x0

    .local v14, "i":I
    move-object v15, v1

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    :goto_13
    if-ge v14, v15, :cond_1d

    .line 319
    move/from16 v16, v27

    .line 320
    .local v16, "size":I
    nop

    .line 321
    if-eqz v4, :cond_1b

    .line 322
    move/from16 v13, v16

    .end local v16    # "size":I
    .local v13, "size":I
    if-gt v13, v4, :cond_1a

    .line 323
    move-object/from16 v16, v1

    check-cast v16, Ljava/util/List;

    move/from16 v22, v2

    .end local v2    # "maxCrossAxis":I
    .local v22, "maxCrossAxis":I
    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    if-eq v14, v2, :cond_1c

    .line 325
    sub-int/2addr v4, v13

    .line 326
    add-int/lit8 v2, v14, 0x1

    invoke-virtual {v1, v2}, Lkotlin/collections/ArrayDeque;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroidx/compose/foundation/pager/MeasuredPage;

    .line 318
    .end local v13    # "size":I
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v22

    const/4 v13, 0x0

    goto :goto_13

    .line 322
    .end local v22    # "maxCrossAxis":I
    .restart local v2    # "maxCrossAxis":I
    .restart local v13    # "size":I
    :cond_1a
    move/from16 v22, v2

    .end local v2    # "maxCrossAxis":I
    .restart local v22    # "maxCrossAxis":I
    goto :goto_14

    .line 321
    .end local v13    # "size":I
    .end local v22    # "maxCrossAxis":I
    .restart local v2    # "maxCrossAxis":I
    .restart local v16    # "size":I
    :cond_1b
    move/from16 v22, v2

    move/from16 v13, v16

    .line 328
    .end local v2    # "maxCrossAxis":I
    .end local v16    # "size":I
    .restart local v13    # "size":I
    .restart local v22    # "maxCrossAxis":I
    :cond_1c
    :goto_14
    goto :goto_15

    .line 318
    .end local v13    # "size":I
    .end local v22    # "maxCrossAxis":I
    .restart local v2    # "maxCrossAxis":I
    :cond_1d
    move/from16 v22, v2

    .line 336
    .end local v2    # "maxCrossAxis":I
    .end local v14    # "i":I
    .restart local v22    # "maxCrossAxis":I
    :goto_15
    move/from16 v24, v4

    move-object v2, v10

    .end local v4    # "currentFirstPageScrollOffset":I
    .end local v10    # "firstPage":Landroidx/compose/foundation/pager/MeasuredPage;
    .local v2, "firstPage":Landroidx/compose/foundation/pager/MeasuredPage;
    .local v24, "currentFirstPageScrollOffset":I
    :goto_16
    nop

    .line 337
    nop

    .line 338
    nop

    .line 335
    move/from16 v17, v9

    .end local v9    # "visiblePagesScrollOffset":I
    .local v17, "visiblePagesScrollOffset":I
    new-instance v9, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda1;

    move/from16 v4, v25

    move-object/from16 v25, v1

    move v1, v4

    move-object/from16 v10, p0

    move-object/from16 v13, p2

    move-object/from16 v16, p11

    move-object/from16 v18, p12

    move/from16 v19, p14

    move-wide/from16 v14, p15

    move/from16 v20, p17

    move-object/from16 v21, p24

    move/from16 v4, v17

    const/16 v28, 0x0

    move-object/from16 v17, p13

    .end local v17    # "visiblePagesScrollOffset":I
    .local v1, "currentFirstPage":I
    .local v4, "visiblePagesScrollOffset":I
    .local v25, "visiblePages":Lkotlin/collections/ArrayDeque;
    invoke-direct/range {v9 .. v21}, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;JLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;ZILandroidx/collection/MutableIntObjectMap;)V

    move-object v10, v9

    move/from16 v9, v35

    .end local v35    # "coercedBeyondViewportPageCount":I
    .local v9, "coercedBeyondViewportPageCount":I
    invoke-static {v1, v9, v0, v10}, Landroidx/compose/foundation/pager/PagerMeasureKt;->createPagesBeforeList(IILjava/util/List;Lkotlin/jvm/functions/Function1;)Ljava/util/List;

    move-result-object v10

    .line 334
    move-object/from16 v33, v10

    .line 356
    .local v33, "extraPagesBefore":Ljava/util/List;
    nop

    .local v10, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v13, 0x0

    .line 757
    .local v13, "$i$f$fastForEach":I
    const/4 v14, 0x0

    .local v14, "index$iv":I
    move-object v15, v10

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    move/from16 v35, v1

    move v1, v14

    move/from16 v14, v22

    .end local v22    # "maxCrossAxis":I
    .local v1, "index$iv":I
    .local v14, "maxCrossAxis":I
    .local v35, "currentFirstPage":I
    :goto_17
    if-ge v1, v15, :cond_1e

    .line 758
    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    .line 759
    .local v16, "item$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v17, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/16 v18, 0x0

    .line 356
    .local v18, "$i$a$-fastForEach-PagerMeasureKt$measurePager$11":I
    move/from16 v19, v1

    .end local v1    # "index$iv":I
    .local v19, "index$iv":I
    invoke-virtual/range {v17 .. v17}, Landroidx/compose/foundation/pager/MeasuredPage;->getCrossAxisSize()I

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 759
    .end local v17    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v18    # "$i$a$-fastForEach-PagerMeasureKt$measurePager$11":I
    nop

    .line 757
    .end local v16    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v1, v19, 0x1

    .end local v19    # "index$iv":I
    .restart local v1    # "index$iv":I
    goto :goto_17

    :cond_1e
    move/from16 v19, v1

    .line 761
    .end local v1    # "index$iv":I
    nop

    .line 361
    .end local v10    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v13    # "$i$f$fastForEach":I
    invoke-virtual/range {v25 .. v25}, Lkotlin/collections/ArrayDeque;->last()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/foundation/pager/MeasuredPage;

    invoke-virtual {v1}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v1

    .line 362
    nop

    .line 363
    nop

    .line 364
    nop

    .line 360
    move/from16 v18, v9

    .end local v9    # "coercedBeyondViewportPageCount":I
    .local v18, "coercedBeyondViewportPageCount":I
    new-instance v9, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda2;

    move-object/from16 v10, p0

    move-object/from16 v13, p2

    move-object/from16 v16, p11

    move-object/from16 v17, p13

    move/from16 v19, p14

    move/from16 v20, p17

    move-object/from16 v21, p24

    move/from16 v38, v3

    move/from16 v22, v14

    move/from16 v3, v18

    move-object/from16 v18, p12

    move-wide/from16 v14, p15

    .end local v14    # "maxCrossAxis":I
    .end local v18    # "coercedBeyondViewportPageCount":I
    .local v3, "coercedBeyondViewportPageCount":I
    .restart local v22    # "maxCrossAxis":I
    .local v38, "currentMainAxisOffset":I
    invoke-direct/range {v9 .. v21}, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;JLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;ZILandroidx/collection/MutableIntObjectMap;)V

    move-wide/from16 v39, v11

    move-object/from16 v14, v16

    .end local v11    # "childConstraints":J
    .local v39, "childConstraints":J
    invoke-static {v1, v6, v3, v0, v9}, Landroidx/compose/foundation/pager/PagerMeasureKt;->createPagesAfterList(IIILjava/util/List;Lkotlin/jvm/functions/Function1;)Ljava/util/List;

    move-result-object v12

    .line 359
    nop

    .line 382
    .local v12, "extraPagesAfter":Ljava/util/List;
    move-object v1, v12

    .local v1, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v9, 0x0

    .line 762
    .local v9, "$i$f$fastForEach":I
    const/4 v10, 0x0

    .local v10, "index$iv":I
    move-object v11, v1

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->size()I

    move-result v11

    move/from16 v13, v22

    .end local v22    # "maxCrossAxis":I
    .local v13, "maxCrossAxis":I
    :goto_18
    if-ge v10, v11, :cond_1f

    .line 763
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    .line 764
    .local v15, "item$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v16, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/16 v17, 0x0

    .line 382
    .local v17, "$i$a$-fastForEach-PagerMeasureKt$measurePager$12":I
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/foundation/pager/MeasuredPage;->getCrossAxisSize()I

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 764
    .end local v16    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v17    # "$i$a$-fastForEach-PagerMeasureKt$measurePager$12":I
    nop

    .line 762
    .end local v15    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p19

    goto :goto_18

    .line 766
    .end local v10    # "index$iv":I
    :cond_1f
    nop

    .line 385
    .end local v1    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v9    # "$i$f$fastForEach":I
    invoke-virtual/range {v25 .. v25}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 386
    invoke-interface/range {v33 .. v33}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 387
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    move/from16 v0, v23

    goto :goto_19

    :cond_20
    move/from16 v0, v28

    .line 384
    :goto_19
    move/from16 v41, v0

    .line 390
    .local v41, "noExtraPages":Z
    nop

    .line 391
    sget-object v0, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v14, v0, :cond_21

    move v0, v13

    goto :goto_1a

    :cond_21
    move/from16 v0, v38

    .line 390
    :goto_1a
    invoke-static {v7, v8, v0}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainWidth-K40F9xA(JI)I

    move-result v0

    .line 389
    nop

    .line 395
    .local v0, "layoutWidth":I
    nop

    .line 396
    sget-object v1, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v14, v1, :cond_22

    move/from16 v1, v38

    goto :goto_1b

    :cond_22
    move v1, v13

    .line 395
    :goto_1b
    invoke-static {v7, v8, v1}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainHeight-K40F9xA(JI)I

    move-result v1

    .line 394
    nop

    .line 400
    .local v1, "layoutHeight":I
    nop

    .line 401
    move-object/from16 v10, v25

    check-cast v10, Ljava/util/List;

    .line 402
    nop

    .line 403
    nop

    .line 404
    nop

    .line 405
    nop

    .line 406
    nop

    .line 407
    nop

    .line 408
    nop

    .line 409
    nop

    .line 410
    nop

    .line 411
    move-object/from16 v20, p0

    check-cast v20, Landroidx/compose/ui/unit/Density;

    .line 413
    nop

    .line 412
    nop

    .line 400
    move-object/from16 v9, p0

    move/from16 v21, p6

    move/from16 v19, p14

    move/from16 v22, p17

    move/from16 v17, v4

    move-object/from16 v18, v14

    move-object/from16 v11, v33

    move/from16 v16, v36

    move/from16 v15, v38

    move v14, v1

    move/from16 v33, v13

    move v13, v0

    .end local v0    # "layoutWidth":I
    .end local v1    # "layoutHeight":I
    .end local v4    # "visiblePagesScrollOffset":I
    .end local v36    # "maxOffset":I
    .end local v38    # "currentMainAxisOffset":I
    .local v11, "extraPagesBefore":Ljava/util/List;
    .local v13, "layoutWidth":I
    .local v14, "layoutHeight":I
    .local v15, "currentMainAxisOffset":I
    .local v16, "maxOffset":I
    .local v17, "visiblePagesScrollOffset":I
    .local v33, "maxCrossAxis":I
    invoke-static/range {v9 .. v22}, Landroidx/compose/foundation/pager/PagerMeasureKt;->calculatePagesOffsets(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIIILandroidx/compose/foundation/gestures/Orientation;ZLandroidx/compose/ui/unit/Density;II)Ljava/util/List;

    move-result-object v0

    .line 399
    move-object/from16 v38, v11

    move-object/from16 v42, v12

    move/from16 v43, v13

    move/from16 v44, v14

    move v10, v15

    move/from16 v9, v16

    move/from16 v36, v17

    .end local v11    # "extraPagesBefore":Ljava/util/List;
    .end local v12    # "extraPagesAfter":Ljava/util/List;
    .end local v13    # "layoutWidth":I
    .end local v14    # "layoutHeight":I
    .end local v15    # "currentMainAxisOffset":I
    .end local v16    # "maxOffset":I
    .end local v17    # "visiblePagesScrollOffset":I
    .local v9, "maxOffset":I
    .local v10, "currentMainAxisOffset":I
    .local v36, "visiblePagesScrollOffset":I
    .local v38, "extraPagesBefore":Ljava/util/List;
    .local v42, "extraPagesAfter":Ljava/util/List;
    .local v43, "layoutWidth":I
    .local v44, "layoutHeight":I
    move-object v11, v0

    .line 417
    .local v11, "positionedPages":Ljava/util/List;
    if-eqz v41, :cond_23

    move-object v1, v11

    goto/16 :goto_1f

    .line 419
    :cond_23
    move-object v0, v11

    .local v0, "$this$fastFilter$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 767
    .local v1, "$i$f$fastFilter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    invoke-direct {v4, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 768
    .local v4, "target$iv":Ljava/util/ArrayList;
    move-object v12, v0

    .local v12, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v13, 0x0

    .line 769
    .local v13, "$i$f$fastForEach":I
    const/4 v14, 0x0

    .local v14, "index$iv$iv":I
    move-object v15, v12

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    :goto_1c
    if-ge v14, v15, :cond_26

    .line 770
    invoke-interface {v12, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    .line 771
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    .local v17, "it$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 768
    .local v18, "$i$a$-fastForEach-ListUtilsKt$fastFilter$1$iv":I
    move-object/from16 v19, v17

    check-cast v19, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v19, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/16 v20, 0x0

    .line 420
    .local v20, "$i$a$-fastFilter-PagerMeasureKt$measurePager$visiblePagesInfo$1":I
    move-object/from16 v21, v0

    .end local v0    # "$this$fastFilter$iv":Ljava/util/List;
    .local v21, "$this$fastFilter$iv":Ljava/util/List;
    invoke-virtual/range {v19 .. v19}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v0

    invoke-virtual/range {v25 .. v25}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Landroidx/compose/foundation/pager/MeasuredPage;

    move/from16 v45, v1

    .end local v1    # "$i$f$fastFilter":I
    .local v45, "$i$f$fastFilter":I
    invoke-virtual/range {v22 .. v22}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v1

    if-lt v0, v1, :cond_24

    .line 421
    invoke-virtual/range {v19 .. v19}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v0

    invoke-virtual/range {v25 .. v25}, Lkotlin/collections/ArrayDeque;->last()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/foundation/pager/MeasuredPage;

    invoke-virtual {v1}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v1

    if-gt v0, v1, :cond_24

    move/from16 v0, v23

    goto :goto_1d

    :cond_24
    move/from16 v0, v28

    .line 768
    .end local v19    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v20    # "$i$a$-fastFilter-PagerMeasureKt$measurePager$visiblePagesInfo$1":I
    :goto_1d
    if-eqz v0, :cond_25

    move-object v0, v4

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v1, v17

    .end local v17    # "it$iv":Ljava/lang/Object;
    .local v1, "it$iv":Ljava/lang/Object;
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .end local v1    # "it$iv":Ljava/lang/Object;
    .restart local v17    # "it$iv":Ljava/lang/Object;
    :cond_25
    move-object/from16 v1, v17

    .line 771
    .end local v17    # "it$iv":Ljava/lang/Object;
    .end local v18    # "$i$a$-fastForEach-ListUtilsKt$fastFilter$1$iv":I
    :goto_1e
    nop

    .line 769
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v21

    move/from16 v1, v45

    goto :goto_1c

    .end local v21    # "$this$fastFilter$iv":Ljava/util/List;
    .end local v45    # "$i$f$fastFilter":I
    .restart local v0    # "$this$fastFilter$iv":Ljava/util/List;
    .local v1, "$i$f$fastFilter":I
    :cond_26
    move-object/from16 v21, v0

    move/from16 v45, v1

    .line 773
    .end local v0    # "$this$fastFilter$iv":Ljava/util/List;
    .end local v1    # "$i$f$fastFilter":I
    .end local v14    # "index$iv$iv":I
    .restart local v21    # "$this$fastFilter$iv":Ljava/util/List;
    .restart local v45    # "$i$f$fastFilter":I
    nop

    .line 774
    .end local v12    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v13    # "$i$f$fastForEach":I
    move-object v0, v4

    check-cast v0, Ljava/util/List;

    move-object v1, v0

    .line 417
    .end local v4    # "target$iv":Ljava/util/ArrayList;
    .end local v21    # "$this$fastFilter$iv":Ljava/util/List;
    .end local v45    # "$i$f$fastFilter":I
    :goto_1f
    nop

    .line 416
    nop

    .line 425
    .local v1, "visiblePagesInfo":Ljava/util/List;
    invoke-interface/range {v38 .. v38}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    move-object/from16 v46, v1

    goto :goto_23

    .line 426
    :cond_27
    move-object v0, v11

    .restart local v0    # "$this$fastFilter$iv":Ljava/util/List;
    const/4 v4, 0x0

    .line 775
    .local v4, "$i$f$fastFilter":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 776
    .local v12, "target$iv":Ljava/util/ArrayList;
    move-object v13, v0

    .local v13, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v14, 0x0

    .line 777
    .local v14, "$i$f$fastForEach":I
    const/4 v15, 0x0

    .local v15, "index$iv$iv":I
    move-object/from16 v16, v13

    check-cast v16, Ljava/util/Collection;

    move-object/from16 v17, v0

    .end local v0    # "$this$fastFilter$iv":Ljava/util/List;
    .local v17, "$this$fastFilter$iv":Ljava/util/List;
    invoke-interface/range {v16 .. v16}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_20
    if-ge v15, v0, :cond_2a

    .line 778
    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    .line 779
    .restart local v16    # "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v16

    .local v18, "it$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 776
    .local v19, "$i$a$-fastForEach-ListUtilsKt$fastFilter$1$iv":I
    move-object/from16 v20, v18

    check-cast v20, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v20, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/16 v21, 0x0

    .line 426
    .local v21, "$i$a$-fastFilter-PagerMeasureKt$measurePager$positionedPagesBefore$1":I
    move/from16 v22, v0

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v0

    invoke-virtual/range {v25 .. v25}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object v45

    check-cast v45, Landroidx/compose/foundation/pager/MeasuredPage;

    move-object/from16 v46, v1

    .end local v1    # "visiblePagesInfo":Ljava/util/List;
    .local v46, "visiblePagesInfo":Ljava/util/List;
    invoke-virtual/range {v45 .. v45}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v1

    if-ge v0, v1, :cond_28

    move/from16 v0, v23

    goto :goto_21

    :cond_28
    move/from16 v0, v28

    .line 776
    .end local v20    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v21    # "$i$a$-fastFilter-PagerMeasureKt$measurePager$positionedPagesBefore$1":I
    :goto_21
    if-eqz v0, :cond_29

    move-object v0, v12

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v1, v18

    .end local v18    # "it$iv":Ljava/lang/Object;
    .local v1, "it$iv":Ljava/lang/Object;
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .end local v1    # "it$iv":Ljava/lang/Object;
    .restart local v18    # "it$iv":Ljava/lang/Object;
    :cond_29
    move-object/from16 v1, v18

    .line 779
    .end local v18    # "it$iv":Ljava/lang/Object;
    .end local v19    # "$i$a$-fastForEach-ListUtilsKt$fastFilter$1$iv":I
    :goto_22
    nop

    .line 777
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v22

    move-object/from16 v1, v46

    goto :goto_20

    .end local v46    # "visiblePagesInfo":Ljava/util/List;
    .local v1, "visiblePagesInfo":Ljava/util/List;
    :cond_2a
    move-object/from16 v46, v1

    .line 781
    .end local v1    # "visiblePagesInfo":Ljava/util/List;
    .end local v15    # "index$iv$iv":I
    .restart local v46    # "visiblePagesInfo":Ljava/util/List;
    nop

    .line 782
    .end local v13    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v14    # "$i$f$fastForEach":I
    move-object v0, v12

    check-cast v0, Ljava/util/List;

    .line 425
    .end local v4    # "$i$f$fastFilter":I
    .end local v12    # "target$iv":Ljava/util/ArrayList;
    .end local v17    # "$this$fastFilter$iv":Ljava/util/List;
    :goto_23
    nop

    .line 424
    move-object v12, v0

    .line 429
    .local v12, "positionedPagesBefore":Ljava/util/List;
    invoke-interface/range {v42 .. v42}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_27

    .line 430
    :cond_2b
    move-object v0, v11

    .restart local v0    # "$this$fastFilter$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 783
    .local v1, "$i$f$fastFilter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    invoke-direct {v4, v13}, Ljava/util/ArrayList;-><init>(I)V

    .line 784
    .local v4, "target$iv":Ljava/util/ArrayList;
    move-object v13, v0

    .restart local v13    # "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v14, 0x0

    .line 785
    .restart local v14    # "$i$f$fastForEach":I
    const/4 v15, 0x0

    .restart local v15    # "index$iv$iv":I
    move-object/from16 v16, v13

    check-cast v16, Ljava/util/Collection;

    move-object/from16 v17, v0

    .end local v0    # "$this$fastFilter$iv":Ljava/util/List;
    .restart local v17    # "$this$fastFilter$iv":Ljava/util/List;
    invoke-interface/range {v16 .. v16}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_24
    if-ge v15, v0, :cond_2e

    .line 786
    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    .line 787
    .restart local v16    # "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v16

    .restart local v18    # "it$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 784
    .restart local v19    # "$i$a$-fastForEach-ListUtilsKt$fastFilter$1$iv":I
    move-object/from16 v20, v18

    check-cast v20, Landroidx/compose/foundation/pager/MeasuredPage;

    .restart local v20    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/16 v21, 0x0

    .line 430
    .local v21, "$i$a$-fastFilter-PagerMeasureKt$measurePager$positionedPagesAfter$1":I
    move/from16 v22, v0

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v0

    invoke-virtual/range {v25 .. v25}, Lkotlin/collections/ArrayDeque;->last()Ljava/lang/Object;

    move-result-object v45

    check-cast v45, Landroidx/compose/foundation/pager/MeasuredPage;

    move/from16 v47, v1

    .end local v1    # "$i$f$fastFilter":I
    .local v47, "$i$f$fastFilter":I
    invoke-virtual/range {v45 .. v45}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v1

    if-le v0, v1, :cond_2c

    move/from16 v0, v23

    goto :goto_25

    :cond_2c
    move/from16 v0, v28

    .line 784
    .end local v20    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v21    # "$i$a$-fastFilter-PagerMeasureKt$measurePager$positionedPagesAfter$1":I
    :goto_25
    if-eqz v0, :cond_2d

    move-object v0, v4

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v1, v18

    .end local v18    # "it$iv":Ljava/lang/Object;
    .local v1, "it$iv":Ljava/lang/Object;
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .end local v1    # "it$iv":Ljava/lang/Object;
    .restart local v18    # "it$iv":Ljava/lang/Object;
    :cond_2d
    move-object/from16 v1, v18

    .line 787
    .end local v18    # "it$iv":Ljava/lang/Object;
    .end local v19    # "$i$a$-fastForEach-ListUtilsKt$fastFilter$1$iv":I
    :goto_26
    nop

    .line 785
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v22

    move/from16 v1, v47

    goto :goto_24

    .end local v47    # "$i$f$fastFilter":I
    .local v1, "$i$f$fastFilter":I
    :cond_2e
    move/from16 v47, v1

    .line 789
    .end local v1    # "$i$f$fastFilter":I
    .end local v15    # "index$iv$iv":I
    .restart local v47    # "$i$f$fastFilter":I
    nop

    .line 790
    .end local v13    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v14    # "$i$f$fastForEach":I
    move-object v0, v4

    check-cast v0, Ljava/util/List;

    .line 429
    .end local v4    # "target$iv":Ljava/util/ArrayList;
    .end local v17    # "$this$fastFilter$iv":Ljava/util/List;
    .end local v47    # "$i$f$fastFilter":I
    :goto_27
    nop

    .line 428
    move-object v13, v0

    .line 432
    .local v13, "positionedPagesAfter":Ljava/util/List;
    add-int v0, p3, p4

    add-int v0, v0, p5

    .line 436
    .local v0, "layoutSize":I
    nop

    .line 437
    nop

    .line 438
    nop

    .line 439
    nop

    .line 440
    nop

    .line 441
    nop

    .line 442
    nop

    .line 435
    move/from16 v4, p17

    move-object/from16 v14, p23

    move-object/from16 v19, v2

    move/from16 v18, v3

    move/from16 v45, v5

    move/from16 v15, v27

    move/from16 v47, v35

    move-object/from16 v1, v46

    move/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v5, p20

    move-object/from16 v35, v25

    move/from16 v46, v29

    .end local v2    # "firstPage":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v3    # "coercedBeyondViewportPageCount":I
    .end local v5    # "minOffset":I
    .end local v25    # "visiblePages":Lkotlin/collections/ArrayDeque;
    .end local v27    # "pageSizeWithSpacing":I
    .end local v29    # "indexInVisibleItems":I
    .local v1, "visiblePagesInfo":Ljava/util/List;
    .local v15, "pageSizeWithSpacing":I
    .local v18, "coercedBeyondViewportPageCount":I
    .local v19, "firstPage":Landroidx/compose/foundation/pager/MeasuredPage;
    .local v35, "visiblePages":Lkotlin/collections/ArrayDeque;
    .local v45, "minOffset":I
    .local v46, "indexInVisibleItems":I
    .local v47, "currentFirstPage":I
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/pager/PagerMeasureKt;->calculateNewCurrentPage(ILjava/util/List;IIILandroidx/compose/foundation/gestures/snapping/SnapPosition;I)Landroidx/compose/foundation/pager/MeasuredPage;

    move-result-object v20

    .line 434
    move-object/from16 v16, v1

    .line 446
    .end local v1    # "visiblePagesInfo":Ljava/util/List;
    .local v16, "visiblePagesInfo":Ljava/util/List;
    .local v20, "newCurrentPage":Landroidx/compose/foundation/pager/MeasuredPage;
    nop

    .line 447
    nop

    .line 448
    nop

    .line 449
    nop

    .line 450
    nop

    .line 451
    if-eqz v20, :cond_2f

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/foundation/pager/MeasuredPage;->getIndex()I

    move-result v3

    move v5, v3

    goto :goto_28

    :cond_2f
    move/from16 v5, v28

    .line 452
    :goto_28
    nop

    .line 446
    move/from16 v6, p1

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v2, p17

    move v1, v0

    move-object/from16 v0, p20

    .end local v0    # "layoutSize":I
    .local v1, "layoutSize":I
    invoke-interface/range {v0 .. v6}, Landroidx/compose/foundation/gestures/snapping/SnapPosition;->position(IIIIII)I

    move-result v5

    .line 445
    move v0, v1

    move v2, v3

    .line 455
    .end local v1    # "layoutSize":I
    .restart local v0    # "layoutSize":I
    .local v5, "snapOffset":I
    if-eqz v20, :cond_30

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/foundation/pager/MeasuredPage;->getOffset()I

    move-result v3

    goto :goto_29

    :cond_30
    move/from16 v3, v28

    .line 458
    .local v3, "currentPagePositionOffset":I
    :goto_29
    if-nez v15, :cond_31

    .line 459
    const/4 v1, 0x0

    move/from16 v48, v0

    move/from16 v21, v1

    goto :goto_2a

    .line 461
    :cond_31
    sub-int v1, v5, v3

    int-to-float v1, v1

    int-to-float v4, v15

    div-float/2addr v1, v4

    .line 462
    const/high16 v4, -0x41000000    # -0.5f

    move/from16 v48, v0

    .end local v0    # "layoutSize":I
    .local v48, "layoutSize":I
    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v1, v4, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    move/from16 v21, v1

    .line 458
    :goto_2a
    nop

    .line 457
    nop

    .line 465
    .local v21, "currentPageOffsetFraction":F
    const/4 v0, 0x0

    .line 791
    .local v0, "$i$f$debugLog":I
    nop

    .line 794
    nop

    .line 473
    .end local v0    # "$i$f$debugLog":I
    nop

    .line 474
    nop

    .line 476
    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v4, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda3;

    move/from16 v49, v3

    move-object/from16 v3, p21

    .end local v3    # "currentPagePositionOffset":I
    .local v49, "currentPagePositionOffset":I
    invoke-direct {v4, v3, v11}, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    invoke-interface {v14, v0, v1, v4}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Landroidx/compose/ui/layout/MeasureResult;

    .line 488
    move/from16 v27, v15

    .end local v15    # "pageSizeWithSpacing":I
    .restart local v27    # "pageSizeWithSpacing":I
    neg-int v15, v2

    .line 489
    move-object/from16 v1, v16

    .end local v16    # "visiblePagesInfo":Ljava/util/List;
    .local v1, "visiblePagesInfo":Ljava/util/List;
    add-int v16, v9, p5

    .line 497
    move/from16 v0, v37

    .end local v37    # "index":I
    .local v0, "index":I
    if-lt v0, v6, :cond_33

    if-le v10, v9, :cond_32

    goto :goto_2b

    :cond_32
    move/from16 v23, v28

    .line 501
    :cond_33
    :goto_2b
    nop

    .line 472
    move v4, v9

    .end local v9    # "maxOffset":I
    .local v4, "maxOffset":I
    new-instance v9, Landroidx/compose/foundation/pager/PagerMeasureResult;

    .line 490
    nop

    .line 493
    nop

    .line 494
    nop

    .line 495
    nop

    .line 492
    nop

    .line 488
    nop

    .line 489
    nop

    .line 491
    nop

    .line 496
    nop

    .line 473
    nop

    .line 498
    nop

    .line 499
    nop

    .line 474
    nop

    .line 497
    nop

    .line 500
    nop

    .line 476
    nop

    .line 501
    nop

    .line 502
    nop

    .line 503
    nop

    .line 504
    nop

    .line 472
    move-object/from16 v14, p11

    move/from16 v17, p14

    move-object/from16 v29, p22

    move/from16 v37, v10

    move-object/from16 v50, v11

    move-object/from16 v28, v13

    move/from16 v22, v24

    move/from16 v13, p5

    move/from16 v11, p17

    move-object/from16 v24, p20

    move-object v10, v1

    move/from16 v1, v27

    move-object/from16 v27, v12

    move/from16 v12, p6

    .end local v11    # "positionedPages":Ljava/util/List;
    .end local v12    # "positionedPagesBefore":Ljava/util/List;
    .end local v13    # "positionedPagesAfter":Ljava/util/List;
    .end local v24    # "currentFirstPageScrollOffset":I
    .local v1, "pageSizeWithSpacing":I
    .local v10, "visiblePagesInfo":Ljava/util/List;
    .local v22, "currentFirstPageScrollOffset":I
    .local v27, "positionedPagesBefore":Ljava/util/List;
    .local v28, "positionedPagesAfter":Ljava/util/List;
    .local v37, "currentMainAxisOffset":I
    .local v50, "positionedPages":Ljava/util/List;
    invoke-direct/range {v9 .. v29}, Landroidx/compose/foundation/pager/PagerMeasureResult;-><init>(Ljava/util/List;IIILandroidx/compose/foundation/gestures/Orientation;IIZILandroidx/compose/foundation/pager/MeasuredPage;Landroidx/compose/foundation/pager/MeasuredPage;FIZLandroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/ui/layout/MeasureResult;ZLjava/util/List;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v9
.end method

.method static final measurePager_BiYVr7A$lambda$10(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;JLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;ZILandroidx/collection/MutableIntObjectMap;I)Landroidx/compose/foundation/pager/MeasuredPage;
    .locals 14
    .param p0, "$this_measurePager"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;
    .param p1, "$childConstraints"    # J
    .param p3, "$pagerItemProvider"    # Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;
    .param p4, "$visualPageOffset"    # J
    .param p6, "$orientation"    # Landroidx/compose/foundation/gestures/Orientation;
    .param p7, "$horizontalAlignment"    # Landroidx/compose/ui/Alignment$Horizontal;
    .param p8, "$verticalAlignment"    # Landroidx/compose/ui/Alignment$Vertical;
    .param p9, "$reverseLayout"    # Z
    .param p10, "$pageAvailableSize"    # I
    .param p11, "$placeablesCache"    # Landroidx/collection/MutableIntObjectMap;
    .param p12, "it"    # I

    .line 340
    nop

    .line 341
    nop

    .line 342
    nop

    .line 343
    nop

    .line 344
    nop

    .line 345
    nop

    .line 346
    nop

    .line 347
    nop

    .line 348
    invoke-interface {p0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v10

    .line 349
    nop

    .line 350
    nop

    .line 351
    nop

    .line 340
    move-object v0, p0

    move-wide v2, p1

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move-object/from16 v13, p11

    move/from16 v1, p12

    invoke-static/range {v0 .. v13}, Landroidx/compose/foundation/pager/PagerMeasureKt;->getAndMeasure-G5IdpRk(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;

    move-result-object v10

    .line 352
    return-object v10
.end method

.method static final measurePager_BiYVr7A$lambda$12(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;JLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;ZILandroidx/collection/MutableIntObjectMap;I)Landroidx/compose/foundation/pager/MeasuredPage;
    .locals 14
    .param p0, "$this_measurePager"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;
    .param p1, "$childConstraints"    # J
    .param p3, "$pagerItemProvider"    # Landroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;
    .param p4, "$visualPageOffset"    # J
    .param p6, "$orientation"    # Landroidx/compose/foundation/gestures/Orientation;
    .param p7, "$horizontalAlignment"    # Landroidx/compose/ui/Alignment$Horizontal;
    .param p8, "$verticalAlignment"    # Landroidx/compose/ui/Alignment$Vertical;
    .param p9, "$reverseLayout"    # Z
    .param p10, "$pageAvailableSize"    # I
    .param p11, "$placeablesCache"    # Landroidx/collection/MutableIntObjectMap;
    .param p12, "it"    # I

    .line 366
    nop

    .line 367
    nop

    .line 368
    nop

    .line 369
    nop

    .line 370
    nop

    .line 371
    nop

    .line 372
    nop

    .line 373
    nop

    .line 374
    invoke-interface {p0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v10

    .line 375
    nop

    .line 376
    nop

    .line 377
    nop

    .line 366
    move-object v0, p0

    move-wide v2, p1

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move-object/from16 v13, p11

    move/from16 v1, p12

    invoke-static/range {v0 .. v13}, Landroidx/compose/foundation/pager/PagerMeasureKt;->getAndMeasure-G5IdpRk(Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;IJLandroidx/compose/foundation/pager/PagerLazyLayoutItemProvider;JLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/ui/unit/LayoutDirection;ZILandroidx/collection/MutableIntObjectMap;)Landroidx/compose/foundation/pager/MeasuredPage;

    move-result-object v10

    .line 378
    return-object v10
.end method

.method static final measurePager_BiYVr7A$lambda$20(Landroidx/compose/runtime/MutableState;Ljava/util/List;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 1
    .param p0, "$placementScopeInvalidator"    # Landroidx/compose/runtime/MutableState;
    .param p1, "$positionedPages"    # Ljava/util/List;
    .param p2, "$this$layout"    # Landroidx/compose/ui/layout/Placeable$PlacementScope;

    .line 482
    new-instance v0, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Landroidx/compose/foundation/pager/PagerMeasureKt$$ExternalSyntheticLambda4;-><init>(Ljava/util/List;)V

    invoke-virtual {p2, v0}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->withMotionFrameOfReferencePlacement(Lkotlin/jvm/functions/Function1;)V

    .line 486
    invoke-static {p0}, Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;->attachToScope-impl(Landroidx/compose/runtime/MutableState;)V

    .line 487
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final measurePager_BiYVr7A$lambda$20$lambda$19(Ljava/util/List;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 7
    .param p0, "$positionedPages"    # Ljava/util/List;
    .param p1, "$this$withMotionFrameOfReferencePlacement"    # Landroidx/compose/ui/layout/Placeable$PlacementScope;

    .line 483
    move-object v0, p0

    .local v0, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 841
    .local v1, "$i$f$fastForEach":I
    const/4 v2, 0x0

    .local v2, "index$iv":I
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_0

    .line 842
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 843
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Landroidx/compose/foundation/pager/MeasuredPage;

    .local v5, "it":Landroidx/compose/foundation/pager/MeasuredPage;
    const/4 v6, 0x0

    .line 483
    .local v6, "$i$a$-fastForEach-PagerMeasureKt$measurePager$14$1$1":I
    invoke-virtual {v5, p1}, Landroidx/compose/foundation/pager/MeasuredPage;->place(Landroidx/compose/ui/layout/Placeable$PlacementScope;)V

    .line 843
    .end local v5    # "it":Landroidx/compose/foundation/pager/MeasuredPage;
    .end local v6    # "$i$a$-fastForEach-PagerMeasureKt$measurePager$14$1$1":I
    nop

    .line 841
    .end local v4    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 845
    .end local v2    # "index$iv":I
    :cond_0
    nop

    .line 484
    .end local v0    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v1    # "$i$f$fastForEach":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final measurePager_BiYVr7A$lambda$3(Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 1
    .param p0, "$this$layout"    # Landroidx/compose/ui/layout/Placeable$PlacementScope;

    .line 91
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
