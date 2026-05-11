.class public final Lcom/dpan/kickmultiviewer/ui/screens/DropsScreenKt;
.super Ljava/lang/Object;
.source "DropsScreen.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDropsScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DropsScreen.kt\ncom/dpan/kickmultiviewer/ui/screens/DropsScreenKt\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n+ 7 Row.kt\nandroidx/compose/foundation/layout/RowKt\n*L\n1#1,84:1\n149#2:85\n149#2:122\n149#2:123\n149#2:124\n149#2:125\n149#2:162\n149#2:163\n149#2:208\n149#2:209\n149#2:210\n149#2:211\n149#2:248\n149#2:253\n86#3:86\n83#3,6:87\n89#3:121\n86#3:164\n83#3,6:165\n89#3:199\n93#3:203\n86#3:212\n83#3,6:213\n89#3:247\n93#3:252\n93#3:257\n79#4,6:93\n86#4,4:108\n90#4,2:118\n79#4,6:133\n86#4,4:148\n90#4,2:158\n79#4,6:171\n86#4,4:186\n90#4,2:196\n94#4:202\n94#4:206\n79#4,6:219\n86#4,4:234\n90#4,2:244\n94#4:251\n94#4:256\n368#5,9:99\n377#5:120\n368#5,9:139\n377#5:160\n368#5,9:177\n377#5:198\n378#5,2:200\n378#5,2:204\n368#5,9:225\n377#5:246\n378#5,2:249\n378#5,2:254\n4034#6,6:112\n4034#6,6:152\n4034#6,6:190\n4034#6,6:238\n99#7:126\n96#7,6:127\n102#7:161\n106#7:207\n*S KotlinDebug\n*F\n+ 1 DropsScreen.kt\ncom/dpan/kickmultiviewer/ui/screens/DropsScreenKt\n*L\n42#1:85\n46#1:122\n50#1:123\n52#1:124\n53#1:125\n56#1:162\n57#1:163\n64#1:208\n68#1:209\n70#1:210\n71#1:211\n74#1:248\n81#1:253\n38#1:86\n38#1:87,6\n38#1:121\n58#1:164\n58#1:165,6\n58#1:199\n58#1:203\n65#1:212\n65#1:213,6\n65#1:247\n65#1:252\n38#1:257\n38#1:93,6\n38#1:108,4\n38#1:118,2\n47#1:133,6\n47#1:148,4\n47#1:158,2\n58#1:171,6\n58#1:186,4\n58#1:196,2\n58#1:202\n47#1:206\n65#1:219,6\n65#1:234,4\n65#1:244,2\n65#1:251\n38#1:256\n38#1:99,9\n38#1:120\n47#1:139,9\n47#1:160\n58#1:177,9\n58#1:198\n58#1:200,2\n47#1:204,2\n65#1:225,9\n65#1:246\n65#1:249,2\n38#1:254,2\n38#1:112,6\n47#1:152,6\n58#1:190,6\n65#1:238,6\n47#1:126\n47#1:127,6\n47#1:161\n47#1:207\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u0015\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0007\u00a2\u0006\u0002\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "DropsScreen",
        "",
        "state",
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        "(Lcom/dpan/kickmultiviewer/ui/MainUiState;Landroidx/compose/runtime/Composer;I)V",
        "app"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final DropsScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Landroidx/compose/runtime/Composer;I)V
    .locals 141
    .param p0, "state"    # Lcom/dpan/kickmultiviewer/ui/MainUiState;
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object/from16 v0, p0

    move/from16 v1, p2

    const-string v2, "state"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    const v2, 0x74cf55a6

    move-object/from16 v3, p1

    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v3

    .end local p1    # "$composer":Landroidx/compose/runtime/Composer;
    .local v3, "$composer":Landroidx/compose/runtime/Composer;
    const-string v4, "C(DropsScreen)40@1702L21,37@1611L2622:DropsScreen.kt#hh6uce"

    invoke-static {v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v4, p2

    .local v4, "$dirty":I
    and-int/lit8 v5, v1, 0x6

    const/4 v6, 0x2

    if-nez v5, :cond_1

    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    or-int/2addr v4, v5

    :cond_1
    and-int/lit8 v5, v4, 0x3

    if-ne v5, v6, :cond_3

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 35
    :cond_2
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v29, v3

    move/from16 v33, v4

    goto/16 :goto_14

    .line 36
    :cond_3
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, -0x1

    const-string v6, "com.dpan.kickmultiviewer.ui.screens.DropsScreen (DropsScreen.kt:35)"

    invoke-static {v2, v4, v5, v6}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 37
    :cond_4
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getSettings()Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getAutoClaimDrops()Z

    move-result v2

    .line 39
    .local v2, "auto":Z
    sget-object v5, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v5, Landroidx/compose/ui/Modifier;

    .line 40
    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static {v5, v6, v7, v8}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    .line 41
    const/4 v5, 0x0

    invoke-static {v5, v3, v5, v7}, Landroidx/compose/foundation/ScrollKt;->rememberScrollState(ILandroidx/compose/runtime/Composer;II)Landroidx/compose/foundation/ScrollState;

    move-result-object v10

    const/16 v14, 0xe

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v15}, Landroidx/compose/foundation/ScrollKt;->verticalScroll$default(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollState;ZLandroidx/compose/foundation/gestures/FlingBehavior;ZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    .line 42
    const/16 v10, 0x10

    .local v10, "$this$dp\\1":I
    const/4 v11, 0x0

    .line 85
    .local v11, "$i$f$getDp\\1\\42":I
    int-to-float v12, v10

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v10

    .line 42
    .end local v10    # "$this$dp\\1":I
    .end local v11    # "$i$f$getDp\\1\\42":I
    const/16 v11, 0xc

    .local v11, "$this$dp\\2":I
    const/4 v12, 0x0

    .line 85
    .local v12, "$i$f$getDp\\2\\42":I
    int-to-float v13, v11

    invoke-static {v13}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 42
    .end local v11    # "$this$dp\\2":I
    .end local v12    # "$i$f$getDp\\2\\42":I
    invoke-static {v9, v10, v11}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v9

    .line 38
    move-object v10, v3

    .local v10, "$composer\\3":Landroidx/compose/runtime/Composer;
    move v11, v5

    .local v9, "modifier\\3":Landroidx/compose/ui/Modifier;
    .local v11, "$changed\\3":I
    const/4 v12, 0x0

    .line 86
    .local v12, "$i$f$Column\\3\\38":I
    const v13, -0x1cd0f17e

    const-string v14, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo"

    invoke-static {v10, v13, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 87
    sget-object v15, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v15}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v15

    .line 88
    .local v15, "verticalArrangement\\3":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v16, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v13

    .line 91
    .local v13, "horizontalAlignment\\3":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v16, v11, 0x3

    and-int/lit8 v16, v16, 0xe

    shr-int/lit8 v17, v11, 0x3

    and-int/lit8 v17, v17, 0x70

    or-int v6, v16, v17

    invoke-static {v15, v13, v10, v6}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v6

    .local v6, "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v16, v11, 0x3

    and-int/lit8 v16, v16, 0x70

    .line 92
    nop

    .local v16, "$changed\\4":I
    const/16 v17, 0x0

    .line 93
    .local v17, "$i$f$Layout\\4\\92":I
    const v7, -0x4ee9b9da

    const-string v8, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v10, v7, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 94
    invoke-static {v10, v5}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v21

    .line 95
    .local v21, "compositeKeyHash\\4":I
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v5

    .line 96
    .local v5, "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v10, v9}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v7

    .line 98
    .local v7, "materialized\\4":Landroidx/compose/ui/Modifier;
    sget-object v24, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v24 .. v24}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v24

    move/from16 v25, v2

    .end local v2    # "auto":Z
    .local v25, "auto":Z
    shl-int/lit8 v2, v16, 0x6

    and-int/lit16 v2, v2, 0x380

    move/from16 v26, v2

    const/4 v2, 0x6

    or-int/lit8 v26, v26, 0x6

    .line 97
    move-object/from16 v27, v24

    .local v26, "$changed\\5":I
    .local v27, "factory\\5":Lkotlin/jvm/functions/Function0;
    const/16 v24, 0x0

    .line 99
    .local v24, "$i$f$ReusableComposeNode\\5\\97":I
    move/from16 v28, v2

    const v2, -0x2942ffcf

    move-object/from16 v29, v3

    .end local v3    # "$composer":Landroidx/compose/runtime/Composer;
    .local v29, "$composer":Landroidx/compose/runtime/Composer;
    const-string v3, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v10, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 100
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 101
    :cond_5
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 102
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 103
    move-object/from16 v2, v27

    .end local v27    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .local v2, "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10, v2}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_2

    .line 105
    .end local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v27    # "factory\\5":Lkotlin/jvm/functions/Function0;
    :cond_6
    move-object/from16 v2, v27

    .end local v27    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 107
    :goto_2
    move-object/from16 v27, v2

    .end local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v27    # "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-static {v10}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .local v2, "$this$Layout_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    const/16 v31, 0x0

    .line 108
    .local v31, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\6\\107\\4":I
    sget-object v32, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move/from16 v33, v4

    .end local v4    # "$dirty":I
    .local v33, "$dirty":I
    invoke-virtual/range {v32 .. v32}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v2, v6, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 109
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v2, v5, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 111
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    .local v4, "block\\7":Lkotlin/jvm/functions/Function2;
    const/16 v32, 0x0

    .line 112
    .local v32, "$i$f$set-impl\\7\\111":I
    move-object/from16 v34, v2

    .local v34, "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    const/16 v35, 0x0

    .line 113
    .local v35, "$i$a$-with-Updater$set$1\\8\\112\\7":I
    invoke-interface/range {v34 .. v34}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v36

    if-nez v36, :cond_8

    move-object/from16 v36, v5

    .end local v5    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .local v36, "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v34 .. v34}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v37, v6

    .end local v6    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v37, "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_3

    :cond_7
    move-object/from16 v6, v34

    goto :goto_4

    .end local v36    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v37    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v5    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v6    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_8
    move-object/from16 v36, v5

    move-object/from16 v37, v6

    .line 114
    .end local v5    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v6    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v36    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v37    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_3
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v6, v34

    .end local v34    # "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .local v6, "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    invoke-interface {v6, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 115
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5, v4}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 117
    :goto_4
    nop

    .line 112
    .end local v6    # "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .end local v35    # "$i$a$-with-Updater$set$1\\8\\112\\7":I
    nop

    .line 117
    nop

    .line 118
    .end local v4    # "block\\7":Lkotlin/jvm/functions/Function2;
    .end local v32    # "$i$f$set-impl\\7\\111":I
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v2, v7, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 119
    nop

    .line 107
    .end local v2    # "$this$Layout_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    .end local v31    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\6\\107\\4":I
    nop

    .line 120
    shr-int/lit8 v2, v26, 0x6

    and-int/lit8 v2, v2, 0xe

    .local v2, "$changed\\9":I
    move-object v4, v10

    .local v4, "$composer\\9":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 121
    .local v5, "$i$a$-Layout-ColumnKt$Column$1\\9\\120\\3":I
    const v6, -0x16ef5699

    move/from16 v31, v2

    .end local v2    # "$changed\\9":I
    .local v31, "$changed\\9":I
    const-string v2, "C88@4444L9:Column.kt#2w3rfo"

    invoke-static {v4, v6, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v6, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v32, v11, 0x6

    and-int/lit8 v32, v32, 0x70

    or-int/lit8 v32, v32, 0x6

    .local v32, "$changed\\10":I
    check-cast v6, Landroidx/compose/foundation/layout/ColumnScope;

    .local v6, "$this$DropsScreen_u24lambda_u243\\10":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v59, v4

    .local v59, "$composer\\10":Landroidx/compose/runtime/Composer;
    const/16 v34, 0x0

    .line 44
    .local v34, "$i$a$-Column-DropsScreenKt$DropsScreen$1\\10\\121\\0":I
    move-object/from16 v35, v4

    .end local v4    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .local v35, "$composer\\9":Landroidx/compose/runtime/Composer;
    const v4, -0x7b3c99e7

    move/from16 v63, v5

    .end local v5    # "$i$a$-Layout-ColumnKt$Column$1\\9\\120\\3":I
    .local v63, "$i$a$-Layout-ColumnKt$Column$1\\9\\120\\3":I
    const-string v5, "C43@1847L11,43@1895L10,43@1801L155,44@2042L11,44@2094L10,44@1965L150,45@2124L30,46@2163L1174,63@3346L30,64@3385L803,80@4197L30:DropsScreen.kt#hh6uce"

    move-object/from16 v64, v6

    move-object/from16 v6, v59

    .end local v59    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .local v6, "$composer\\10":Landroidx/compose/runtime/Composer;
    .local v64, "$this$DropsScreen_u24lambda_u243\\10":Landroidx/compose/foundation/layout/ColumnScope;
    invoke-static {v6, v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v6, v5}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/ColorScheme;->getOnBackground-0d7_KjU()J

    move-result-wide v40

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v6, v5}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/Typography;->getHeadlineMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v65

    sget-object v4, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v70

    const v95, 0xfffffb

    const/16 v96, 0x0

    const-wide/16 v66, 0x0

    const-wide/16 v68, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    const/16 v73, 0x0

    const/16 v74, 0x0

    const-wide/16 v75, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    const/16 v79, 0x0

    const-wide/16 v80, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    const/16 v86, 0x0

    const-wide/16 v87, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const/16 v92, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    invoke-static/range {v65 .. v96}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v58

    const/16 v61, 0x0

    const v62, 0xfffa

    const/16 v39, 0x0

    const-wide/16 v42, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const-wide/16 v47, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const-wide/16 v51, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v60, 0x6

    const-string v38, "Drops & rewards"

    .end local v6    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v59    # "$composer\\10":Landroidx/compose/runtime/Composer;
    invoke-static/range {v38 .. v62}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 45
    .end local v59    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v6    # "$composer\\10":Landroidx/compose/runtime/Composer;
    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v6, v5}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v40

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v6, v5}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v58

    const-string v38, "Pantau drops aktif untuk semua akun terhubung."

    .end local v6    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v59    # "$composer\\10":Landroidx/compose/runtime/Composer;
    invoke-static/range {v38 .. v62}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 46
    .end local v59    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v6    # "$composer\\10":Landroidx/compose/runtime/Composer;
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/16 v5, 0xc

    .local v5, "$this$dp\\11":I
    const/16 v38, 0x0

    .line 122
    .local v38, "$i$f$getDp\\11\\46":I
    move-object/from16 v39, v7

    .end local v7    # "materialized\\4":Landroidx/compose/ui/Modifier;
    .local v39, "materialized\\4":Landroidx/compose/ui/Modifier;
    int-to-float v7, v5

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 46
    .end local v5    # "$this$dp\\11":I
    .end local v38    # "$i$f$getDp\\11\\46":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    move/from16 v5, v28

    invoke-static {v4, v6, v5}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 48
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    .line 49
    move-object/from16 v38, v9

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x1

    .end local v9    # "modifier\\3":Landroidx/compose/ui/Modifier;
    .local v38, "modifier\\3":Landroidx/compose/ui/Modifier;
    invoke-static {v4, v7, v9, v5}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 50
    const/16 v5, 0x10

    .local v5, "$this$dp\\12":I
    const/4 v7, 0x0

    .line 123
    .local v7, "$i$f$getDp\\12\\50":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 50
    .end local v5    # "$this$dp\\12":I
    .end local v7    # "$i$f$getDp\\12\\50":I
    invoke-static {v5}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, v5}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v40

    .line 51
    if-eqz v25, :cond_9

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v41

    const/16 v47, 0xe

    const/16 v48, 0x0

    const v43, 0x3e19999a    # 0.15f

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    invoke-static/range {v41 .. v48}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v4

    goto :goto_5

    :cond_9
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk800()J

    move-result-wide v4

    :goto_5
    move-wide/from16 v41, v4

    const/16 v44, 0x2

    const/16 v45, 0x0

    const/16 v43, 0x0

    invoke-static/range {v40 .. v45}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 52
    const/4 v5, 0x1

    .local v5, "$this$dp\\13":I
    const/4 v7, 0x0

    .line 124
    .local v7, "$i$f$getDp\\13\\52":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 52
    .end local v5    # "$this$dp\\13":I
    .end local v7    # "$i$f$getDp\\13\\52":I
    if-eqz v25, :cond_a

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v40

    const/16 v46, 0xe

    const/16 v47, 0x0

    const/high16 v42, 0x3f000000    # 0.5f

    goto :goto_6

    :cond_a
    sget-object v7, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v40

    const/16 v46, 0xe

    const/16 v47, 0x0

    const v42, 0x3d75c28f    # 0.06f

    :goto_6
    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    invoke-static/range {v40 .. v47}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v40

    move-object v7, v10

    move-wide/from16 v9, v40

    .end local v10    # "$composer\\3":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\3":Landroidx/compose/runtime/Composer;
    move-object/from16 v40, v7

    .end local v7    # "$composer\\3":Landroidx/compose/runtime/Composer;
    .local v40, "$composer\\3":Landroidx/compose/runtime/Composer;
    const/16 v7, 0x10

    .local v7, "$this$dp\\14":I
    const/16 v41, 0x0

    .line 124
    .local v41, "$i$f$getDp\\14\\52":I
    move/from16 v42, v11

    .end local v11    # "$changed\\3":I
    .local v42, "$changed\\3":I
    int-to-float v11, v7

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 52
    .end local v7    # "$this$dp\\14":I
    .end local v41    # "$i$f$getDp\\14\\52":I
    invoke-static {v7}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v7

    check-cast v7, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, v5, v9, v10, v7}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 53
    const/16 v5, 0xe

    .local v5, "$this$dp\\15":I
    const/4 v7, 0x0

    .line 125
    .local v7, "$i$f$getDp\\15\\53":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 53
    .end local v5    # "$this$dp\\15":I
    .end local v7    # "$i$f$getDp\\15\\53":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 54
    sget-object v5, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v5

    .line 47
    nop

    .local v4, "modifier\\16":Landroidx/compose/ui/Modifier;
    const/16 v7, 0x180

    .local v5, "verticalAlignment\\16":Landroidx/compose/ui/Alignment$Vertical;
    .local v7, "$changed\\16":I
    move-object v9, v6

    .local v9, "$composer\\16":Landroidx/compose/runtime/Composer;
    const/4 v10, 0x0

    .line 126
    .local v10, "$i$f$Row\\16\\47":I
    const v11, 0x2952b718

    move/from16 v41, v7

    .end local v7    # "$changed\\16":I
    .local v41, "$changed\\16":I
    const-string v7, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo"

    invoke-static {v9, v11, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 127
    sget-object v7, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v7}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v7

    .line 131
    .local v7, "horizontalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v11, v41, 0x3

    and-int/lit8 v11, v11, 0xe

    shr-int/lit8 v43, v41, 0x3

    and-int/lit8 v43, v43, 0x70

    or-int v11, v11, v43

    invoke-static {v7, v5, v9, v11}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v11

    .local v11, "measurePolicy\\16":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v43, v41, 0x3

    and-int/lit8 v43, v43, 0x70

    .line 132
    nop

    .local v43, "$changed\\17":I
    const/16 v44, 0x0

    .line 133
    .local v44, "$i$f$Layout\\17\\132":I
    move-object/from16 v45, v5

    const v5, -0x4ee9b9da

    .end local v5    # "verticalAlignment\\16":Landroidx/compose/ui/Alignment$Vertical;
    .local v45, "verticalAlignment\\16":Landroidx/compose/ui/Alignment$Vertical;
    invoke-static {v9, v5, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 134
    const/4 v5, 0x0

    invoke-static {v9, v5}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v46

    .line 135
    .local v46, "compositeKeyHash\\17":I
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v5

    .line 136
    .local v5, "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v47, v7

    .end local v7    # "horizontalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v47, "horizontalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static {v9, v4}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v7

    .line 138
    .local v7, "materialized\\17":Landroidx/compose/ui/Modifier;
    sget-object v48, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v48 .. v48}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v48

    move-object/from16 v49, v4

    .end local v4    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .local v49, "modifier\\16":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v4, v43, 0x6

    and-int/lit16 v4, v4, 0x380

    const/16 v28, 0x6

    or-int/lit8 v4, v4, 0x6

    .line 137
    nop

    .local v4, "$changed\\18":I
    move-object/from16 v50, v48

    .local v50, "factory\\18":Lkotlin/jvm/functions/Function0;
    const/16 v48, 0x0

    .line 139
    .local v48, "$i$f$ReusableComposeNode\\18\\137":I
    move/from16 v51, v4

    const v4, -0x2942ffcf

    .end local v4    # "$changed\\18":I
    .local v51, "$changed\\18":I
    invoke-static {v9, v4, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 140
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v4

    instance-of v4, v4, Landroidx/compose/runtime/Applier;

    if-nez v4, :cond_b

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 141
    :cond_b
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 142
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 143
    move-object/from16 v4, v50

    .end local v50    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .local v4, "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-interface {v9, v4}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_7

    .line 145
    .end local v4    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .restart local v50    # "factory\\18":Lkotlin/jvm/functions/Function0;
    :cond_c
    move-object/from16 v4, v50

    .end local v50    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .restart local v4    # "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 147
    :goto_7
    move-object/from16 v50, v4

    .end local v4    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .restart local v50    # "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-static {v9}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .local v4, "$this$Layout_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    const/16 v52, 0x0

    .line 148
    .local v52, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\19\\147\\17":I
    sget-object v53, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v54, v9

    .end local v9    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .local v54, "$composer\\16":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v53 .. v53}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v4, v11, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 149
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v4, v5, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 151
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    .local v9, "block\\20":Lkotlin/jvm/functions/Function2;
    const/16 v53, 0x0

    .line 152
    .local v53, "$i$f$set-impl\\20\\151":I
    move-object/from16 v55, v4

    .local v55, "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    const/16 v56, 0x0

    .line 153
    .local v56, "$i$a$-with-Updater$set$1\\21\\152\\20":I
    invoke-interface/range {v55 .. v55}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v57

    if-nez v57, :cond_e

    move-object/from16 v57, v5

    .end local v5    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .local v57, "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v55 .. v55}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    move/from16 v58, v10

    .end local v10    # "$i$f$Row\\16\\47":I
    .local v58, "$i$f$Row\\16\\47":I
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v5, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_8

    :cond_d
    move-object/from16 v10, v55

    goto :goto_9

    .end local v57    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v58    # "$i$f$Row\\16\\47":I
    .restart local v5    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v10    # "$i$f$Row\\16\\47":I
    :cond_e
    move-object/from16 v57, v5

    move/from16 v58, v10

    .line 154
    .end local v5    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v10    # "$i$f$Row\\16\\47":I
    .restart local v57    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v58    # "$i$f$Row\\16\\47":I
    :goto_8
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v10, v55

    .end local v55    # "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    .local v10, "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    invoke-interface {v10, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 155
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v9}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 157
    :goto_9
    nop

    .line 152
    .end local v10    # "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    .end local v56    # "$i$a$-with-Updater$set$1\\21\\152\\20":I
    nop

    .line 157
    nop

    .line 158
    .end local v9    # "block\\20":Lkotlin/jvm/functions/Function2;
    .end local v53    # "$i$f$set-impl\\20\\151":I
    sget-object v5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v5

    invoke-static {v4, v7, v5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 159
    nop

    .line 147
    .end local v4    # "$this$Layout_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    .end local v52    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\19\\147\\17":I
    nop

    .line 160
    shr-int/lit8 v4, v51, 0x6

    and-int/lit8 v4, v4, 0xe

    .local v4, "$changed\\22":I
    move-object/from16 v5, v54

    .local v5, "$composer\\22":Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0

    .line 161
    .local v9, "$i$a$-Layout-RowKt$Row$1\\22\\160\\16":I
    const v10, -0x184f2606

    move/from16 v52, v4

    .end local v4    # "$changed\\22":I
    .local v52, "$changed\\22":I
    const-string v4, "C101@5126L9:Row.kt#2w3rfo"

    invoke-static {v5, v10, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v4, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v10, v41, 0x6

    and-int/lit8 v10, v10, 0x70

    const/16 v28, 0x6

    or-int/lit8 v10, v10, 0x6

    .local v10, "$changed\\23":I
    check-cast v4, Landroidx/compose/foundation/layout/RowScope;

    .local v4, "$this$DropsScreen_u24lambda_u243_u24lambda_u241\\23":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v70, v5

    .local v70, "$composer\\23":Landroidx/compose/runtime/Composer;
    const/16 v53, 0x0

    .line 56
    .local v53, "$i$a$-Row-DropsScreenKt$DropsScreen$1$1\\23\\161\\10":I
    move-object/from16 v55, v4

    .end local v4    # "$this$DropsScreen_u24lambda_u243_u24lambda_u241\\23":Landroidx/compose/foundation/layout/RowScope;
    .local v55, "$this$DropsScreen_u24lambda_u243_u24lambda_u241\\23":Landroidx/compose/foundation/layout/RowScope;
    const v4, 0x7506a9ad

    move-object/from16 v56, v5

    .end local v5    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .local v56, "$composer\\22":Landroidx/compose/runtime/Composer;
    const-string v5, "C55@2613L162,56@2788L28,57@2829L389,61@3231L96:DropsScreen.kt#hh6uce"

    move-object/from16 v59, v7

    move-object/from16 v7, v70

    .end local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v59, "materialized\\17":Landroidx/compose/ui/Modifier;
    invoke-static {v7, v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v4, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v4}, Landroidx/compose/material/icons/outlined/CardGiftcardKt;->getCardGiftcard(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v65

    if-eqz v25, :cond_f

    const v4, 0xc088015

    invoke-interface {v7, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v4

    goto :goto_a

    :cond_f
    const v4, 0xc088535

    invoke-interface {v7, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v4, "55@2720L11"

    invoke-static {v7, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v4

    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_a
    move-wide/from16 v68, v4

    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/16 v5, 0x14

    .local v5, "$this$dp\\24":I
    const/16 v60, 0x0

    .line 162
    .local v60, "$i$f$getDp\\24\\56":I
    move-object/from16 v70, v7

    .end local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .restart local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    int-to-float v7, v5

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 56
    .end local v5    # "$this$dp\\24":I
    .end local v60    # "$i$f$getDp\\24\\56":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v67

    const/16 v71, 0x1b0

    const/16 v72, 0x0

    const/16 v66, 0x0

    invoke-static/range {v65 .. v72}, Landroidx/compose/material3/IconKt;->Icon-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    .line 57
    move-object/from16 v7, v70

    .end local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/16 v5, 0xa

    .local v5, "$this$dp\\25":I
    const/16 v60, 0x0

    .line 163
    .local v60, "$i$f$getDp\\25\\57":I
    move/from16 v61, v9

    .end local v9    # "$i$a$-Layout-RowKt$Row$1\\22\\160\\16":I
    .local v61, "$i$a$-Layout-RowKt$Row$1\\22\\160\\16":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 57
    .end local v5    # "$this$dp\\25":I
    .end local v60    # "$i$f$getDp\\25\\57":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v4, v7, v5}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 58
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v72, v4

    check-cast v72, Landroidx/compose/ui/Modifier;

    const/16 v75, 0x2

    const/16 v76, 0x0

    const/high16 v73, 0x3f800000    # 1.0f

    const/16 v74, 0x0

    move-object/from16 v71, v55

    .end local v55    # "$this$DropsScreen_u24lambda_u243_u24lambda_u241\\23":Landroidx/compose/foundation/layout/RowScope;
    .local v71, "$this$DropsScreen_u24lambda_u243_u24lambda_u241\\23":Landroidx/compose/foundation/layout/RowScope;
    invoke-static/range {v71 .. v76}, Landroidx/compose/foundation/layout/RowScope;->weight$default(Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .local v4, "modifier\\26":Landroidx/compose/ui/Modifier;
    const/4 v5, 0x0

    .local v5, "$changed\\26":I
    move-object v9, v7

    .local v9, "$composer\\26":Landroidx/compose/runtime/Composer;
    const/16 v55, 0x0

    .line 164
    .local v55, "$i$f$Column\\26\\58":I
    move/from16 v60, v5

    const v5, -0x1cd0f17e

    .end local v5    # "$changed\\26":I
    .local v60, "$changed\\26":I
    invoke-static {v9, v5, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 165
    sget-object v5, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v5}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v5

    .line 166
    .local v5, "verticalArrangement\\26":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v62, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    .end local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .restart local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v62 .. v62}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v7

    .line 169
    .local v7, "horizontalAlignment\\26":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v62, v60, 0x3

    and-int/lit8 v62, v62, 0xe

    shr-int/lit8 v65, v60, 0x3

    and-int/lit8 v65, v65, 0x70

    move/from16 v72, v10

    .end local v10    # "$changed\\23":I
    .local v72, "$changed\\23":I
    or-int v10, v62, v65

    invoke-static {v5, v7, v9, v10}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v10

    .local v10, "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v62, v60, 0x3

    and-int/lit8 v62, v62, 0x70

    .line 170
    nop

    .local v62, "$changed\\27":I
    const/16 v65, 0x0

    .line 171
    .local v65, "$i$f$Layout\\27\\170":I
    move-object/from16 v66, v5

    const v5, -0x4ee9b9da

    .end local v5    # "verticalArrangement\\26":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v66, "verticalArrangement\\26":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    invoke-static {v9, v5, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 172
    const/4 v5, 0x0

    invoke-static {v9, v5}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v67

    .line 173
    .local v67, "compositeKeyHash\\27":I
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v5

    .line 174
    .local v5, "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v68, v7

    .end local v7    # "horizontalAlignment\\26":Landroidx/compose/ui/Alignment$Horizontal;
    .local v68, "horizontalAlignment\\26":Landroidx/compose/ui/Alignment$Horizontal;
    invoke-static {v9, v4}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v7

    .line 176
    .local v7, "materialized\\27":Landroidx/compose/ui/Modifier;
    sget-object v69, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v69 .. v69}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v69

    move-object/from16 v73, v4

    .end local v4    # "modifier\\26":Landroidx/compose/ui/Modifier;
    .local v73, "modifier\\26":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v4, v62, 0x6

    and-int/lit16 v4, v4, 0x380

    const/16 v28, 0x6

    or-int/lit8 v4, v4, 0x6

    .line 175
    nop

    .local v4, "$changed\\28":I
    move-object/from16 v74, v69

    .local v74, "factory\\28":Lkotlin/jvm/functions/Function0;
    const/16 v69, 0x0

    .line 177
    .local v69, "$i$f$ReusableComposeNode\\28\\175":I
    move/from16 v75, v4

    const v4, -0x2942ffcf

    .end local v4    # "$changed\\28":I
    .local v75, "$changed\\28":I
    invoke-static {v9, v4, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 178
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v4

    instance-of v4, v4, Landroidx/compose/runtime/Applier;

    if-nez v4, :cond_10

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 179
    :cond_10
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 180
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v4

    if-eqz v4, :cond_11

    .line 181
    move-object/from16 v4, v74

    .end local v74    # "factory\\28":Lkotlin/jvm/functions/Function0;
    .local v4, "factory\\28":Lkotlin/jvm/functions/Function0;
    invoke-interface {v9, v4}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_b

    .line 183
    .end local v4    # "factory\\28":Lkotlin/jvm/functions/Function0;
    .restart local v74    # "factory\\28":Lkotlin/jvm/functions/Function0;
    :cond_11
    move-object/from16 v4, v74

    .end local v74    # "factory\\28":Lkotlin/jvm/functions/Function0;
    .restart local v4    # "factory\\28":Lkotlin/jvm/functions/Function0;
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 185
    :goto_b
    move-object/from16 v74, v4

    .end local v4    # "factory\\28":Lkotlin/jvm/functions/Function0;
    .restart local v74    # "factory\\28":Lkotlin/jvm/functions/Function0;
    invoke-static {v9}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .local v4, "$this$Layout_u24lambda_u240\\29":Landroidx/compose/runtime/Composer;
    const/16 v76, 0x0

    .line 186
    .local v76, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\29\\185\\27":I
    sget-object v77, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v78, v9

    .end local v9    # "$composer\\26":Landroidx/compose/runtime/Composer;
    .local v78, "$composer\\26":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v77 .. v77}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v4, v10, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 187
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v4, v5, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 189
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    .local v9, "block\\30":Lkotlin/jvm/functions/Function2;
    const/16 v77, 0x0

    .line 190
    .local v77, "$i$f$set-impl\\30\\189":I
    move-object/from16 v79, v4

    .local v79, "$this$set_impl_u24lambda_u240\\30":Landroidx/compose/runtime/Composer;
    const/16 v80, 0x0

    .line 191
    .local v80, "$i$a$-with-Updater$set$1\\31\\190\\30":I
    invoke-interface/range {v79 .. v79}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v81

    if-nez v81, :cond_13

    move-object/from16 v81, v5

    .end local v5    # "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    .local v81, "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v79 .. v79}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v82, v10

    .end local v10    # "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v82, "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v67 .. v67}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v5, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto :goto_c

    :cond_12
    move-object/from16 v10, v79

    goto :goto_d

    .end local v81    # "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v82    # "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v5    # "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v10    # "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_13
    move-object/from16 v81, v5

    move-object/from16 v82, v10

    .line 192
    .end local v5    # "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v10    # "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v81    # "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v82    # "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_c
    invoke-static/range {v67 .. v67}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v10, v79

    .end local v79    # "$this$set_impl_u24lambda_u240\\30":Landroidx/compose/runtime/Composer;
    .local v10, "$this$set_impl_u24lambda_u240\\30":Landroidx/compose/runtime/Composer;
    invoke-interface {v10, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 193
    invoke-static/range {v67 .. v67}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v9}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 195
    :goto_d
    nop

    .line 190
    .end local v10    # "$this$set_impl_u24lambda_u240\\30":Landroidx/compose/runtime/Composer;
    .end local v80    # "$i$a$-with-Updater$set$1\\31\\190\\30":I
    nop

    .line 195
    nop

    .line 196
    .end local v9    # "block\\30":Lkotlin/jvm/functions/Function2;
    .end local v77    # "$i$f$set-impl\\30\\189":I
    sget-object v5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v5

    invoke-static {v4, v7, v5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 197
    nop

    .line 185
    .end local v4    # "$this$Layout_u24lambda_u240\\29":Landroidx/compose/runtime/Composer;
    .end local v76    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\29\\185\\27":I
    nop

    .line 198
    shr-int/lit8 v4, v75, 0x6

    and-int/lit8 v4, v4, 0xe

    .local v4, "$changed\\32":I
    move-object/from16 v5, v78

    .local v5, "$composer\\32":Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0

    .line 199
    .local v9, "$i$a$-Layout-ColumnKt$Column$1\\32\\198\\26":I
    const v10, -0x16ef5699

    invoke-static {v5, v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v10, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v76, v60, 0x6

    and-int/lit8 v76, v76, 0x70

    const/16 v28, 0x6

    or-int/lit8 v76, v76, 0x6

    .local v76, "$changed\\33":I
    check-cast v10, Landroidx/compose/foundation/layout/ColumnScope;

    .local v10, "$this$DropsScreen_u24lambda_u243_u24lambda_u241_u24lambda_u240\\33":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v104, v5

    .local v104, "$composer\\33":Landroidx/compose/runtime/Composer;
    const/16 v77, 0x0

    .line 59
    .local v77, "$i$a$-Column-DropsScreenKt$DropsScreen$1$1$1\\33\\199\\23":I
    move/from16 v79, v4

    .end local v4    # "$changed\\32":I
    .local v79, "$changed\\32":I
    const v4, -0x264bcb51

    move-object/from16 v80, v5

    .end local v5    # "$composer\\32":Landroidx/compose/runtime/Composer;
    .local v80, "$composer\\32":Landroidx/compose/runtime/Composer;
    const-string v5, "C58@2933L11,58@2981L10,58@2886L153,59@3131L11,59@3183L10,59@3056L148:DropsScreen.kt#hh6uce"

    move-object/from16 v108, v7

    move-object/from16 v7, v104

    .end local v104    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\33":Landroidx/compose/runtime/Composer;
    .local v108, "materialized\\27":Landroidx/compose/ui/Modifier;
    invoke-static {v7, v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/ColorScheme;->getOnBackground-0d7_KjU()J

    move-result-wide v85

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/Typography;->getTitleMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v109

    sget-object v4, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v114

    const v139, 0xfffffb

    const/16 v140, 0x0

    const-wide/16 v110, 0x0

    const-wide/16 v112, 0x0

    const/16 v115, 0x0

    const/16 v116, 0x0

    const/16 v117, 0x0

    const/16 v118, 0x0

    const-wide/16 v119, 0x0

    const/16 v121, 0x0

    const/16 v122, 0x0

    const/16 v123, 0x0

    const-wide/16 v124, 0x0

    const/16 v126, 0x0

    const/16 v127, 0x0

    const/16 v128, 0x0

    const/16 v129, 0x0

    const/16 v130, 0x0

    const-wide/16 v131, 0x0

    const/16 v133, 0x0

    const/16 v134, 0x0

    const/16 v135, 0x0

    const/16 v136, 0x0

    const/16 v137, 0x0

    const/16 v138, 0x0

    invoke-static/range {v109 .. v140}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v103

    const/16 v106, 0x0

    const v107, 0xfffa

    const-string v83, "Auto-claim drops"

    const/16 v84, 0x0

    const-wide/16 v87, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const-wide/16 v92, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const-wide/16 v96, 0x0

    const/16 v98, 0x0

    const/16 v99, 0x0

    const/16 v100, 0x0

    const/16 v101, 0x0

    const/16 v102, 0x0

    const/16 v105, 0x6

    .end local v7    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .restart local v104    # "$composer\\33":Landroidx/compose/runtime/Composer;
    invoke-static/range {v83 .. v107}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 60
    .end local v104    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$composer\\33":Landroidx/compose/runtime/Composer;
    if-eqz v25, :cond_14

    const-string v4, "Aktif untuk semua akun"

    goto :goto_e

    :cond_14
    const-string v4, "Mati"

    :goto_e
    move-object/from16 v83, v4

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v85

    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v5, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v103

    const/16 v106, 0x0

    const v107, 0xfffa

    const/16 v84, 0x0

    const-wide/16 v87, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const-wide/16 v92, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const-wide/16 v96, 0x0

    const/16 v98, 0x0

    const/16 v99, 0x0

    const/16 v100, 0x0

    const/16 v101, 0x0

    const/16 v102, 0x0

    const/16 v105, 0x0

    move-object/from16 v104, v7

    .end local v7    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .restart local v104    # "$composer\\33":Landroidx/compose/runtime/Composer;
    invoke-static/range {v83 .. v107}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 59
    .end local v104    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$composer\\33":Landroidx/compose/runtime/Composer;
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 61
    nop

    .line 199
    .end local v7    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .end local v10    # "$this$DropsScreen_u24lambda_u243_u24lambda_u241_u24lambda_u240\\33":Landroidx/compose/foundation/layout/ColumnScope;
    .end local v76    # "$changed\\33":I
    .end local v77    # "$i$a$-Column-DropsScreenKt$DropsScreen$1$1$1\\33\\199\\23":I
    invoke-static/range {v80 .. v80}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 198
    .end local v9    # "$i$a$-Layout-ColumnKt$Column$1\\32\\198\\26":I
    .end local v79    # "$changed\\32":I
    .end local v80    # "$composer\\32":Landroidx/compose/runtime/Composer;
    nop

    .line 200
    invoke-interface/range {v78 .. v78}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 177
    invoke-static/range {v78 .. v78}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 201
    nop

    .line 171
    .end local v69    # "$i$f$ReusableComposeNode\\28\\175":I
    .end local v74    # "factory\\28":Lkotlin/jvm/functions/Function0;
    .end local v75    # "$changed\\28":I
    invoke-static/range {v78 .. v78}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 202
    nop

    .line 164
    .end local v62    # "$changed\\27":I
    .end local v65    # "$i$f$Layout\\27\\170":I
    .end local v67    # "compositeKeyHash\\27":I
    .end local v81    # "localMap\\27":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v108    # "materialized\\27":Landroidx/compose/ui/Modifier;
    invoke-static/range {v78 .. v78}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 203
    nop

    .line 62
    .end local v55    # "$i$f$Column\\26\\58":I
    .end local v60    # "$changed\\26":I
    .end local v66    # "verticalArrangement\\26":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v68    # "horizontalAlignment\\26":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v73    # "modifier\\26":Landroidx/compose/ui/Modifier;
    .end local v78    # "$composer\\26":Landroidx/compose/runtime/Composer;
    .end local v82    # "measurePolicy\\26":Landroidx/compose/ui/layout/MeasurePolicy;
    if-eqz v25, :cond_15

    const-string v4, "ON"

    goto :goto_f

    :cond_15
    const-string v4, "OFF"

    :goto_f
    move-object/from16 v65, v4

    if-eqz v25, :cond_16

    sget-object v4, Lcom/dpan/kickmultiviewer/ui/components/PillTone;->Neon:Lcom/dpan/kickmultiviewer/ui/components/PillTone;

    goto :goto_10

    :cond_16
    sget-object v4, Lcom/dpan/kickmultiviewer/ui/components/PillTone;->Neutral:Lcom/dpan/kickmultiviewer/ui/components/PillTone;

    :goto_10
    move-object/from16 v66, v4

    const/16 v69, 0x0

    move-object/from16 v7, v70

    .end local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\23":Landroidx/compose/runtime/Composer;
    const/16 v70, 0x4

    const/16 v67, 0x0

    move-object/from16 v68, v7

    .end local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v68, "$composer\\23":Landroidx/compose/runtime/Composer;
    invoke-static/range {v65 .. v70}, Lcom/dpan/kickmultiviewer/ui/components/CommonKt;->NeonPill(Ljava/lang/String;Lcom/dpan/kickmultiviewer/ui/components/PillTone;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 56
    move-object/from16 v70, v68

    .end local v68    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .restart local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    invoke-static/range {v70 .. v70}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 63
    nop

    .line 161
    .end local v53    # "$i$a$-Row-DropsScreenKt$DropsScreen$1$1\\23\\161\\10":I
    .end local v70    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .end local v71    # "$this$DropsScreen_u24lambda_u243_u24lambda_u241\\23":Landroidx/compose/foundation/layout/RowScope;
    .end local v72    # "$changed\\23":I
    invoke-static/range {v56 .. v56}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 160
    .end local v52    # "$changed\\22":I
    .end local v56    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .end local v61    # "$i$a$-Layout-RowKt$Row$1\\22\\160\\16":I
    nop

    .line 204
    invoke-interface/range {v54 .. v54}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 139
    invoke-static/range {v54 .. v54}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 205
    nop

    .line 133
    .end local v48    # "$i$f$ReusableComposeNode\\18\\137":I
    .end local v50    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .end local v51    # "$changed\\18":I
    invoke-static/range {v54 .. v54}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 206
    nop

    .line 126
    .end local v43    # "$changed\\17":I
    .end local v44    # "$i$f$Layout\\17\\132":I
    .end local v46    # "compositeKeyHash\\17":I
    .end local v57    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v59    # "materialized\\17":Landroidx/compose/ui/Modifier;
    invoke-static/range {v54 .. v54}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 207
    nop

    .line 64
    .end local v11    # "measurePolicy\\16":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v41    # "$changed\\16":I
    .end local v45    # "verticalAlignment\\16":Landroidx/compose/ui/Alignment$Vertical;
    .end local v47    # "horizontalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v49    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .end local v54    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .end local v58    # "$i$f$Row\\16\\47":I
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/16 v5, 0xc

    .local v5, "$this$dp\\34":I
    const/4 v7, 0x0

    .line 208
    .local v7, "$i$f$getDp\\34\\64":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 64
    .end local v5    # "$this$dp\\34":I
    .end local v7    # "$i$f$getDp\\34\\64":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v4, v6, v5}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 66
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    .line 67
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x1

    invoke-static {v4, v7, v9, v5}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 68
    const/16 v5, 0x10

    .local v5, "$this$dp\\35":I
    const/4 v7, 0x0

    .line 209
    .local v7, "$i$f$getDp\\35\\68":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 68
    .end local v5    # "$this$dp\\35":I
    .end local v7    # "$i$f$getDp\\35\\68":I
    invoke-static {v5}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, v5}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v43

    .line 69
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk800()J

    move-result-wide v44

    const/16 v47, 0x2

    const/16 v48, 0x0

    const/16 v46, 0x0

    invoke-static/range {v43 .. v48}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 70
    const/4 v5, 0x1

    .local v5, "$this$dp\\36":I
    const/4 v7, 0x0

    .line 210
    .local v7, "$i$f$getDp\\36\\70":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 70
    .end local v5    # "$this$dp\\36":I
    .end local v7    # "$i$f$getDp\\36\\70":I
    sget-object v7, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v43

    const/16 v49, 0xe

    const/16 v50, 0x0

    const v45, 0x3d75c28f    # 0.06f

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    invoke-static/range {v43 .. v50}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v9

    const/16 v7, 0x10

    .local v7, "$this$dp\\37":I
    const/4 v11, 0x0

    .line 210
    .local v11, "$i$f$getDp\\37\\70":I
    move/from16 v18, v11

    .end local v11    # "$i$f$getDp\\37\\70":I
    .local v18, "$i$f$getDp\\37\\70":I
    int-to-float v11, v7

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 70
    .end local v7    # "$this$dp\\37":I
    .end local v18    # "$i$f$getDp\\37\\70":I
    invoke-static {v7}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v7

    check-cast v7, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, v5, v9, v10, v7}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 71
    const/16 v5, 0xe

    .local v5, "$this$dp\\38":I
    const/4 v7, 0x0

    .line 211
    .local v7, "$i$f$getDp\\38\\71":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 71
    .end local v5    # "$this$dp\\38":I
    .end local v7    # "$i$f$getDp\\38\\71":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 65
    const/16 v22, 0x0

    .local v4, "modifier\\39":Landroidx/compose/ui/Modifier;
    move/from16 v5, v22

    .local v5, "$changed\\39":I
    move-object v7, v6

    .local v7, "$composer\\39":Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0

    .line 212
    .local v9, "$i$f$Column\\39\\65":I
    const v10, -0x1cd0f17e

    invoke-static {v7, v10, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 213
    sget-object v10, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v10}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v10

    .line 214
    .local v10, "verticalArrangement\\39":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v11, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v11

    .line 217
    .local v11, "horizontalAlignment\\39":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v14, v5, 0x3

    and-int/lit8 v14, v14, 0xe

    shr-int/lit8 v18, v5, 0x3

    and-int/lit8 v18, v18, 0x70

    or-int v14, v14, v18

    invoke-static {v10, v11, v7, v14}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v14

    .local v14, "measurePolicy\\39":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v18, v5, 0x3

    and-int/lit8 v18, v18, 0x70

    .line 218
    nop

    .local v18, "$changed\\40":I
    const/16 v19, 0x0

    .line 219
    .local v19, "$i$f$Layout\\40\\218":I
    move/from16 p1, v5

    const v5, -0x4ee9b9da

    .end local v5    # "$changed\\39":I
    .local p1, "$changed\\39":I
    invoke-static {v7, v5, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 220
    const/4 v5, 0x0

    invoke-static {v7, v5}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v5

    .line 221
    .local v5, "compositeKeyHash\\40":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v8

    .line 222
    .local v8, "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v20, v5

    .end local v5    # "compositeKeyHash\\40":I
    .local v20, "compositeKeyHash\\40":I
    invoke-static {v7, v4}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v5

    .line 224
    .local v5, "materialized\\40":Landroidx/compose/ui/Modifier;
    sget-object v22, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v22 .. v22}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v22

    move-object/from16 v23, v4

    .end local v4    # "modifier\\39":Landroidx/compose/ui/Modifier;
    .local v23, "modifier\\39":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v4, v18, 0x6

    and-int/lit16 v4, v4, 0x380

    const/16 v28, 0x6

    or-int/lit8 v4, v4, 0x6

    .line 223
    nop

    .local v4, "$changed\\41":I
    move-object/from16 v41, v22

    .local v41, "factory\\41":Lkotlin/jvm/functions/Function0;
    const/16 v22, 0x0

    .line 225
    .local v22, "$i$f$ReusableComposeNode\\41\\223":I
    move/from16 v43, v4

    const v4, -0x2942ffcf

    .end local v4    # "$changed\\41":I
    .local v43, "$changed\\41":I
    invoke-static {v7, v4, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 226
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v3

    instance-of v3, v3, Landroidx/compose/runtime/Applier;

    if-nez v3, :cond_17

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 227
    :cond_17
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 228
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v3

    if-eqz v3, :cond_18

    .line 229
    move-object/from16 v3, v41

    .end local v41    # "factory\\41":Lkotlin/jvm/functions/Function0;
    .local v3, "factory\\41":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_11

    .line 231
    .end local v3    # "factory\\41":Lkotlin/jvm/functions/Function0;
    .restart local v41    # "factory\\41":Lkotlin/jvm/functions/Function0;
    :cond_18
    move-object/from16 v3, v41

    .end local v41    # "factory\\41":Lkotlin/jvm/functions/Function0;
    .restart local v3    # "factory\\41":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 233
    :goto_11
    invoke-static {v7}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .local v4, "$this$Layout_u24lambda_u240\\42":Landroidx/compose/runtime/Composer;
    const/16 v30, 0x0

    .line 234
    .local v30, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\42\\233\\40":I
    sget-object v41, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v44, v3

    .end local v3    # "factory\\41":Lkotlin/jvm/functions/Function0;
    .local v44, "factory\\41":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v41 .. v41}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v4, v14, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 235
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v4, v8, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 237
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    .local v3, "block\\43":Lkotlin/jvm/functions/Function2;
    const/16 v41, 0x0

    .line 238
    .local v41, "$i$f$set-impl\\43\\237":I
    move-object/from16 v45, v4

    .local v45, "$this$set_impl_u24lambda_u240\\43":Landroidx/compose/runtime/Composer;
    const/16 v46, 0x0

    .line 239
    .local v46, "$i$a$-with-Updater$set$1\\44\\238\\43":I
    invoke-interface/range {v45 .. v45}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v47

    if-nez v47, :cond_1a

    move-object/from16 v47, v7

    .end local v7    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .local v47, "$composer\\39":Landroidx/compose/runtime/Composer;
    invoke-interface/range {v45 .. v45}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v48, v8

    .end local v8    # "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    .local v48, "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_19

    goto :goto_12

    :cond_19
    move-object/from16 v8, v45

    goto :goto_13

    .end local v47    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .end local v48    # "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v7    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .restart local v8    # "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_1a
    move-object/from16 v47, v7

    move-object/from16 v48, v8

    .line 240
    .end local v7    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .end local v8    # "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v47    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .restart local v48    # "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_12
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object/from16 v8, v45

    .end local v45    # "$this$set_impl_u24lambda_u240\\43":Landroidx/compose/runtime/Composer;
    .local v8, "$this$set_impl_u24lambda_u240\\43":Landroidx/compose/runtime/Composer;
    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 241
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7, v3}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 243
    :goto_13
    nop

    .line 238
    .end local v8    # "$this$set_impl_u24lambda_u240\\43":Landroidx/compose/runtime/Composer;
    .end local v46    # "$i$a$-with-Updater$set$1\\44\\238\\43":I
    nop

    .line 243
    nop

    .line 244
    .end local v3    # "block\\43":Lkotlin/jvm/functions/Function2;
    .end local v41    # "$i$f$set-impl\\43\\237":I
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v4, v5, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 245
    nop

    .line 233
    .end local v4    # "$this$Layout_u24lambda_u240\\42":Landroidx/compose/runtime/Composer;
    .end local v30    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\42\\233\\40":I
    nop

    .line 246
    shr-int/lit8 v3, v43, 0x6

    and-int/lit8 v3, v3, 0xe

    .local v3, "$changed\\45":I
    move-object/from16 v4, v47

    .local v4, "$composer\\45":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 247
    .local v7, "$i$a$-Layout-ColumnKt$Column$1\\45\\246\\39":I
    const v8, -0x16ef5699

    invoke-static {v4, v8, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v8, p1, 0x6

    and-int/lit8 v8, v8, 0x70

    const/16 v28, 0x6

    or-int/lit8 v8, v8, 0x6

    .local v8, "$changed\\46":I
    check-cast v2, Landroidx/compose/foundation/layout/ColumnScope;

    .local v2, "$this$DropsScreen_u24lambda_u243_u24lambda_u242\\46":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v86, v4

    .local v86, "$composer\\46":Landroidx/compose/runtime/Composer;
    const/16 v30, 0x0

    .line 73
    .local v30, "$i$a$-Column-DropsScreenKt$DropsScreen$1$2\\46\\247\\10":I
    move-object/from16 v41, v2

    .end local v2    # "$this$DropsScreen_u24lambda_u243_u24lambda_u242\\46":Landroidx/compose/foundation/layout/ColumnScope;
    .local v41, "$this$DropsScreen_u24lambda_u243_u24lambda_u242\\46":Landroidx/compose/foundation/layout/ColumnScope;
    const v2, -0x2830cb00

    move/from16 v45, v3

    .end local v3    # "$changed\\45":I
    .local v45, "$changed\\45":I
    const-string v3, "C72@3741L11,72@3789L10,72@3689L158,73@3860L29,76@4075L11,77@4143L10,74@3902L276:DropsScreen.kt#hh6uce"

    move-object/from16 v46, v4

    .end local v86    # "$composer\\46":Landroidx/compose/runtime/Composer;
    .local v4, "$composer\\46":Landroidx/compose/runtime/Composer;
    .local v46, "$composer\\45":Landroidx/compose/runtime/Composer;
    invoke-static {v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnBackground-0d7_KjU()J

    move-result-wide v67

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getTitleMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v69

    sget-object v2, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v74

    const v99, 0xfffffb

    const/16 v100, 0x0

    const-wide/16 v70, 0x0

    const-wide/16 v72, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    const-wide/16 v79, 0x0

    const/16 v81, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const-wide/16 v84, 0x0

    const/16 v86, 0x0

    const/16 v87, 0x0

    const/16 v88, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const-wide/16 v91, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    const/16 v97, 0x0

    const/16 v98, 0x0

    invoke-static/range {v69 .. v100}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v85

    const/16 v88, 0x0

    const v89, 0xfffa

    const/16 v66, 0x0

    const-wide/16 v69, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    const/16 v73, 0x0

    const-wide/16 v74, 0x0

    const-wide/16 v78, 0x0

    const/16 v80, 0x0

    const/16 v81, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v87, 0x6

    const-string v65, "Belum ada drops aktif"

    move-object/from16 v86, v4

    .end local v4    # "$composer\\46":Landroidx/compose/runtime/Composer;
    .restart local v86    # "$composer\\46":Landroidx/compose/runtime/Composer;
    invoke-static/range {v65 .. v89}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 74
    .end local v86    # "$composer\\46":Landroidx/compose/runtime/Composer;
    .restart local v4    # "$composer\\46":Landroidx/compose/runtime/Composer;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v3, 0x4

    .local v3, "$this$dp\\47":I
    const/16 v49, 0x0

    .line 248
    .local v49, "$i$f$getDp\\47\\74":I
    move-object/from16 v50, v5

    .end local v5    # "materialized\\40":Landroidx/compose/ui/Modifier;
    .local v50, "materialized\\40":Landroidx/compose/ui/Modifier;
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 74
    .end local v3    # "$this$dp\\47":I
    .end local v49    # "$i$f$getDp\\47\\74":I
    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/4 v5, 0x6

    invoke-static {v2, v4, v5}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 76
    nop

    .line 77
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v67

    .line 78
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v85

    .line 75
    const-string v65, "Drops akan muncul di sini setelah salah satu akun login dan menonton channel yang menjalankan kampanye drops."

    .end local v4    # "$composer\\46":Landroidx/compose/runtime/Composer;
    .restart local v86    # "$composer\\46":Landroidx/compose/runtime/Composer;
    invoke-static/range {v65 .. v89}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 73
    .end local v86    # "$composer\\46":Landroidx/compose/runtime/Composer;
    .restart local v4    # "$composer\\46":Landroidx/compose/runtime/Composer;
    invoke-static {v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 80
    nop

    .line 247
    .end local v4    # "$composer\\46":Landroidx/compose/runtime/Composer;
    .end local v8    # "$changed\\46":I
    .end local v30    # "$i$a$-Column-DropsScreenKt$DropsScreen$1$2\\46\\247\\10":I
    .end local v41    # "$this$DropsScreen_u24lambda_u243_u24lambda_u242\\46":Landroidx/compose/foundation/layout/ColumnScope;
    invoke-static/range {v46 .. v46}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 246
    .end local v7    # "$i$a$-Layout-ColumnKt$Column$1\\45\\246\\39":I
    .end local v45    # "$changed\\45":I
    .end local v46    # "$composer\\45":Landroidx/compose/runtime/Composer;
    nop

    .line 249
    invoke-interface/range {v47 .. v47}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 225
    invoke-static/range {v47 .. v47}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 250
    nop

    .line 219
    .end local v22    # "$i$f$ReusableComposeNode\\41\\223":I
    .end local v43    # "$changed\\41":I
    .end local v44    # "factory\\41":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v47 .. v47}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 251
    nop

    .line 212
    .end local v18    # "$changed\\40":I
    .end local v19    # "$i$f$Layout\\40\\218":I
    .end local v20    # "compositeKeyHash\\40":I
    .end local v48    # "localMap\\40":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v50    # "materialized\\40":Landroidx/compose/ui/Modifier;
    invoke-static/range {v47 .. v47}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 252
    nop

    .line 81
    .end local v9    # "$i$f$Column\\39\\65":I
    .end local v10    # "verticalArrangement\\39":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v11    # "horizontalAlignment\\39":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v14    # "measurePolicy\\39":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v23    # "modifier\\39":Landroidx/compose/ui/Modifier;
    .end local v47    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .end local p1    # "$changed\\39":I
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/16 v3, 0x28

    .local v3, "$this$dp\\48":I
    const/4 v4, 0x0

    .line 253
    .local v4, "$i$f$getDp\\48\\81":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 81
    .end local v3    # "$this$dp\\48":I
    .end local v4    # "$i$f$getDp\\48\\81":I
    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/4 v5, 0x6

    invoke-static {v2, v6, v5}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 44
    invoke-static {v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 82
    nop

    .line 121
    .end local v6    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .end local v32    # "$changed\\10":I
    .end local v34    # "$i$a$-Column-DropsScreenKt$DropsScreen$1\\10\\121\\0":I
    .end local v64    # "$this$DropsScreen_u24lambda_u243\\10":Landroidx/compose/foundation/layout/ColumnScope;
    invoke-static/range {v35 .. v35}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 120
    .end local v31    # "$changed\\9":I
    .end local v35    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .end local v63    # "$i$a$-Layout-ColumnKt$Column$1\\9\\120\\3":I
    nop

    .line 254
    invoke-interface/range {v40 .. v40}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 99
    invoke-static/range {v40 .. v40}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 255
    nop

    .line 93
    .end local v24    # "$i$f$ReusableComposeNode\\5\\97":I
    .end local v26    # "$changed\\5":I
    .end local v27    # "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v40 .. v40}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 256
    nop

    .line 86
    .end local v16    # "$changed\\4":I
    .end local v17    # "$i$f$Layout\\4\\92":I
    .end local v21    # "compositeKeyHash\\4":I
    .end local v36    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v39    # "materialized\\4":Landroidx/compose/ui/Modifier;
    invoke-static/range {v40 .. v40}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 257
    nop

    .end local v12    # "$i$f$Column\\3\\38":I
    .end local v13    # "horizontalAlignment\\3":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v15    # "verticalArrangement\\3":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v37    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v38    # "modifier\\3":Landroidx/compose/ui/Modifier;
    .end local v40    # "$composer\\3":Landroidx/compose/runtime/Composer;
    .end local v42    # "$changed\\3":I
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 83
    .end local v25    # "auto":Z
    :cond_1b
    :goto_14
    invoke-interface/range {v29 .. v29}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v2

    if-eqz v2, :cond_1c

    new-instance v3, Lcom/dpan/kickmultiviewer/ui/screens/DropsScreenKt$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/dpan/kickmultiviewer/ui/screens/DropsScreenKt$$ExternalSyntheticLambda0;-><init>(Lcom/dpan/kickmultiviewer/ui/MainUiState;I)V

    invoke-interface {v2, v3}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_1c
    return-void
.end method

.method static final DropsScreen$lambda$4(Lcom/dpan/kickmultiviewer/ui/MainUiState;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 1

    or-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v0

    invoke-static {p0, p2, v0}, Lcom/dpan/kickmultiviewer/ui/screens/DropsScreenKt;->DropsScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
