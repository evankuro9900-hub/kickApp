.class public final Landroidx/compose/foundation/lazy/LazyListMeasureKt;
.super Ljava/lang/Object;
.source "LazyListMeasure.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLazyListMeasure.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyListMeasure.kt\nandroidx/compose/foundation/lazy/LazyListMeasureKt\n+ 2 InlineClassHelper.kt\nandroidx/compose/foundation/internal/InlineClassHelperKt\n+ 3 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n*L\n1#1,682:1\n97#2,4:683\n97#2,4:687\n97#2,4:698\n51#2,4:752\n97#2,4:756\n109#2,5:760\n109#2,5:765\n54#3:691\n59#3:693\n54#3:712\n59#3:714\n85#4:692\n90#4:694\n85#4:713\n90#4:715\n26#5:695\n26#5:696\n26#5:697\n35#6,5:702\n35#6,5:707\n35#6,5:716\n118#6:721\n35#6,5:722\n119#6:727\n118#6:728\n35#6,5:729\n119#6:734\n118#6:735\n35#6,5:736\n119#6:741\n35#6,5:742\n53#6,5:747\n35#6,5:770\n35#6,5:775\n35#6,5:780\n35#6,5:785\n35#6,5:790\n*S KotlinDebug\n*F\n+ 1 LazyListMeasure.kt\nandroidx/compose/foundation/lazy/LazyListMeasureKt\n*L\n81#1:683,4\n82#1:687,4\n289#1:698,4\n608#1:752,4\n615#1:756,4\n626#1:760,5\n634#1:765,5\n107#1:691\n108#1:693\n390#1:712\n392#1:714\n107#1:692\n108#1:694\n390#1:713\n392#1:715\n142#1:695\n271#1:696\n272#1:697\n323#1:702,5\n339#1:707,5\n395#1:716,5\n510#1:721\n510#1:722,5\n510#1:727\n530#1:728\n530#1:729,5\n530#1:734\n531#1:735\n531#1:736,5\n531#1:741\n552#1:742,5\n579#1:747,5\n661#1:770,5\n668#1:775,5\n674#1:780,5\n436#1:785,5\n438#1:790,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0092\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010!\n\u0002\u0008\u000e\u001a\u009c\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u00182\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001a2\u0006\u0010\u001c\u001a\u00020\u00032\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u001e2\u0006\u0010\u001f\u001a\u00020\u00112\u0006\u0010 \u001a\u00020\u00112\u0008\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020(2\u0008\u0010)\u001a\u0004\u0018\u00010*2/\u0010+\u001a+\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0012\u0015\u0012\u0013\u0012\u0004\u0012\u00020.\u0012\u0004\u0012\u00020/0-\u00a2\u0006\u0002\u00080\u0012\u0004\u0012\u0002010,H\u0000\u00a2\u0006\u0004\u00082\u00103\u001a\\\u00104\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001e2\u000c\u00105\u001a\u0008\u0012\u0004\u0012\u00020\u001b062\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u00032\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u001e2\u0006\u00107\u001a\u00020\r2\u0006\u0010 \u001a\u00020\u00112\u0008\u00108\u001a\u0004\u0018\u00010\"H\u0002\u001a4\u00109\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001e2\u0006\u0010:\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u001c\u001a\u00020\u00032\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u001eH\u0002\u001a\u008c\u0001\u0010;\u001a\u0008\u0012\u0004\u0012\u00020\u001b062\u000c\u0010<\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001e2\u000c\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001e2\u000c\u0010>\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001e2\u0006\u0010?\u001a\u00020\u00032\u0006\u0010@\u001a\u00020\u00032\u0006\u0010A\u001a\u00020\u00032\u0006\u0010B\u001a\u00020\u00032\u0006\u0010C\u001a\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u0018H\u0002\u00a8\u0006D"
    }
    d2 = {
        "measureLazyList",
        "Landroidx/compose/foundation/lazy/LazyListMeasureResult;",
        "itemsCount",
        "",
        "measuredItemProvider",
        "Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;",
        "mainAxisAvailableSize",
        "beforeContentPadding",
        "afterContentPadding",
        "spaceBetweenItems",
        "firstVisibleItemIndex",
        "firstVisibleItemScrollOffset",
        "scrollToBeConsumed",
        "",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "isVertical",
        "",
        "verticalArrangement",
        "Landroidx/compose/foundation/layout/Arrangement$Vertical;",
        "horizontalArrangement",
        "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "reverseLayout",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "itemAnimator",
        "Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;",
        "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
        "beyondBoundsItemCount",
        "pinnedItems",
        "",
        "hasLookaheadOccurred",
        "isLookingAhead",
        "approachLayoutInfo",
        "Landroidx/compose/foundation/lazy/LazyListLayoutInfo;",
        "coroutineScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "placementScopeInvalidator",
        "Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;",
        "graphicsContext",
        "Landroidx/compose/ui/graphics/GraphicsContext;",
        "stickyItemsPlacement",
        "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;",
        "layout",
        "Lkotlin/Function3;",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/layout/Placeable$PlacementScope;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "Landroidx/compose/ui/layout/MeasureResult;",
        "measureLazyList-LCrQqZ4",
        "(ILandroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IIIIIIFJZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;ILjava/util/List;ZZLandroidx/compose/foundation/lazy/LazyListLayoutInfo;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/GraphicsContext;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Lkotlin/jvm/functions/Function3;)Landroidx/compose/foundation/lazy/LazyListMeasureResult;",
        "createItemsAfterList",
        "visibleItems",
        "",
        "consumedScroll",
        "lastApproachLayoutInfo",
        "createItemsBeforeList",
        "currentFirstItemIndex",
        "calculateItemsOffsets",
        "items",
        "extraItemsBefore",
        "extraItemsAfter",
        "layoutWidth",
        "layoutHeight",
        "finalMainAxisOffset",
        "maxOffset",
        "itemsScrollOffset",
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


# direct methods
.method private static final calculateItemsOffsets(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIIIZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;)Ljava/util/List;
    .locals 19
    .param p0, "items"    # Ljava/util/List;
    .param p1, "extraItemsBefore"    # Ljava/util/List;
    .param p2, "extraItemsAfter"    # Ljava/util/List;
    .param p3, "layoutWidth"    # I
    .param p4, "layoutHeight"    # I
    .param p5, "finalMainAxisOffset"    # I
    .param p6, "maxOffset"    # I
    .param p7, "itemsScrollOffset"    # I
    .param p8, "isVertical"    # Z
    .param p9, "verticalArrangement"    # Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .param p10, "horizontalArrangement"    # Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .param p11, "reverseLayout"    # Z
    .param p12, "density"    # Landroidx/compose/ui/unit/Density;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;IIIIIZ",
            "Landroidx/compose/foundation/layout/Arrangement$Vertical;",
            "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
            "Z",
            "Landroidx/compose/ui/unit/Density;",
            ")",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;"
        }
    .end annotation

    .line 605
    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p11

    if-eqz p8, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    move v7, v4

    .line 606
    .local v7, "mainAxisLayoutSize":I
    move/from16 v4, p6

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x0

    const/4 v8, 0x1

    move/from16 v11, p5

    if-ge v11, v5, :cond_1

    move v5, v8

    goto :goto_1

    :cond_1
    move v5, v6

    :goto_1
    move v12, v5

    .line 607
    .local v12, "hasSpareSpace":Z
    if-eqz v12, :cond_4

    .line 608
    if-nez p7, :cond_2

    move v5, v8

    goto :goto_2

    :cond_2
    move v5, v6

    .local v5, "value$iv":Z
    :goto_2
    const/4 v9, 0x0

    .line 752
    .local v9, "$i$f$checkPrecondition":I
    if-nez v5, :cond_3

    .line 753
    const/4 v10, 0x0

    .line 608
    .local v10, "$i$a$-checkPrecondition-LazyListMeasureKt$calculateItemsOffsets$1":I
    nop

    .line 753
    .end local v10    # "$i$a$-checkPrecondition-LazyListMeasureKt$calculateItemsOffsets$1":I
    const-string/jumbo v10, "non-zero itemsScrollOffset"

    invoke-static {v10}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 755
    :cond_3
    nop

    .line 612
    .end local v5    # "value$iv":Z
    .end local v9    # "$i$f$checkPrecondition":I
    :cond_4
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10

    add-int/2addr v9, v10

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    add-int/2addr v9, v10

    invoke-direct {v5, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 611
    move-object v13, v5

    .line 614
    .local v13, "positionedItems":Ljava/util/ArrayList;
    if-eqz v12, :cond_f

    .line 615
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_3

    :cond_5
    move v8, v6

    .local v8, "value$iv":Z
    :goto_3
    const/4 v5, 0x0

    .line 756
    .local v5, "$i$f$requirePrecondition":I
    if-nez v8, :cond_6

    .line 757
    const/4 v9, 0x0

    .line 616
    .local v9, "$i$a$-requirePrecondition-LazyListMeasureKt$calculateItemsOffsets$2":I
    nop

    .line 757
    .end local v9    # "$i$a$-requirePrecondition-LazyListMeasureKt$calculateItemsOffsets$2":I
    const-string/jumbo v9, "no extra items"

    invoke-static {v9}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 759
    :cond_6
    nop

    .line 619
    .end local v5    # "$i$f$requirePrecondition":I
    .end local v8    # "value$iv":Z
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v14

    .line 622
    .local v14, "itemsCount":I
    new-array v8, v14, [I

    :goto_4
    if-ge v6, v14, :cond_7

    invoke-static {v6, v3, v14}, Landroidx/compose/foundation/lazy/LazyListMeasureKt;->calculateItemsOffsets$reverseAware(IZI)I

    move-result v5

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getSize()I

    move-result v5

    aput v5, v8, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 623
    .local v8, "sizes":[I
    :cond_7
    new-array v10, v14, [I

    .line 624
    .local v10, "offsets":[I
    if-eqz p8, :cond_9

    .line 626
    const/4 v5, 0x0

    .line 760
    .local v5, "$i$f$requirePreconditionNotNull":I
    if-eqz p9, :cond_8

    .line 764
    nop

    .line 625
    .end local v5    # "$i$f$requirePreconditionNotNull":I
    move-object/from16 v5, p9

    .local v5, "$this$calculateItemsOffsets_u24lambda_u2422":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    const/4 v6, 0x0

    .line 630
    .local v6, "$i$a$-with-LazyListMeasureKt$calculateItemsOffsets$4":I
    move-object/from16 v9, p12

    invoke-interface {v5, v9, v7, v8, v10}, Landroidx/compose/foundation/layout/Arrangement$Vertical;->arrange(Landroidx/compose/ui/unit/Density;I[I[I)V

    .line 631
    nop

    .line 625
    .end local v5    # "$this$calculateItemsOffsets_u24lambda_u2422":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v6    # "$i$a$-with-LazyListMeasureKt$calculateItemsOffsets$4":I
    goto :goto_5

    .line 761
    .local v5, "$i$f$requirePreconditionNotNull":I
    :cond_8
    move-object/from16 v9, p12

    const/4 v6, 0x0

    .line 627
    .local v6, "$i$a$-requirePreconditionNotNull-LazyListMeasureKt$calculateItemsOffsets$3":I
    nop

    .line 761
    .end local v6    # "$i$a$-requirePreconditionNotNull-LazyListMeasureKt$calculateItemsOffsets$3":I
    const-string/jumbo v6, "null verticalArrangement when isVertical == true"

    invoke-static {v6}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentExceptionForNullCheck(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v6, Lkotlin/KotlinNothingValueException;

    invoke-direct {v6}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw v6

    .line 634
    .end local v5    # "$i$f$requirePreconditionNotNull":I
    :cond_9
    move-object/from16 v9, p12

    const/4 v5, 0x0

    .line 765
    .restart local v5    # "$i$f$requirePreconditionNotNull":I
    if-eqz p10, :cond_e

    .line 769
    nop

    .line 633
    .end local v5    # "$i$f$requirePreconditionNotNull":I
    move-object/from16 v5, p10

    .local v5, "$this$calculateItemsOffsets_u24lambda_u2424":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    const/4 v15, 0x0

    .line 639
    .local v15, "$i$a$-with-LazyListMeasureKt$calculateItemsOffsets$6":I
    sget-object v9, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    move-object/from16 v6, p12

    invoke-interface/range {v5 .. v10}, Landroidx/compose/foundation/layout/Arrangement$Horizontal;->arrange(Landroidx/compose/ui/unit/Density;I[ILandroidx/compose/ui/unit/LayoutDirection;[I)V

    .line 640
    nop

    .line 633
    .end local v5    # "$this$calculateItemsOffsets_u24lambda_u2424":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v15    # "$i$a$-with-LazyListMeasureKt$calculateItemsOffsets$6":I
    nop

    .line 644
    :goto_5
    invoke-static {v10}, Lkotlin/collections/ArraysKt;->getIndices([I)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Lkotlin/ranges/IntProgression;

    if-nez v3, :cond_a

    goto :goto_6

    :cond_a
    invoke-static {v5}, Lkotlin/ranges/RangesKt;->reversed(Lkotlin/ranges/IntProgression;)Lkotlin/ranges/IntProgression;

    move-result-object v5

    .line 643
    :goto_6
    nop

    .line 645
    .local v5, "reverseAwareOffsetIndices":Lkotlin/ranges/IntProgression;
    invoke-virtual {v5}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v6

    .local v6, "index":I
    invoke-virtual {v5}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v9

    invoke-virtual {v5}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v15

    if-lez v15, :cond_b

    if-le v6, v9, :cond_c

    :cond_b
    if-gez v15, :cond_13

    if-gt v9, v6, :cond_13

    .line 646
    :cond_c
    :goto_7
    aget v16, v10, v6

    .line 648
    .local v16, "absoluteOffset":I
    invoke-static {v6, v3, v14}, Landroidx/compose/foundation/lazy/LazyListMeasureKt;->calculateItemsOffsets$reverseAware(IZI)I

    move-result v4

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .line 650
    .local v4, "item":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    if-eqz v3, :cond_d

    .line 652
    sub-int v17, v7, v16

    invoke-virtual {v4}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getSize()I

    move-result v18

    sub-int v17, v17, v18

    goto :goto_8

    .line 654
    :cond_d
    move/from16 v17, v16

    .line 650
    :goto_8
    nop

    .line 649
    move/from16 v18, v17

    .line 656
    .local v18, "relativeOffset":I
    move/from16 v0, v18

    .end local v18    # "relativeOffset":I
    .local v0, "relativeOffset":I
    invoke-virtual {v4, v0, v1, v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->position(III)V

    .line 657
    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 645
    .end local v0    # "relativeOffset":I
    .end local v4    # "item":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v16    # "absoluteOffset":I
    if-eq v6, v9, :cond_13

    add-int/2addr v6, v15

    move-object/from16 v0, p0

    move/from16 v4, p6

    goto :goto_7

    .line 766
    .end local v6    # "index":I
    .local v5, "$i$f$requirePreconditionNotNull":I
    :cond_e
    const/4 v0, 0x0

    .line 635
    .local v0, "$i$a$-requirePreconditionNotNull-LazyListMeasureKt$calculateItemsOffsets$5":I
    nop

    .line 766
    .end local v0    # "$i$a$-requirePreconditionNotNull-LazyListMeasureKt$calculateItemsOffsets$5":I
    const-string/jumbo v0, "null horizontalArrangement when isVertical == false"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentExceptionForNullCheck(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, Lkotlin/KotlinNothingValueException;

    invoke-direct {v0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw v0

    .line 660
    .end local v5    # "$i$f$requirePreconditionNotNull":I
    .end local v8    # "sizes":[I
    .end local v10    # "offsets":[I
    .end local v14    # "itemsCount":I
    :cond_f
    const/4 v0, 0x0

    .local v0, "currentMainAxis":I
    move/from16 v0, p7

    .line 661
    move-object/from16 v4, p1

    .local v4, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v5, 0x0

    .line 770
    .local v5, "$i$f$fastForEach":I
    const/4 v6, 0x0

    .local v6, "index$iv":I
    move-object v8, v4

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_9
    if-ge v6, v8, :cond_10

    .line 771
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 772
    .local v9, "item$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v10, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/4 v14, 0x0

    .line 662
    .local v14, "$i$a$-fastForEach-LazyListMeasureKt$calculateItemsOffsets$7":I
    invoke-virtual {v10}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v15

    sub-int/2addr v0, v15

    .line 663
    invoke-virtual {v10, v0, v1, v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->position(III)V

    .line 664
    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 665
    nop

    .line 772
    .end local v10    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v14    # "$i$a$-fastForEach-LazyListMeasureKt$calculateItemsOffsets$7":I
    nop

    .line 770
    .end local v9    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 774
    .end local v6    # "index$iv":I
    :cond_10
    nop

    .line 667
    .end local v4    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v5    # "$i$f$fastForEach":I
    move/from16 v0, p7

    .line 668
    move-object/from16 v4, p0

    .restart local v4    # "$this$fastForEach$iv":Ljava/util/List;
    const/4 v5, 0x0

    .line 775
    .restart local v5    # "$i$f$fastForEach":I
    const/4 v6, 0x0

    .restart local v6    # "index$iv":I
    move-object v8, v4

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_a
    if-ge v6, v8, :cond_11

    .line 776
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 777
    .restart local v9    # "item$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .restart local v10    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/4 v14, 0x0

    .line 669
    .local v14, "$i$a$-fastForEach-LazyListMeasureKt$calculateItemsOffsets$8":I
    invoke-virtual {v10, v0, v1, v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->position(III)V

    .line 670
    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 671
    invoke-virtual {v10}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v15

    add-int/2addr v0, v15

    .line 672
    nop

    .line 777
    .end local v10    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v14    # "$i$a$-fastForEach-LazyListMeasureKt$calculateItemsOffsets$8":I
    nop

    .line 775
    .end local v9    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    .line 779
    .end local v6    # "index$iv":I
    :cond_11
    nop

    .line 674
    .end local v4    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v5    # "$i$f$fastForEach":I
    move-object/from16 v4, p2

    .restart local v4    # "$this$fastForEach$iv":Ljava/util/List;
    const/4 v5, 0x0

    .line 780
    .restart local v5    # "$i$f$fastForEach":I
    const/4 v6, 0x0

    .restart local v6    # "index$iv":I
    move-object v8, v4

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    :goto_b
    if-ge v6, v8, :cond_12

    .line 781
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 782
    .restart local v9    # "item$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .restart local v10    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/4 v14, 0x0

    .line 675
    .local v14, "$i$a$-fastForEach-LazyListMeasureKt$calculateItemsOffsets$9":I
    invoke-virtual {v10, v0, v1, v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->position(III)V

    .line 676
    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 677
    invoke-virtual {v10}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v15

    add-int/2addr v0, v15

    .line 678
    nop

    .line 782
    .end local v10    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v14    # "$i$a$-fastForEach-LazyListMeasureKt$calculateItemsOffsets$9":I
    nop

    .line 780
    .end local v9    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 784
    .end local v6    # "index$iv":I
    :cond_12
    nop

    .line 680
    .end local v0    # "currentMainAxis":I
    .end local v4    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v5    # "$i$f$fastForEach":I
    :cond_13
    move-object v0, v13

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static final calculateItemsOffsets$reverseAware(IZI)I
    .locals 1
    .param p0, "$this$calculateItemsOffsets_u24reverseAware"    # I
    .param p1, "$reverseLayout"    # Z
    .param p2, "itemsCount"    # I

    .line 620
    if-nez p1, :cond_0

    move v0, p0

    goto :goto_0

    :cond_0
    sub-int v0, p2, p0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    return v0
.end method

.method private static final createItemsAfterList(Ljava/util/List;Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IILjava/util/List;FZLandroidx/compose/foundation/lazy/LazyListLayoutInfo;)Ljava/util/List;
    .locals 22
    .param p0, "visibleItems"    # Ljava/util/List;
    .param p1, "measuredItemProvider"    # Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;
    .param p2, "itemsCount"    # I
    .param p3, "beyondBoundsItemCount"    # I
    .param p4, "pinnedItems"    # Ljava/util/List;
    .param p5, "consumedScroll"    # F
    .param p6, "isLookingAhead"    # Z
    .param p7, "lastApproachLayoutInfo"    # Landroidx/compose/foundation/lazy/LazyListLayoutInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;FZ",
            "Landroidx/compose/foundation/lazy/LazyListLayoutInfo;",
            ")",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;"
        }
    .end annotation

    .line 477
    move/from16 v0, p2

    const/4 v1, 0x0

    .line 479
    .local v1, "list":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "end":I
    invoke-static/range {p0 .. p0}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v3}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v2

    .line 481
    add-int v3, v2, p3

    add-int/lit8 v4, v0, -0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 483
    invoke-static/range {p0 .. p0}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v3}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    .local v3, "i":I
    if-gt v3, v2, :cond_1

    move v6, v3

    .line 484
    .end local v3    # "i":I
    .local v6, "i":I
    :goto_0
    if-nez v1, :cond_0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 485
    :cond_0
    const/4 v9, 0x2

    const/4 v10, 0x0

    const-wide/16 v7, 0x0

    move-object/from16 v5, p1

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    if-eq v6, v2, :cond_1

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 488
    .end local v6    # "i":I
    :cond_1
    if-eqz p6, :cond_18

    .line 490
    nop

    .line 491
    if-eqz p7, :cond_18

    invoke-interface/range {p7 .. p7}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_18

    .line 496
    invoke-interface/range {p7 .. p7}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object v3

    .local v3, "$this$createItemsAfterList_u24lambda_u2412":Ljava/util/List;
    const/4 v5, 0x0

    .line 497
    .local v5, "$i$a$-run-LazyListMeasureKt$createItemsAfterList$firstItem$1":I
    const/4 v6, 0x0

    .line 498
    .local v6, "found":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v4

    .local v7, "i":I
    :goto_1
    const/4 v8, -0x1

    if-ge v8, v7, :cond_4

    .line 499
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    invoke-interface {v8}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v8

    if-le v8, v2, :cond_3

    if-eqz v7, :cond_2

    add-int/lit8 v8, v7, -0x1

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    invoke-interface {v8}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v8

    if-gt v8, v2, :cond_3

    .line 500
    :cond_2
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v6, v8

    check-cast v6, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .line 501
    goto :goto_2

    .line 498
    :cond_3
    add-int/lit8 v7, v7, -0x1

    goto :goto_1

    .line 504
    .end local v7    # "i":I
    :cond_4
    :goto_2
    nop

    .line 496
    .end local v3    # "$this$createItemsAfterList_u24lambda_u2412":Ljava/util/List;
    .end local v5    # "$i$a$-run-LazyListMeasureKt$createItemsAfterList$firstItem$1":I
    .end local v6    # "found":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    nop

    .line 495
    nop

    .line 506
    .local v6, "firstItem":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    invoke-interface/range {p7 .. p7}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .line 507
    .local v3, "lastVisibleItem":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    if-eqz v6, :cond_c

    .line 508
    invoke-interface {v6}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v7

    .restart local v7    # "i":I
    invoke-interface {v3}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v8

    add-int/lit8 v9, v0, -0x1

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-gt v7, v14, :cond_b

    move v8, v7

    .line 510
    .end local v7    # "i":I
    .local v8, "i":I
    :goto_3
    if-eqz v1, :cond_8

    move-object v7, v1

    .local v7, "$this$fastFirstOrNull$iv":Ljava/util/List;
    const/4 v9, 0x0

    .line 721
    .local v9, "$i$f$fastFirstOrNull":I
    move-object v10, v7

    .local v10, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v11, 0x0

    .line 722
    .local v11, "$i$f$fastForEach":I
    const/4 v12, 0x0

    .local v12, "index$iv$iv":I
    move-object v15, v10

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    :goto_4
    if-ge v12, v15, :cond_7

    .line 723
    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    .line 724
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    .local v17, "it$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 721
    .local v18, "$i$a$-fastForEach-ListUtilsKt$fastFirstOrNull$1$iv":I
    move-object/from16 v19, v17

    check-cast v19, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v19, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/16 v20, 0x0

    .line 510
    .local v20, "$i$a$-fastFirstOrNull-LazyListMeasureKt$createItemsAfterList$1":I
    move/from16 v21, v4

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v4

    if-ne v4, v8, :cond_5

    move/from16 v4, v21

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    .line 721
    .end local v19    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v20    # "$i$a$-fastFirstOrNull-LazyListMeasureKt$createItemsAfterList$1":I
    :goto_5
    if-eqz v4, :cond_6

    goto :goto_6

    .line 724
    .end local v17    # "it$iv":Ljava/lang/Object;
    .end local v18    # "$i$a$-fastForEach-ListUtilsKt$fastFirstOrNull$1$iv":I
    :cond_6
    nop

    .line 722
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v21

    goto :goto_4

    :cond_7
    move/from16 v21, v4

    .line 726
    .end local v12    # "index$iv$iv":I
    nop

    .line 727
    .end local v10    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v11    # "$i$f$fastForEach":I
    const/16 v17, 0x0

    .line 510
    .end local v7    # "$this$fastFirstOrNull$iv":Ljava/util/List;
    .end local v9    # "$i$f$fastFirstOrNull":I
    :goto_6
    check-cast v17, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    goto :goto_7

    :cond_8
    move/from16 v21, v4

    const/16 v17, 0x0

    :goto_7
    if-nez v17, :cond_a

    .line 511
    if-nez v1, :cond_9

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 512
    :cond_9
    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    move-object/from16 v7, p1

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 508
    :cond_a
    if-eq v8, v14, :cond_d

    add-int/lit8 v8, v8, 0x1

    move/from16 v4, v21

    goto :goto_3

    .end local v8    # "i":I
    .local v7, "i":I
    :cond_b
    move/from16 v21, v4

    goto :goto_8

    .line 507
    .end local v7    # "i":I
    :cond_c
    move/from16 v21, v4

    .line 520
    :cond_d
    :goto_8
    invoke-interface/range {p7 .. p7}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportEndOffset()I

    move-result v4

    .line 521
    invoke-interface {v3}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getOffset()I

    move-result v7

    .line 520
    sub-int/2addr v4, v7

    .line 522
    invoke-interface {v3}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getSize()I

    move-result v7

    .line 520
    sub-int/2addr v4, v7

    int-to-float v4, v4

    .line 523
    nop

    .line 520
    sub-float v4, v4, p5

    .line 519
    nop

    .line 524
    .local v4, "additionalOffset":F
    const/4 v7, 0x0

    cmpl-float v7, v4, v7

    if-lez v7, :cond_18

    .line 525
    const/4 v7, 0x0

    .local v7, "index":I
    invoke-interface {v3}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    .line 526
    .end local v7    # "index":I
    .local v8, "index":I
    const/4 v7, 0x0

    move v14, v7

    .line 527
    .local v14, "totalOffset":I
    :goto_9
    if-ge v8, v0, :cond_18

    int-to-float v7, v14

    cmpg-float v7, v7, v4

    if-gez v7, :cond_18

    .line 529
    if-gt v8, v2, :cond_11

    .line 530
    move-object/from16 v7, p0

    .local v7, "$this$fastFirstOrNull$iv":Ljava/util/List;
    const/4 v9, 0x0

    .line 728
    .restart local v9    # "$i$f$fastFirstOrNull":I
    move-object v10, v7

    .restart local v10    # "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v11, 0x0

    .line 729
    .restart local v11    # "$i$f$fastForEach":I
    const/4 v12, 0x0

    .restart local v12    # "index$iv$iv":I
    move-object v15, v10

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    :goto_a
    if-ge v12, v15, :cond_10

    .line 730
    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    .line 731
    .restart local v16    # "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    .restart local v17    # "it$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 728
    .restart local v18    # "$i$a$-fastForEach-ListUtilsKt$fastFirstOrNull$1$iv":I
    move-object/from16 v19, v17

    check-cast v19, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .restart local v19    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/16 v20, 0x0

    .line 530
    .local v20, "$i$a$-fastFirstOrNull-LazyListMeasureKt$createItemsAfterList$item$1":I
    invoke-virtual/range {v19 .. v19}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v5

    if-ne v5, v8, :cond_e

    move/from16 v5, v21

    goto :goto_b

    :cond_e
    const/4 v5, 0x0

    .line 728
    .end local v19    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v20    # "$i$a$-fastFirstOrNull-LazyListMeasureKt$createItemsAfterList$item$1":I
    :goto_b
    if-eqz v5, :cond_f

    goto :goto_c

    .line 731
    .end local v17    # "it$iv":Ljava/lang/Object;
    .end local v18    # "$i$a$-fastForEach-ListUtilsKt$fastFirstOrNull$1$iv":I
    :cond_f
    nop

    .line 729
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v12, v12, 0x1

    goto :goto_a

    .line 733
    .end local v12    # "index$iv$iv":I
    :cond_10
    nop

    .line 734
    .end local v10    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v11    # "$i$f$fastForEach":I
    const/16 v17, 0x0

    .end local v7    # "$this$fastFirstOrNull$iv":Ljava/util/List;
    .end local v9    # "$i$f$fastFirstOrNull":I
    :goto_c
    check-cast v17, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    goto :goto_10

    .line 531
    :cond_11
    if-eqz v1, :cond_15

    move-object v5, v1

    .local v5, "$this$fastFirstOrNull$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 735
    .local v7, "$i$f$fastFirstOrNull":I
    move-object v9, v5

    .local v9, "$this$fastForEach$iv$iv":Ljava/util/List;
    const/4 v10, 0x0

    .line 736
    .local v10, "$i$f$fastForEach":I
    const/4 v11, 0x0

    .local v11, "index$iv$iv":I
    move-object v12, v9

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v12

    :goto_d
    if-ge v11, v12, :cond_14

    .line 737
    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    .line 738
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    .local v16, "it$iv":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 735
    .local v17, "$i$a$-fastForEach-ListUtilsKt$fastFirstOrNull$1$iv":I
    move-object/from16 v18, v16

    check-cast v18, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v18, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/16 v19, 0x0

    .line 531
    .local v19, "$i$a$-fastFirstOrNull-LazyListMeasureKt$createItemsAfterList$item$2":I
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v13

    if-ne v13, v8, :cond_12

    move/from16 v13, v21

    goto :goto_e

    :cond_12
    const/4 v13, 0x0

    .line 735
    .end local v18    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v19    # "$i$a$-fastFirstOrNull-LazyListMeasureKt$createItemsAfterList$item$2":I
    :goto_e
    if-eqz v13, :cond_13

    goto :goto_f

    .line 738
    .end local v16    # "it$iv":Ljava/lang/Object;
    .end local v17    # "$i$a$-fastForEach-ListUtilsKt$fastFirstOrNull$1$iv":I
    :cond_13
    nop

    .line 736
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v11, v11, 0x1

    goto :goto_d

    .line 740
    .end local v11    # "index$iv$iv":I
    :cond_14
    nop

    .line 741
    .end local v9    # "$this$fastForEach$iv$iv":Ljava/util/List;
    .end local v10    # "$i$f$fastForEach":I
    const/16 v16, 0x0

    .end local v5    # "$this$fastFirstOrNull$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastFirstOrNull":I
    :goto_f
    move-object/from16 v17, v16

    check-cast v17, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    goto :goto_10

    .line 531
    :cond_15
    const/16 v17, 0x0

    .line 529
    :goto_10
    nop

    .line 528
    nop

    .line 532
    .local v17, "item":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    if-eqz v17, :cond_16

    .line 533
    add-int/lit8 v8, v8, 0x1

    .line 534
    invoke-virtual/range {v17 .. v17}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v5

    add-int/2addr v14, v5

    goto/16 :goto_9

    .line 536
    :cond_16
    if-nez v1, :cond_17

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v5

    check-cast v1, Ljava/util/List;

    .line 537
    :cond_17
    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    move-object/from16 v7, p1

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 538
    add-int/lit8 v8, v8, 0x1

    .line 539
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v5

    add-int/2addr v14, v5

    .end local v17    # "item":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    goto/16 :goto_9

    .line 547
    .end local v3    # "lastVisibleItem":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    .end local v4    # "additionalOffset":F
    .end local v6    # "firstItem":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    .end local v8    # "index":I
    .end local v14    # "totalOffset":I
    :cond_18
    if-eqz v1, :cond_1a

    move-object v3, v1

    .local v3, "it":Ljava/util/List;
    const/4 v4, 0x0

    .line 548
    .local v4, "$i$a$-let-LazyListMeasureKt$createItemsAfterList$2":I
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v5

    if-le v5, v2, :cond_19

    .line 549
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v2

    .line 551
    :cond_19
    nop

    .line 547
    .end local v3    # "it":Ljava/util/List;
    .end local v4    # "$i$a$-let-LazyListMeasureKt$createItemsAfterList$2":I
    nop

    .line 552
    :cond_1a
    move-object/from16 v3, p4

    .local v3, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v4, 0x0

    .line 742
    .local v4, "$i$f$fastForEach":I
    const/4 v5, 0x0

    .local v5, "index$iv":I
    move-object v6, v3

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v6

    :goto_11
    if-ge v5, v6, :cond_1d

    .line 743
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 744
    .local v13, "item$iv":Ljava/lang/Object;
    move-object v7, v13

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v8

    .restart local v8    # "index":I
    const/4 v14, 0x0

    .line 553
    .local v14, "$i$a$-fastForEach-LazyListMeasureKt$createItemsAfterList$3":I
    if-le v8, v2, :cond_1c

    .line 554
    if-nez v1, :cond_1b

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v7

    check-cast v1, Ljava/util/List;

    .line 555
    :cond_1b
    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    move-object/from16 v7, p1

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    :cond_1c
    nop

    .line 744
    .end local v8    # "index":I
    .end local v14    # "$i$a$-fastForEach-LazyListMeasureKt$createItemsAfterList$3":I
    nop

    .line 742
    .end local v13    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 746
    .end local v5    # "index$iv":I
    :cond_1d
    nop

    .line 559
    .end local v3    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v4    # "$i$f$fastForEach":I
    if-nez v1, :cond_1e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    goto :goto_12

    :cond_1e
    move-object v3, v1

    :goto_12
    return-object v3
.end method

.method private static final createItemsBeforeList(ILandroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;ILjava/util/List;)Ljava/util/List;
    .locals 14
    .param p0, "currentFirstItemIndex"    # I
    .param p1, "measuredItemProvider"    # Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;
    .param p2, "beyondBoundsItemCount"    # I
    .param p3, "pinnedItems"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;"
        }
    .end annotation

    .line 568
    const/4 v0, 0x0

    .line 570
    .local v0, "list":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "start":I
    move v1, p0

    .line 572
    const/4 v2, 0x0

    sub-int v3, v1, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 574
    add-int/lit8 v2, p0, -0x1

    .local v2, "i":I
    if-gt v1, v2, :cond_1

    move v3, v2

    .line 575
    .end local v2    # "i":I
    .local v3, "i":I
    :goto_0
    if-nez v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 576
    :cond_0
    const/4 v6, 0x2

    const/4 v7, 0x0

    const-wide/16 v4, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 574
    if-eq v3, v1, :cond_1

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 579
    .end local v3    # "i":I
    :cond_1
    move-object/from16 v2, p3

    .local v2, "$this$fastForEachReversed$iv":Ljava/util/List;
    const/4 v3, 0x0

    .line 747
    .local v3, "$i$f$fastForEachReversed":I
    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_5

    :cond_2
    move v11, v4

    .local v11, "index$iv":I
    add-int/lit8 v4, v4, -0x1

    .line 748
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    .line 749
    .local v12, "item$iv":Ljava/lang/Object;
    move-object v5, v12

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "index":I
    const/4 v13, 0x0

    .line 580
    .local v13, "$i$a$-fastForEachReversed-LazyListMeasureKt$createItemsBeforeList$1":I
    if-ge v6, v1, :cond_4

    .line 581
    if-nez v0, :cond_3

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 582
    :cond_3
    const/4 v9, 0x2

    const/4 v10, 0x0

    const-wide/16 v7, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 584
    :cond_4
    nop

    .line 749
    .end local v6    # "index":I
    .end local v13    # "$i$a$-fastForEachReversed-LazyListMeasureKt$createItemsBeforeList$1":I
    nop

    .line 747
    .end local v12    # "item$iv":Ljava/lang/Object;
    if-gez v4, :cond_2

    .line 751
    .end local v11    # "index$iv":I
    :cond_5
    nop

    .line 586
    .end local v2    # "$this$fastForEachReversed$iv":Ljava/util/List;
    .end local v3    # "$i$f$fastForEachReversed":I
    if-nez v0, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_1

    :cond_6
    move-object v2, v0

    :goto_1
    return-object v2
.end method

.method public static final measureLazyList-LCrQqZ4(ILandroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IIIIIIFJZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;ILjava/util/List;ZZLandroidx/compose/foundation/lazy/LazyListLayoutInfo;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/GraphicsContext;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Lkotlin/jvm/functions/Function3;)Landroidx/compose/foundation/lazy/LazyListMeasureResult;
    .locals 59
    .param p0, "itemsCount"    # I
    .param p1, "measuredItemProvider"    # Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;
    .param p2, "mainAxisAvailableSize"    # I
    .param p3, "beforeContentPadding"    # I
    .param p4, "afterContentPadding"    # I
    .param p5, "spaceBetweenItems"    # I
    .param p6, "firstVisibleItemIndex"    # I
    .param p7, "firstVisibleItemScrollOffset"    # I
    .param p8, "scrollToBeConsumed"    # F
    .param p9, "constraints"    # J
    .param p11, "isVertical"    # Z
    .param p12, "verticalArrangement"    # Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .param p13, "horizontalArrangement"    # Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .param p14, "reverseLayout"    # Z
    .param p15, "density"    # Landroidx/compose/ui/unit/Density;
    .param p16, "itemAnimator"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;
    .param p17, "beyondBoundsItemCount"    # I
    .param p18, "pinnedItems"    # Ljava/util/List;
    .param p19, "hasLookaheadOccurred"    # Z
    .param p20, "isLookingAhead"    # Z
    .param p21, "approachLayoutInfo"    # Landroidx/compose/foundation/lazy/LazyListLayoutInfo;
    .param p22, "coroutineScope"    # Lkotlinx/coroutines/CoroutineScope;
    .param p23, "placementScopeInvalidator"    # Landroidx/compose/runtime/MutableState;
    .param p24, "graphicsContext"    # Landroidx/compose/ui/graphics/GraphicsContext;
    .param p25, "stickyItemsPlacement"    # Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;
    .param p26, "layout"    # Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;",
            "IIIIIIFJZ",
            "Landroidx/compose/foundation/layout/Arrangement$Vertical;",
            "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
            "Z",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator<",
            "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;",
            ">;I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;ZZ",
            "Landroidx/compose/foundation/lazy/LazyListLayoutInfo;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/graphics/GraphicsContext;",
            "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;",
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
            ">;)",
            "Landroidx/compose/foundation/lazy/LazyListMeasureResult;"
        }
    .end annotation

    .line 81
    move/from16 v15, p0

    move/from16 v8, p3

    move-wide/from16 v10, p9

    move-object/from16 v9, p26

    const/4 v12, 0x0

    const/16 v27, 0x1

    if-ltz v8, :cond_0

    move/from16 v0, v27

    goto :goto_0

    :cond_0
    move v0, v12

    .local v0, "value$iv":Z
    :goto_0
    const/4 v1, 0x0

    .line 683
    .local v1, "$i$f$requirePrecondition":I
    if-nez v0, :cond_1

    .line 684
    const/4 v2, 0x0

    .line 81
    .local v2, "$i$a$-requirePrecondition-LazyListMeasureKt$measureLazyList$1":I
    nop

    .line 684
    .end local v2    # "$i$a$-requirePrecondition-LazyListMeasureKt$measureLazyList$1":I
    const-string/jumbo v2, "invalid beforeContentPadding"

    invoke-static {v2}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 686
    :cond_1
    nop

    .line 82
    .end local v0    # "value$iv":Z
    .end local v1    # "$i$f$requirePrecondition":I
    if-ltz p4, :cond_2

    move/from16 v0, v27

    goto :goto_1

    :cond_2
    move v0, v12

    .restart local v0    # "value$iv":Z
    :goto_1
    const/4 v1, 0x0

    .line 687
    .restart local v1    # "$i$f$requirePrecondition":I
    if-nez v0, :cond_3

    .line 688
    const/4 v2, 0x0

    .line 82
    .local v2, "$i$a$-requirePrecondition-LazyListMeasureKt$measureLazyList$2":I
    nop

    .line 688
    .end local v2    # "$i$a$-requirePrecondition-LazyListMeasureKt$measureLazyList$2":I
    const-string/jumbo v2, "invalid afterContentPadding"

    invoke-static {v2}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 690
    :cond_3
    nop

    .line 84
    .end local v0    # "value$iv":Z
    .end local v1    # "$i$f$requirePrecondition":I
    const-wide v31, 0xffffffffL

    const/16 v33, 0x20

    if-gtz v15, :cond_6

    .line 86
    invoke-static {v10, v11}, Landroidx/compose/ui/unit/Constraints;->getMinWidth-impl(J)I

    move-result v18

    .line 87
    .local v18, "layoutWidth":I
    invoke-static {v10, v11}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v19

    .line 90
    .local v19, "layoutHeight":I
    nop

    .line 91
    nop

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v20, v0

    check-cast v20, Ljava/util/List;

    .line 93
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getKeyIndexMap()Landroidx/compose/foundation/lazy/layout/LazyLayoutKeyIndexMap;

    move-result-object v21

    .line 88
    nop

    .line 89
    nop

    .line 90
    nop

    .line 91
    nop

    .line 92
    nop

    .line 93
    nop

    .line 94
    move-object/from16 v22, p1

    check-cast v22, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasuredItemProvider;

    .line 95
    nop

    .line 97
    nop

    .line 96
    nop

    .line 98
    nop

    .line 99
    nop

    .line 100
    nop

    .line 101
    nop

    .line 102
    nop

    .line 88
    const/16 v17, 0x0

    const/16 v25, 0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    move/from16 v23, p11

    move-object/from16 v16, p16

    move/from16 v26, p19

    move/from16 v24, p20

    move-object/from16 v29, p22

    move-object/from16 v30, p24

    invoke-virtual/range {v16 .. v30}, Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;->onMeasured(IIILjava/util/List;Landroidx/compose/foundation/lazy/layout/LazyLayoutKeyIndexMap;Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasuredItemProvider;ZZIZIILkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/graphics/GraphicsContext;)V

    .line 104
    if-nez p20, :cond_4

    .line 105
    invoke-virtual/range {p16 .. p16}, Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;->getMinSizeToFitDisappearingItems-YbymL2g()J

    move-result-wide v0

    .line 106
    .local v0, "disappearingItemsSize":J
    sget-object v2, Landroidx/compose/ui/unit/IntSize;->Companion:Landroidx/compose/ui/unit/IntSize$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/unit/IntSize$Companion;->getZero-YbymL2g()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Landroidx/compose/ui/unit/IntSize;->equals-impl0(JJ)Z

    move-result v2

    if-nez v2, :cond_4

    .line 107
    const/4 v2, 0x0

    .line 691
    .local v2, "$i$f$getWidth-impl":I
    move-wide v3, v0

    .local v3, "value$iv$iv":J
    const/4 v5, 0x0

    .line 692
    .local v5, "$i$f$unpackInt1":I
    shr-long v6, v3, v33

    long-to-int v3, v6

    .line 691
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackInt1":I
    nop

    .line 107
    .end local v2    # "$i$f$getWidth-impl":I
    invoke-static {v10, v11, v3}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainWidth-K40F9xA(JI)I

    move-result v18

    .line 108
    const/4 v2, 0x0

    .line 693
    .local v2, "$i$f$getHeight-impl":I
    move-wide v3, v0

    .restart local v3    # "value$iv$iv":J
    const/4 v5, 0x0

    .line 694
    .local v5, "$i$f$unpackInt2":I
    and-long v6, v3, v31

    long-to-int v3, v6

    .line 693
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackInt2":I
    nop

    .line 108
    .end local v2    # "$i$f$getHeight-impl":I
    invoke-static {v10, v11, v3}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainHeight-K40F9xA(JI)I

    move-result v19

    .line 116
    .end local v0    # "disappearingItemsSize":J
    :cond_4
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v9, v0, v1, v2}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v39, v0

    check-cast v39, Landroidx/compose/ui/layout/MeasureResult;

    .line 118
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v46

    .line 119
    neg-int v0, v8

    .line 120
    add-int v48, p2, p4

    .line 123
    if-eqz p11, :cond_5

    sget-object v1, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    goto :goto_2

    :cond_5
    sget-object v1, Landroidx/compose/foundation/gestures/Orientation;->Horizontal:Landroidx/compose/foundation/gestures/Orientation;

    :goto_2
    move-object/from16 v51, v1

    .line 129
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getChildConstraints-msEJaDk()J

    move-result-wide v44

    .line 111
    new-instance v34, Landroidx/compose/foundation/lazy/LazyListMeasureResult;

    .line 112
    nop

    .line 113
    nop

    .line 114
    nop

    .line 115
    nop

    .line 116
    nop

    .line 117
    nop

    .line 126
    nop

    .line 127
    nop

    .line 128
    nop

    .line 129
    nop

    .line 118
    nop

    .line 119
    nop

    .line 120
    nop

    .line 121
    nop

    .line 122
    nop

    .line 123
    nop

    .line 124
    nop

    .line 125
    nop

    .line 111
    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v49, 0x0

    const/16 v54, 0x0

    move/from16 v52, p4

    move/from16 v53, p5

    move/from16 v50, p14

    move-object/from16 v43, p15

    move-object/from16 v42, p22

    move/from16 v47, v0

    invoke-direct/range {v34 .. v54}, Landroidx/compose/foundation/lazy/LazyListMeasureResult;-><init>(Landroidx/compose/foundation/lazy/LazyListMeasuredItem;IZFLandroidx/compose/ui/layout/MeasureResult;FZLkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/unit/Density;JLjava/util/List;IIIZLandroidx/compose/foundation/gestures/Orientation;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v34

    .line 132
    .end local v18    # "layoutWidth":I
    .end local v19    # "layoutHeight":I
    :cond_6
    move/from16 v0, p6

    .line 133
    .local v0, "currentFirstItemIndex":I
    move/from16 v1, p7

    .line 134
    .local v1, "currentFirstItemScrollOffset":I
    if-lt v0, v15, :cond_7

    .line 137
    add-int/lit8 v0, v15, -0x1

    .line 138
    const/4 v1, 0x0

    .line 142
    :cond_7
    move/from16 v2, p8

    .local v2, "$this$fastRoundToInt$iv":F
    const/4 v3, 0x0

    .line 695
    .local v3, "$i$f$fastRoundToInt":I
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 142
    .end local v2    # "$this$fastRoundToInt$iv":F
    .end local v3    # "$i$f$fastRoundToInt":I
    nop

    .line 146
    .local v2, "scrollDelta":I
    sub-int/2addr v1, v2

    .line 149
    if-nez v0, :cond_8

    if-gez v1, :cond_8

    .line 150
    add-int/2addr v2, v1

    .line 151
    const/4 v1, 0x0

    move v6, v2

    goto :goto_3

    .line 155
    :cond_8
    move v6, v2

    .end local v2    # "scrollDelta":I
    .local v6, "scrollDelta":I
    :goto_3
    new-instance v2, Lkotlin/collections/ArrayDeque;

    invoke-direct {v2}, Lkotlin/collections/ArrayDeque;-><init>()V

    move-object v13, v2

    .line 158
    .local v13, "visibleItems":Lkotlin/collections/ArrayDeque;
    neg-int v2, v8

    if-gez p5, :cond_9

    move/from16 v3, p5

    goto :goto_4

    :cond_9
    move v3, v12

    :goto_4
    add-int v14, v2, v3

    .line 159
    .local v14, "minOffset":I
    move/from16 v7, p2

    .line 164
    .local v7, "maxOffset":I
    add-int/2addr v1, v14

    .line 167
    const/4 v2, 0x0

    .line 172
    .local v2, "maxCrossAxis":I
    const/16 v16, 0x0

    move/from16 v17, v0

    .line 177
    .end local v0    # "currentFirstItemIndex":I
    .local v16, "remeasureNeeded":Z
    .local v17, "currentFirstItemIndex":I
    :goto_5
    if-gez v1, :cond_a

    if-lez v17, :cond_a

    .line 178
    move v0, v1

    .end local v1    # "currentFirstItemScrollOffset":I
    .local v0, "currentFirstItemScrollOffset":I
    add-int/lit8 v1, v17, -0x1

    .line 179
    .local v1, "previous":I
    const/4 v4, 0x2

    const/4 v5, 0x0

    move/from16 v18, v2

    .end local v2    # "maxCrossAxis":I
    .local v18, "maxCrossAxis":I
    const-wide/16 v2, 0x0

    move/from16 v55, v0

    move/from16 v56, v18

    move-object/from16 v0, p1

    .end local v0    # "currentFirstItemScrollOffset":I
    .end local v18    # "maxCrossAxis":I
    .local v55, "currentFirstItemScrollOffset":I
    .local v56, "maxCrossAxis":I
    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v2

    .line 180
    .local v2, "measuredItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    invoke-virtual {v13, v12, v2}, Lkotlin/collections/ArrayDeque;->add(ILjava/lang/Object;)V

    .line 181
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getCrossAxisSize()I

    move-result v0

    move/from16 v3, v56

    .end local v56    # "maxCrossAxis":I
    .local v3, "maxCrossAxis":I
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 182
    .end local v3    # "maxCrossAxis":I
    .local v0, "maxCrossAxis":I
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v3

    move/from16 v4, v55

    .end local v55    # "currentFirstItemScrollOffset":I
    .local v4, "currentFirstItemScrollOffset":I
    add-int/2addr v3, v4

    .line 183
    .end local v4    # "currentFirstItemScrollOffset":I
    .local v3, "currentFirstItemScrollOffset":I
    move/from16 v17, v1

    move v2, v0

    move v1, v3

    .end local v1    # "previous":I
    .end local v2    # "measuredItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    goto :goto_5

    .line 177
    .end local v0    # "maxCrossAxis":I
    .end local v3    # "currentFirstItemScrollOffset":I
    .local v1, "currentFirstItemScrollOffset":I
    .local v2, "maxCrossAxis":I
    :cond_a
    move v4, v1

    move v3, v2

    .line 188
    .end local v1    # "currentFirstItemScrollOffset":I
    .end local v2    # "maxCrossAxis":I
    .local v3, "maxCrossAxis":I
    .restart local v4    # "currentFirstItemScrollOffset":I
    if-ge v4, v14, :cond_b

    .line 189
    sub-int v0, v14, v4

    .line 190
    .local v0, "notConsumedScrollDelta":I
    move v1, v14

    .line 191
    .end local v4    # "currentFirstItemScrollOffset":I
    .restart local v1    # "currentFirstItemScrollOffset":I
    sub-int/2addr v6, v0

    goto :goto_6

    .line 188
    .end local v0    # "notConsumedScrollDelta":I
    .end local v1    # "currentFirstItemScrollOffset":I
    .restart local v4    # "currentFirstItemScrollOffset":I
    :cond_b
    move v1, v4

    .line 195
    .end local v4    # "currentFirstItemScrollOffset":I
    .restart local v1    # "currentFirstItemScrollOffset":I
    :goto_6
    sub-int/2addr v1, v14

    .line 197
    move/from16 v0, v17

    .line 198
    .local v0, "index":I
    add-int v2, v7, p4

    invoke-static {v2, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 199
    .local v2, "maxMainAxis":I
    neg-int v4, v1

    .line 202
    .local v4, "currentMainAxisOffset":I
    const/4 v5, 0x0

    .line 203
    .local v5, "indexInVisibleItems":I
    :goto_7
    invoke-virtual {v13}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v12

    if-ge v5, v12, :cond_d

    .line 204
    if-lt v4, v2, :cond_c

    .line 206
    invoke-virtual {v13, v5}, Lkotlin/collections/ArrayDeque;->remove(I)Ljava/lang/Object;

    .line 207
    const/4 v12, 0x1

    .end local v16    # "remeasureNeeded":Z
    .local v12, "remeasureNeeded":Z
    sget-object v16, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v16, v12

    goto :goto_8

    .line 209
    .end local v12    # "remeasureNeeded":Z
    .restart local v16    # "remeasureNeeded":Z
    :cond_c
    add-int/lit8 v0, v0, 0x1

    .line 210
    invoke-virtual {v13, v5}, Lkotlin/collections/ArrayDeque;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    invoke-virtual {v12}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v12

    add-int/2addr v4, v12

    .line 211
    add-int/lit8 v12, v5, 0x1

    .end local v5    # "indexInVisibleItems":I
    .local v12, "indexInVisibleItems":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move v5, v12

    .end local v12    # "indexInVisibleItems":I
    .restart local v5    # "indexInVisibleItems":I
    :goto_8
    const/4 v12, 0x0

    goto :goto_7

    .line 203
    :cond_d
    move v12, v1

    move/from16 v28, v16

    move v1, v0

    move v0, v4

    .line 219
    .end local v4    # "currentMainAxisOffset":I
    .end local v16    # "remeasureNeeded":Z
    .local v0, "currentMainAxisOffset":I
    .local v1, "index":I
    .local v12, "currentFirstItemScrollOffset":I
    .local v28, "remeasureNeeded":Z
    :goto_9
    if-ge v1, v15, :cond_11

    .line 220
    if-lt v0, v2, :cond_f

    .line 221
    if-lez v0, :cond_f

    .line 222
    invoke-virtual {v13}, Lkotlin/collections/ArrayDeque;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_a

    :cond_e
    move/from16 v29, v2

    move v9, v3

    move/from16 v30, v5

    move/from16 v21, v6

    move v6, v0

    move v0, v1

    goto/16 :goto_c

    .line 224
    :cond_f
    :goto_a
    const/4 v4, 0x2

    move/from16 v16, v5

    .end local v5    # "indexInVisibleItems":I
    .local v16, "indexInVisibleItems":I
    const/4 v5, 0x0

    move/from16 v19, v2

    move/from16 v20, v3

    .end local v2    # "maxMainAxis":I
    .end local v3    # "maxCrossAxis":I
    .local v19, "maxMainAxis":I
    .local v20, "maxCrossAxis":I
    const-wide/16 v2, 0x0

    move/from16 v21, v6

    move/from16 v30, v16

    move/from16 v29, v19

    move/from16 v9, v20

    move v6, v0

    move-object/from16 v0, p1

    .end local v0    # "currentMainAxisOffset":I
    .end local v16    # "indexInVisibleItems":I
    .end local v19    # "maxMainAxis":I
    .end local v20    # "maxCrossAxis":I
    .local v6, "currentMainAxisOffset":I
    .local v9, "maxCrossAxis":I
    .local v21, "scrollDelta":I
    .local v29, "maxMainAxis":I
    .local v30, "indexInVisibleItems":I
    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v2

    .line 225
    move v0, v1

    .end local v1    # "index":I
    .local v0, "index":I
    .local v2, "measuredItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v1

    add-int/2addr v1, v6

    .line 227
    .end local v6    # "currentMainAxisOffset":I
    .local v1, "currentMainAxisOffset":I
    if-gt v1, v14, :cond_10

    add-int/lit8 v3, v15, -0x1

    if-eq v0, v3, :cond_10

    .line 229
    add-int/lit8 v3, v0, 0x1

    .line 230
    .end local v17    # "currentFirstItemIndex":I
    .local v3, "currentFirstItemIndex":I
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v4

    sub-int/2addr v12, v4

    .line 231
    const/4 v4, 0x1

    .end local v28    # "remeasureNeeded":Z
    .local v4, "remeasureNeeded":Z
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v17, v3

    move/from16 v28, v4

    move v3, v9

    goto :goto_b

    .line 233
    .end local v3    # "currentFirstItemIndex":I
    .end local v4    # "remeasureNeeded":Z
    .restart local v17    # "currentFirstItemIndex":I
    .restart local v28    # "remeasureNeeded":Z
    :cond_10
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getCrossAxisSize()I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 234
    .end local v9    # "maxCrossAxis":I
    .local v3, "maxCrossAxis":I
    invoke-virtual {v13, v2}, Lkotlin/collections/ArrayDeque;->add(Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 237
    :goto_b
    add-int/lit8 v0, v0, 0x1

    move v2, v1

    move v1, v0

    move v0, v2

    move-object/from16 v9, p26

    move/from16 v6, v21

    move/from16 v2, v29

    move/from16 v5, v30

    goto :goto_9

    .line 219
    .end local v21    # "scrollDelta":I
    .end local v29    # "maxMainAxis":I
    .end local v30    # "indexInVisibleItems":I
    .local v0, "currentMainAxisOffset":I
    .local v1, "index":I
    .local v2, "maxMainAxis":I
    .restart local v5    # "indexInVisibleItems":I
    .local v6, "scrollDelta":I
    :cond_11
    move/from16 v29, v2

    move v9, v3

    move/from16 v30, v5

    move/from16 v21, v6

    move v6, v0

    move v0, v1

    .line 240
    .end local v1    # "index":I
    .end local v2    # "maxMainAxis":I
    .end local v3    # "maxCrossAxis":I
    .end local v5    # "indexInVisibleItems":I
    .local v0, "index":I
    .local v6, "currentMainAxisOffset":I
    .restart local v9    # "maxCrossAxis":I
    .restart local v21    # "scrollDelta":I
    .restart local v29    # "maxMainAxis":I
    .restart local v30    # "indexInVisibleItems":I
    :goto_c
    move/from16 v1, v21

    .line 243
    .local v1, "preScrollBackScrollDelta":I
    if-ge v6, v7, :cond_14

    .line 244
    sub-int v16, v7, v6

    .line 245
    .local v16, "toScrollBack":I
    sub-int v12, v12, v16

    .line 246
    add-int v6, v6, v16

    .line 248
    :goto_d
    if-ge v12, v8, :cond_12

    if-lez v17, :cond_12

    .line 250
    move v2, v1

    .end local v1    # "preScrollBackScrollDelta":I
    .local v2, "preScrollBackScrollDelta":I
    add-int/lit8 v1, v17, -0x1

    .line 251
    .local v1, "previousIndex":I
    const/4 v4, 0x2

    const/4 v5, 0x0

    move/from16 v19, v2

    .end local v2    # "preScrollBackScrollDelta":I
    .local v19, "preScrollBackScrollDelta":I
    const-wide/16 v2, 0x0

    move/from16 v57, v0

    move/from16 v8, v19

    move-object/from16 v0, p1

    .end local v0    # "index":I
    .end local v19    # "preScrollBackScrollDelta":I
    .local v8, "preScrollBackScrollDelta":I
    .local v57, "index":I
    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object v2

    .line 252
    .local v2, "measuredItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/4 v3, 0x0

    invoke-virtual {v13, v3, v2}, Lkotlin/collections/ArrayDeque;->add(ILjava/lang/Object;)V

    .line 253
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getCrossAxisSize()I

    move-result v4

    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 254
    invoke-virtual {v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v4

    add-int/2addr v12, v4

    .line 255
    move/from16 v17, v1

    move v1, v8

    move/from16 v0, v57

    move/from16 v8, p3

    .end local v1    # "previousIndex":I
    .end local v2    # "measuredItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    goto :goto_d

    .line 248
    .end local v8    # "preScrollBackScrollDelta":I
    .end local v57    # "index":I
    .restart local v0    # "index":I
    .local v1, "preScrollBackScrollDelta":I
    :cond_12
    move/from16 v57, v0

    move v8, v1

    const/4 v3, 0x0

    move-object/from16 v0, p1

    .line 257
    .end local v0    # "index":I
    .end local v1    # "preScrollBackScrollDelta":I
    .restart local v8    # "preScrollBackScrollDelta":I
    .restart local v57    # "index":I
    add-int v1, v21, v16

    .line 258
    .end local v21    # "scrollDelta":I
    .local v1, "scrollDelta":I
    if-gez v12, :cond_13

    .line 259
    add-int/2addr v1, v12

    .line 260
    add-int v2, v6, v12

    .line 261
    .end local v6    # "currentMainAxisOffset":I
    .local v2, "currentMainAxisOffset":I
    const/4 v12, 0x0

    move/from16 v39, v12

    move v12, v1

    move/from16 v1, v39

    move/from16 v39, v2

    move/from16 v2, v17

    goto :goto_e

    .line 258
    .end local v2    # "currentMainAxisOffset":I
    .restart local v6    # "currentMainAxisOffset":I
    :cond_13
    move v2, v12

    move v12, v1

    move v1, v2

    move/from16 v39, v6

    move/from16 v2, v17

    goto :goto_e

    .line 243
    .end local v8    # "preScrollBackScrollDelta":I
    .end local v16    # "toScrollBack":I
    .end local v57    # "index":I
    .restart local v0    # "index":I
    .local v1, "preScrollBackScrollDelta":I
    .restart local v21    # "scrollDelta":I
    :cond_14
    move/from16 v57, v0

    move v8, v1

    const/4 v3, 0x0

    move-object/from16 v0, p1

    .end local v0    # "index":I
    .end local v1    # "preScrollBackScrollDelta":I
    .restart local v8    # "preScrollBackScrollDelta":I
    .restart local v57    # "index":I
    move/from16 v39, v6

    move v1, v12

    move/from16 v2, v17

    move/from16 v12, v21

    .line 270
    .end local v6    # "currentMainAxisOffset":I
    .end local v17    # "currentFirstItemIndex":I
    .end local v21    # "scrollDelta":I
    .local v1, "currentFirstItemScrollOffset":I
    .local v2, "currentFirstItemIndex":I
    .local v12, "scrollDelta":I
    .local v39, "currentMainAxisOffset":I
    :goto_e
    nop

    .line 271
    move/from16 v4, p8

    .local v4, "$this$fastRoundToInt$iv":F
    const/4 v5, 0x0

    .line 696
    .local v5, "$i$f$fastRoundToInt":I
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 271
    .end local v4    # "$this$fastRoundToInt$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    invoke-static {v4}, Lkotlin/math/MathKt;->getSign(I)I

    move-result v4

    invoke-static {v12}, Lkotlin/math/MathKt;->getSign(I)I

    move-result v5

    if-ne v4, v5, :cond_15

    .line 272
    move/from16 v4, p8

    .restart local v4    # "$this$fastRoundToInt$iv":F
    const/4 v5, 0x0

    .line 697
    .restart local v5    # "$i$f$fastRoundToInt":I
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 272
    .end local v4    # "$this$fastRoundToInt$iv":F
    .end local v5    # "$i$f$fastRoundToInt":I
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-lt v4, v5, :cond_15

    .line 274
    int-to-float v4, v12

    move v5, v4

    goto :goto_f

    .line 276
    :cond_15
    move/from16 v5, p8

    .line 270
    :goto_f
    nop

    .line 269
    nop

    .line 279
    .local v5, "consumedScroll":F
    sub-float v47, p8, v5

    .line 284
    .local v47, "unconsumedScroll":F
    const/4 v4, 0x0

    if-eqz p20, :cond_16

    if-le v12, v8, :cond_16

    cmpg-float v6, v47, v4

    if-gtz v6, :cond_16

    .line 285
    sub-int v4, v12, v8

    int-to-float v4, v4

    add-float v4, v4, v47

    move v6, v4

    goto :goto_10

    .line 286
    :cond_16
    move v6, v4

    .line 284
    :goto_10
    nop

    .line 283
    move/from16 v48, v6

    .line 289
    .local v48, "scrollBackAmount":F
    if-ltz v1, :cond_17

    move/from16 v4, v27

    goto :goto_11

    :cond_17
    move v4, v3

    .local v4, "value$iv":Z
    :goto_11
    const/4 v6, 0x0

    .line 698
    .local v6, "$i$f$requirePrecondition":I
    if-nez v4, :cond_18

    .line 699
    const/16 v16, 0x0

    .line 290
    .local v16, "$i$a$-requirePrecondition-LazyListMeasureKt$measureLazyList$4":I
    nop

    .line 699
    .end local v16    # "$i$a$-requirePrecondition-LazyListMeasureKt$measureLazyList$4":I
    const-string/jumbo v16, "negative currentFirstItemScrollOffset"

    invoke-static/range {v16 .. v16}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 701
    :cond_18
    nop

    .line 292
    .end local v4    # "value$iv":Z
    .end local v6    # "$i$f$requirePrecondition":I
    neg-int v4, v1

    .line 293
    .local v4, "visibleItemsScrollOffset":I
    invoke-virtual {v13}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .line 297
    .local v6, "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    if-gtz p3, :cond_1a

    if-gez p5, :cond_19

    goto :goto_12

    :cond_19
    move/from16 v23, v1

    move/from16 v41, v4

    move-object v1, v6

    goto :goto_16

    .line 298
    :cond_1a
    :goto_12
    const/16 v16, 0x0

    .local v16, "i":I
    move-object/from16 v17, v13

    check-cast v17, Ljava/util/Collection;

    invoke-interface/range {v17 .. v17}, Ljava/util/Collection;->size()I

    move-result v3

    move/from16 v41, v4

    move/from16 v4, v16

    .end local v16    # "i":I
    .local v4, "i":I
    .local v41, "visibleItemsScrollOffset":I
    :goto_13
    if-ge v4, v3, :cond_1e

    .line 299
    invoke-virtual {v13, v4}, Lkotlin/collections/ArrayDeque;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move/from16 v17, v3

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getMainAxisSizeWithSpacings()I

    move-result v3

    .line 300
    .local v3, "size":I
    nop

    .line 301
    if-eqz v1, :cond_1c

    .line 302
    if-gt v3, v1, :cond_1b

    .line 303
    move-object/from16 v16, v13

    check-cast v16, Ljava/util/List;

    move/from16 v19, v1

    .end local v1    # "currentFirstItemScrollOffset":I
    .local v19, "currentFirstItemScrollOffset":I
    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v1

    if-eq v4, v1, :cond_1d

    .line 305
    sub-int v1, v19, v3

    .line 306
    .end local v19    # "currentFirstItemScrollOffset":I
    .restart local v1    # "currentFirstItemScrollOffset":I
    move/from16 v16, v1

    .end local v1    # "currentFirstItemScrollOffset":I
    .local v16, "currentFirstItemScrollOffset":I
    add-int/lit8 v1, v4, 0x1

    invoke-virtual {v13, v1}, Lkotlin/collections/ArrayDeque;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .line 298
    .end local v3    # "size":I
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, v16

    move/from16 v3, v17

    goto :goto_13

    .line 302
    .end local v16    # "currentFirstItemScrollOffset":I
    .restart local v1    # "currentFirstItemScrollOffset":I
    .restart local v3    # "size":I
    :cond_1b
    move/from16 v19, v1

    .end local v1    # "currentFirstItemScrollOffset":I
    .restart local v19    # "currentFirstItemScrollOffset":I
    goto :goto_14

    .line 301
    .end local v19    # "currentFirstItemScrollOffset":I
    .restart local v1    # "currentFirstItemScrollOffset":I
    :cond_1c
    move/from16 v19, v1

    .line 308
    .end local v1    # "currentFirstItemScrollOffset":I
    .restart local v19    # "currentFirstItemScrollOffset":I
    :cond_1d
    :goto_14
    goto :goto_15

    .line 298
    .end local v3    # "size":I
    .end local v19    # "currentFirstItemScrollOffset":I
    .restart local v1    # "currentFirstItemScrollOffset":I
    :cond_1e
    move/from16 v19, v1

    .line 316
    .end local v1    # "currentFirstItemScrollOffset":I
    .end local v4    # "i":I
    .restart local v19    # "currentFirstItemScrollOffset":I
    :goto_15
    move/from16 v23, v19

    move-object v1, v6

    .end local v6    # "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v19    # "currentFirstItemScrollOffset":I
    .local v1, "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .local v23, "currentFirstItemScrollOffset":I
    :goto_16
    nop

    .line 317
    nop

    .line 318
    nop

    .line 319
    nop

    .line 315
    move/from16 v3, p17

    move-object/from16 v4, p18

    invoke-static {v2, v0, v3, v4}, Landroidx/compose/foundation/lazy/LazyListMeasureKt;->createItemsBeforeList(ILandroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;ILjava/util/List;)Ljava/util/List;

    move-result-object v35

    .line 314
    nop

    .line 323
    .local v35, "extraItemsBefore":Ljava/util/List;
    move-object/from16 v6, v35

    .local v6, "$this$fastForEach$iv":Ljava/util/List;
    const/16 v16, 0x0

    .line 702
    .local v16, "$i$f$fastForEach":I
    const/16 v17, 0x0

    .local v17, "index$iv":I
    move-object/from16 v19, v6

    check-cast v19, Ljava/util/Collection;

    invoke-interface/range {v19 .. v19}, Ljava/util/Collection;->size()I

    move-result v0

    move/from16 v58, v17

    move-object/from16 v17, v1

    move/from16 v1, v58

    .local v1, "index$iv":I
    .local v17, "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    :goto_17
    if-ge v1, v0, :cond_1f

    .line 703
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    .line 704
    .local v19, "item$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v20, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/16 v21, 0x0

    .line 323
    .local v21, "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$5":I
    move/from16 v22, v0

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getCrossAxisSize()I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 704
    .end local v20    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v21    # "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$5":I
    nop

    .line 702
    .end local v19    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, v22

    goto :goto_17

    .line 706
    .end local v1    # "index$iv":I
    :cond_1f
    nop

    .line 328
    .end local v6    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v16    # "$i$f$fastForEach":I
    move-object v0, v13

    check-cast v0, Ljava/util/List;

    .line 329
    nop

    .line 330
    nop

    .line 331
    nop

    .line 332
    nop

    .line 333
    nop

    .line 334
    nop

    .line 335
    nop

    .line 327
    move-object/from16 v1, p1

    move/from16 v6, p20

    move/from16 v49, v2

    move/from16 v40, v7

    move v2, v15

    move-object/from16 v15, v17

    const/16 v18, 0x0

    move-object/from16 v7, p21

    .end local v2    # "currentFirstItemIndex":I
    .end local v7    # "maxOffset":I
    .end local v17    # "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .local v15, "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .local v40, "maxOffset":I
    .local v49, "currentFirstItemIndex":I
    invoke-static/range {v0 .. v7}, Landroidx/compose/foundation/lazy/LazyListMeasureKt;->createItemsAfterList(Ljava/util/List;Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IILjava/util/List;FZLandroidx/compose/foundation/lazy/LazyListLayoutInfo;)Ljava/util/List;

    move-result-object v36

    .line 326
    move-object v0, v1

    move v1, v5

    .line 339
    .end local v5    # "consumedScroll":F
    .local v1, "consumedScroll":F
    .local v36, "extraItemsAfter":Ljava/util/List;
    move-object/from16 v2, v36

    .local v2, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v3, 0x0

    .line 707
    .local v3, "$i$f$fastForEach":I
    const/4 v4, 0x0

    .local v4, "index$iv":I
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    move v6, v9

    .end local v9    # "maxCrossAxis":I
    .local v6, "maxCrossAxis":I
    :goto_18
    if-ge v4, v5, :cond_20

    .line 708
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 709
    .local v7, "item$iv":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v9, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/16 v16, 0x0

    .line 339
    .local v16, "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$6":I
    move-object/from16 v17, v2

    .end local v2    # "$this$fastForEach$iv":Ljava/util/List;
    .local v17, "$this$fastForEach$iv":Ljava/util/List;
    invoke-virtual {v9}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getCrossAxisSize()I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 709
    .end local v9    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v16    # "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$6":I
    nop

    .line 707
    .end local v7    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v17

    goto :goto_18

    .end local v17    # "$this$fastForEach$iv":Ljava/util/List;
    .restart local v2    # "$this$fastForEach$iv":Ljava/util/List;
    :cond_20
    move-object/from16 v17, v2

    .line 711
    .end local v2    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v4    # "index$iv":I
    .restart local v17    # "$this$fastForEach$iv":Ljava/util/List;
    nop

    .line 342
    .end local v3    # "$i$f$fastForEach":I
    .end local v17    # "$this$fastForEach$iv":Ljava/util/List;
    invoke-virtual {v13}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v15, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 343
    invoke-interface/range {v35 .. v35}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 344
    invoke-interface/range {v36 .. v36}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    move/from16 v3, v27

    goto :goto_19

    :cond_21
    move/from16 v3, v18

    .line 341
    :goto_19
    move/from16 v50, v3

    .line 347
    .local v50, "noExtraItems":Z
    if-eqz p11, :cond_22

    move v2, v6

    goto :goto_1a

    :cond_22
    move/from16 v2, v39

    :goto_1a
    invoke-static {v10, v11, v2}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainWidth-K40F9xA(JI)I

    move-result v37

    .line 346
    nop

    .line 349
    .local v37, "layoutWidth":I
    if-eqz p11, :cond_23

    move/from16 v2, v39

    goto :goto_1b

    :cond_23
    move v2, v6

    :goto_1b
    invoke-static {v10, v11, v2}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainHeight-K40F9xA(JI)I

    move-result v38

    .line 348
    nop

    .line 353
    .local v38, "layoutHeight":I
    move-object/from16 v34, v13

    check-cast v34, Ljava/util/List;

    .line 354
    nop

    .line 355
    nop

    .line 356
    nop

    .line 357
    nop

    .line 358
    nop

    .line 359
    nop

    .line 360
    nop

    .line 361
    nop

    .line 362
    nop

    .line 363
    nop

    .line 364
    nop

    .line 365
    nop

    .line 352
    move/from16 v42, p11

    move-object/from16 v43, p12

    move-object/from16 v44, p13

    move/from16 v45, p14

    move-object/from16 v46, p15

    invoke-static/range {v34 .. v46}, Landroidx/compose/foundation/lazy/LazyListMeasureKt;->calculateItemsOffsets(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIIIZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;)Ljava/util/List;

    move-result-object v16

    .line 351
    nop

    .line 369
    .local v16, "positionedItems":Ljava/util/List;
    move-object v2, v13

    .end local v13    # "visibleItems":Lkotlin/collections/ArrayDeque;
    .local v2, "visibleItems":Lkotlin/collections/ArrayDeque;
    float-to-int v13, v1

    .line 370
    nop

    .line 371
    nop

    .line 373
    invoke-virtual {v0}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getKeyIndexMap()Landroidx/compose/foundation/lazy/layout/LazyLayoutKeyIndexMap;

    move-result-object v17

    .line 380
    nop

    .line 381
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
    move/from16 v3, v18

    move-object/from16 v18, v0

    check-cast v18, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasuredItemProvider;

    .line 375
    nop

    .line 377
    nop

    .line 376
    nop

    .line 378
    nop

    .line 380
    nop

    .line 381
    nop

    .line 379
    nop

    .line 382
    nop

    .line 368
    const/16 v21, 0x1

    move/from16 v19, p11

    move/from16 v22, p19

    move/from16 v20, p20

    move-object/from16 v25, p22

    move-object/from16 v26, p24

    move/from16 v34, v3

    move-object/from16 v42, v15

    move/from16 v15, v38

    move/from16 v24, v39

    move/from16 v39, v12

    move/from16 v38, v14

    move/from16 v14, v37

    move-object/from16 v12, p16

    move-object/from16 v37, v2

    .end local v2    # "visibleItems":Lkotlin/collections/ArrayDeque;
    .end local v12    # "scrollDelta":I
    .local v14, "layoutWidth":I
    .local v15, "layoutHeight":I
    .local v24, "currentMainAxisOffset":I
    .local v37, "visibleItems":Lkotlin/collections/ArrayDeque;
    .local v38, "minOffset":I
    .local v39, "scrollDelta":I
    .local v42, "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    invoke-virtual/range {v12 .. v26}, Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;->onMeasured(IIILjava/util/List;Landroidx/compose/foundation/lazy/layout/LazyLayoutKeyIndexMap;Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasuredItemProvider;ZZIZIILkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/graphics/GraphicsContext;)V

    .line 385
    move/from16 v12, v20

    move/from16 v13, v24

    .end local v24    # "currentMainAxisOffset":I
    .local v13, "currentMainAxisOffset":I
    if-nez v12, :cond_29

    .line 386
    invoke-virtual/range {p16 .. p16}, Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;->getMinSizeToFitDisappearingItems-YbymL2g()J

    move-result-wide v2

    .line 387
    .local v2, "disappearingItemsSize":J
    sget-object v4, Landroidx/compose/ui/unit/IntSize;->Companion:Landroidx/compose/ui/unit/IntSize$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/unit/IntSize$Companion;->getZero-YbymL2g()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/ui/unit/IntSize;->equals-impl0(JJ)Z

    move-result v4

    if-nez v4, :cond_28

    .line 388
    if-eqz p11, :cond_24

    move v4, v15

    goto :goto_1c

    :cond_24
    move v4, v14

    .line 390
    .local v4, "oldMainAxisSize":I
    :goto_1c
    const/4 v5, 0x0

    .line 712
    .local v5, "$i$f$getWidth-impl":I
    move-wide/from16 v17, v2

    .local v17, "value$iv$iv":J
    const/4 v7, 0x0

    .line 713
    .local v7, "$i$f$unpackInt1":I
    move v9, v1

    move-wide/from16 v19, v2

    .end local v1    # "consumedScroll":F
    .end local v2    # "disappearingItemsSize":J
    .local v9, "consumedScroll":F
    .local v19, "disappearingItemsSize":J
    shr-long v1, v17, v33

    long-to-int v1, v1

    .line 712
    .end local v7    # "$i$f$unpackInt1":I
    .end local v17    # "value$iv$iv":J
    nop

    .line 390
    .end local v5    # "$i$f$getWidth-impl":I
    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v11, v1}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainWidth-K40F9xA(JI)I

    move-result v1

    .line 389
    nop

    .line 392
    .end local v14    # "layoutWidth":I
    .local v1, "layoutWidth":I
    const/4 v2, 0x0

    .line 714
    .local v2, "$i$f$getHeight-impl":I
    move-wide/from16 v17, v19

    .restart local v17    # "value$iv$iv":J
    const/4 v3, 0x0

    .line 715
    .local v3, "$i$f$unpackInt2":I
    move v5, v1

    move v7, v2

    .end local v1    # "layoutWidth":I
    .end local v2    # "$i$f$getHeight-impl":I
    .local v5, "layoutWidth":I
    .local v7, "$i$f$getHeight-impl":I
    and-long v1, v17, v31

    long-to-int v1, v1

    .line 714
    .end local v3    # "$i$f$unpackInt2":I
    .end local v17    # "value$iv$iv":J
    nop

    .line 392
    .end local v7    # "$i$f$getHeight-impl":I
    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v11, v1}, Landroidx/compose/ui/unit/ConstraintsKt;->constrainHeight-K40F9xA(JI)I

    move-result v1

    .line 391
    nop

    .line 393
    .end local v15    # "layoutHeight":I
    .local v1, "layoutHeight":I
    if-eqz p11, :cond_25

    move v2, v1

    goto :goto_1d

    :cond_25
    move v2, v5

    .line 394
    .local v2, "newMainAxisSize":I
    :goto_1d
    if-eq v2, v4, :cond_27

    .line 395
    move-object/from16 v3, v16

    .local v3, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v7, 0x0

    .line 716
    .local v7, "$i$f$fastForEach":I
    const/4 v14, 0x0

    .local v14, "index$iv":I
    move-object v15, v3

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->size()I

    move-result v15

    :goto_1e
    if-ge v14, v15, :cond_26

    .line 717
    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    .line 718
    .local v17, "item$iv":Ljava/lang/Object;
    move/from16 v18, v1

    .end local v1    # "layoutHeight":I
    .local v18, "layoutHeight":I
    move-object/from16 v1, v17

    check-cast v1, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v1, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/16 v21, 0x0

    .line 395
    .local v21, "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$7":I
    invoke-virtual {v1, v2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->updateMainAxisLayoutSize(I)V

    .line 718
    .end local v1    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v21    # "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$7":I
    nop

    .line 716
    .end local v17    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, v18

    goto :goto_1e

    .end local v18    # "layoutHeight":I
    .local v1, "layoutHeight":I
    :cond_26
    move/from16 v18, v1

    .line 720
    .end local v1    # "layoutHeight":I
    .end local v14    # "index$iv":I
    .restart local v18    # "layoutHeight":I
    goto :goto_1f

    .line 394
    .end local v3    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v7    # "$i$f$fastForEach":I
    .end local v18    # "layoutHeight":I
    .restart local v1    # "layoutHeight":I
    :cond_27
    move/from16 v18, v1

    .line 402
    .end local v1    # "layoutHeight":I
    .end local v2    # "newMainAxisSize":I
    .end local v4    # "oldMainAxisSize":I
    .end local v19    # "disappearingItemsSize":J
    .restart local v18    # "layoutHeight":I
    :goto_1f
    move v7, v5

    move v2, v8

    move/from16 v8, v18

    goto :goto_21

    .line 387
    .end local v5    # "layoutWidth":I
    .end local v9    # "consumedScroll":F
    .end local v18    # "layoutHeight":I
    .local v1, "consumedScroll":F
    .local v2, "disappearingItemsSize":J
    .local v14, "layoutWidth":I
    .restart local v15    # "layoutHeight":I
    :cond_28
    move v9, v1

    move-wide/from16 v19, v2

    .end local v1    # "consumedScroll":F
    .end local v2    # "disappearingItemsSize":J
    .restart local v9    # "consumedScroll":F
    .restart local v19    # "disappearingItemsSize":J
    goto :goto_20

    .line 385
    .end local v9    # "consumedScroll":F
    .end local v19    # "disappearingItemsSize":J
    .restart local v1    # "consumedScroll":F
    :cond_29
    move v9, v1

    .line 402
    .end local v1    # "consumedScroll":F
    .restart local v9    # "consumedScroll":F
    :goto_20
    move v2, v8

    move v7, v14

    move v8, v15

    .line 403
    .end local v14    # "layoutWidth":I
    .end local v15    # "layoutHeight":I
    .local v2, "preScrollBackScrollDelta":I
    .local v7, "layoutWidth":I
    .local v8, "layoutHeight":I
    :goto_21
    invoke-virtual/range {v37 .. v37}, Lkotlin/collections/ArrayDeque;->firstOrNull()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v1

    goto :goto_22

    :cond_2a
    move/from16 v1, v34

    .line 404
    :goto_22
    invoke-virtual/range {v37 .. v37}, Lkotlin/collections/ArrayDeque;->lastOrNull()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    if-eqz v3, :cond_2b

    invoke-virtual {v3}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v3

    move/from16 v19, v2

    move v2, v3

    goto :goto_23

    :cond_2b
    move/from16 v19, v2

    move/from16 v2, v34

    .line 405
    .end local v2    # "preScrollBackScrollDelta":I
    .local v19, "preScrollBackScrollDelta":I
    :goto_23
    nop

    .line 406
    invoke-virtual {v0}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getHeaderIndexes()Landroidx/collection/IntList;

    move-result-object v4

    .line 407
    nop

    .line 408
    nop

    .line 409
    nop

    .line 410
    nop

    .line 402
    move v5, v9

    .end local v9    # "consumedScroll":F
    .local v5, "consumedScroll":F
    new-instance v9, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda1;

    invoke-direct {v9, v0}, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;)V

    move/from16 v15, p0

    move-object/from16 v0, p25

    move-object/from16 v14, p26

    move v11, v5

    move/from16 v22, v6

    move-object/from16 v3, v16

    move/from16 v21, v19

    move/from16 v10, v40

    move/from16 v5, p3

    move/from16 v6, p4

    .end local v5    # "consumedScroll":F
    .end local v6    # "maxCrossAxis":I
    .end local v16    # "positionedItems":Ljava/util/List;
    .end local v19    # "preScrollBackScrollDelta":I
    .end local v40    # "maxOffset":I
    .local v3, "positionedItems":Ljava/util/List;
    .local v10, "maxOffset":I
    .local v11, "consumedScroll":F
    .local v21, "preScrollBackScrollDelta":I
    .local v22, "maxCrossAxis":I
    invoke-static/range {v0 .. v9}, Landroidx/compose/foundation/lazy/layout/LazyLayoutStickyItemsKt;->applyStickyItems(Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;IILjava/util/List;Landroidx/collection/IntList;IIIILkotlin/jvm/functions/Function1;)Ljava/util/List;

    move-result-object v1

    .line 401
    move-object v2, v3

    move v0, v5

    move/from16 v24, v7

    move/from16 v25, v8

    .line 416
    .end local v3    # "positionedItems":Ljava/util/List;
    .end local v7    # "layoutWidth":I
    .end local v8    # "layoutHeight":I
    .local v1, "stickingItems":Ljava/util/List;
    .local v2, "positionedItems":Ljava/util/List;
    .local v24, "layoutWidth":I
    .local v25, "layoutHeight":I
    const/4 v3, 0x0

    if-eqz v50, :cond_2d

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    if-eqz v4, :cond_2c

    invoke-virtual {v4}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_24

    :cond_2c
    move-object v4, v3

    goto :goto_24

    .line 417
    :cond_2d
    invoke-virtual/range {v37 .. v37}, Lkotlin/collections/ArrayDeque;->firstOrNull()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    if-eqz v4, :cond_2e

    invoke-virtual {v4}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_24

    :cond_2e
    move-object v4, v3

    .line 416
    :goto_24
    nop

    .line 415
    move-object/from16 v26, v4

    .line 419
    .local v26, "firstVisibleIndex":Ljava/lang/Integer;
    if-eqz v50, :cond_2f

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    if-eqz v4, :cond_30

    invoke-virtual {v4}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_25

    .line 420
    :cond_2f
    invoke-virtual/range {v37 .. v37}, Lkotlin/collections/ArrayDeque;->lastOrNull()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    if-eqz v4, :cond_30

    invoke-virtual {v4}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->getIndex()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 419
    :cond_30
    :goto_25
    nop

    .line 418
    move-object/from16 v31, v3

    .line 423
    .local v31, "lastVisibleIndex":Ljava/lang/Integer;
    nop

    .line 424
    nop

    .line 425
    move/from16 v3, v57

    .end local v57    # "index":I
    .local v3, "index":I
    if-lt v3, v15, :cond_32

    if-le v13, v10, :cond_31

    goto :goto_26

    :cond_31
    move/from16 v27, v34

    .line 428
    :cond_32
    :goto_26
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda2;

    move-object/from16 v7, p23

    invoke-direct {v6, v7, v2, v1, v12}, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/runtime/MutableState;Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {v14, v4, v5, v6}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroidx/compose/ui/layout/MeasureResult;

    .line 447
    if-eqz v26, :cond_33

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_27

    :cond_33
    move/from16 v4, v34

    .line 448
    :goto_27
    if-eqz v31, :cond_34

    invoke-virtual/range {v31 .. v31}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_28

    :cond_34
    move/from16 v6, v34

    .line 449
    :goto_28
    nop

    .line 450
    nop

    .line 446
    invoke-static {v4, v6, v2, v1}, Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasuredItemKt;->updatedVisibleItems(IILjava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 452
    move v6, v13

    .end local v13    # "currentMainAxisOffset":I
    .local v6, "currentMainAxisOffset":I
    neg-int v13, v0

    .line 453
    add-int v14, v10, p4

    .line 456
    if-eqz p11, :cond_35

    sget-object v8, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    goto :goto_29

    :cond_35
    sget-object v8, Landroidx/compose/foundation/gestures/Orientation;->Horizontal:Landroidx/compose/foundation/gestures/Orientation;

    :goto_29
    move-object/from16 v17, v8

    .line 459
    nop

    .line 462
    move/from16 v40, v10

    move v9, v11

    .end local v10    # "maxOffset":I
    .end local v11    # "consumedScroll":F
    .restart local v9    # "consumedScroll":F
    .restart local v40    # "maxOffset":I
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getChildConstraints-msEJaDk()J

    move-result-wide v10

    .line 422
    new-instance v0, Landroidx/compose/foundation/lazy/LazyListMeasureResult;

    .line 423
    nop

    .line 424
    nop

    .line 425
    nop

    .line 426
    nop

    .line 428
    nop

    .line 444
    nop

    .line 459
    nop

    .line 460
    nop

    .line 461
    nop

    .line 462
    nop

    .line 446
    nop

    .line 452
    nop

    .line 453
    nop

    .line 454
    nop

    .line 455
    nop

    .line 456
    nop

    .line 457
    nop

    .line 458
    nop

    .line 422
    const/16 v20, 0x0

    move/from16 v18, p4

    move/from16 v19, p5

    move/from16 v16, p14

    move-object/from16 v8, p22

    move/from16 v57, v3

    move-object v12, v4

    move v4, v9

    move/from16 v3, v27

    move/from16 v7, v28

    move-object/from16 v9, p15

    move-object/from16 v28, v1

    move-object/from16 v27, v2

    move/from16 v2, v23

    move-object/from16 v1, v42

    move/from16 v23, v6

    move/from16 v6, v48

    .end local v3    # "index":I
    .end local v9    # "consumedScroll":F
    .end local v42    # "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v48    # "scrollBackAmount":F
    .local v1, "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .local v2, "currentFirstItemScrollOffset":I
    .local v4, "consumedScroll":F
    .local v6, "scrollBackAmount":F
    .local v7, "remeasureNeeded":Z
    .local v23, "currentMainAxisOffset":I
    .local v27, "positionedItems":Ljava/util/List;
    .local v28, "stickingItems":Ljava/util/List;
    .restart local v57    # "index":I
    invoke-direct/range {v0 .. v20}, Landroidx/compose/foundation/lazy/LazyListMeasureResult;-><init>(Landroidx/compose/foundation/lazy/LazyListMeasuredItem;IZFLandroidx/compose/ui/layout/MeasureResult;FZLkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/unit/Density;JLjava/util/List;IIIZLandroidx/compose/foundation/gestures/Orientation;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move v5, v4

    .end local v1    # "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v4    # "consumedScroll":F
    .restart local v5    # "consumedScroll":F
    .restart local v42    # "firstItem":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    return-object v0
.end method

.method static final measureLazyList_LCrQqZ4$lambda$11(Landroidx/compose/runtime/MutableState;Ljava/util/List;Ljava/util/List;ZLandroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 1
    .param p0, "$placementScopeInvalidator"    # Landroidx/compose/runtime/MutableState;
    .param p1, "$positionedItems"    # Ljava/util/List;
    .param p2, "$stickingItems"    # Ljava/util/List;
    .param p3, "$isLookingAhead"    # Z
    .param p4, "$this$layout"    # Landroidx/compose/ui/layout/Placeable$PlacementScope;

    .line 434
    new-instance v0, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p2, p3}, Landroidx/compose/foundation/lazy/LazyListMeasureKt$$ExternalSyntheticLambda3;-><init>(Ljava/util/List;Ljava/util/List;Z)V

    invoke-virtual {p4, v0}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->withMotionFrameOfReferencePlacement(Lkotlin/jvm/functions/Function1;)V

    .line 442
    invoke-static {p0}, Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;->attachToScope-impl(Landroidx/compose/runtime/MutableState;)V

    .line 443
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final measureLazyList_LCrQqZ4$lambda$11$lambda$10(Ljava/util/List;Ljava/util/List;ZLandroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 7
    .param p0, "$positionedItems"    # Ljava/util/List;
    .param p1, "$stickingItems"    # Ljava/util/List;
    .param p2, "$isLookingAhead"    # Z
    .param p3, "$this$withMotionFrameOfReferencePlacement"    # Landroidx/compose/ui/layout/Placeable$PlacementScope;

    .line 436
    move-object v0, p0

    .local v0, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 785
    .local v1, "$i$f$fastForEach":I
    const/4 v2, 0x0

    .local v2, "index$iv":I
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_0

    .line 786
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 787
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .local v5, "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/4 v6, 0x0

    .line 436
    .local v6, "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$8$1$1":I
    invoke-virtual {v5, p3, p2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->place(Landroidx/compose/ui/layout/Placeable$PlacementScope;Z)V

    .line 787
    .end local v5    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v6    # "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$8$1$1":I
    nop

    .line 785
    .end local v4    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 789
    .end local v2    # "index$iv":I
    :cond_0
    nop

    .line 438
    .end local v0    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v1    # "$i$f$fastForEach":I
    move-object v0, p1

    .restart local v0    # "$this$fastForEach$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 790
    .restart local v1    # "$i$f$fastForEach":I
    const/4 v2, 0x0

    .restart local v2    # "index$iv":I
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_1
    if-ge v2, v3, :cond_1

    .line 791
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 792
    .restart local v4    # "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    .restart local v5    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    const/4 v6, 0x0

    .line 438
    .local v6, "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$8$1$2":I
    invoke-virtual {v5, p3, p2}, Landroidx/compose/foundation/lazy/LazyListMeasuredItem;->place(Landroidx/compose/ui/layout/Placeable$PlacementScope;Z)V

    .line 792
    .end local v5    # "it":Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .end local v6    # "$i$a$-fastForEach-LazyListMeasureKt$measureLazyList$8$1$2":I
    nop

    .line 790
    .end local v4    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 794
    .end local v2    # "index$iv":I
    :cond_1
    nop

    .line 439
    .end local v0    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v1    # "$i$f$fastForEach":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final measureLazyList_LCrQqZ4$lambda$2(Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 1
    .param p0, "$this$layout"    # Landroidx/compose/ui/layout/Placeable$PlacementScope;

    .line 116
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final measureLazyList_LCrQqZ4$lambda$7(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;I)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;
    .locals 6
    .param p0, "$measuredItemProvider"    # Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;
    .param p1, "it"    # I

    .line 412
    const/4 v4, 0x2

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    move v1, p1

    .end local p0    # "$measuredItemProvider":Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;
    .end local p1    # "it":I
    .local v0, "$measuredItemProvider":Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;
    .local v1, "it":I
    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;->getAndMeasure-0kLqBqw$default(Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IJILjava/lang/Object;)Landroidx/compose/foundation/lazy/LazyListMeasuredItem;

    move-result-object p0

    return-object p0
.end method
