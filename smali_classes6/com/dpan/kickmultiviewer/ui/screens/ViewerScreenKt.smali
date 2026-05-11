.class public final Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;
.super Ljava/lang/Object;
.source "ViewerScreen.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nViewerScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ViewerScreen.kt\ncom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n+ 7 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 8 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 9 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 10 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,100:1\n1225#2,6:101\n1225#2,6:146\n1225#2,6:152\n1225#2,6:158\n1225#2,6:165\n1225#2,6:171\n1225#2,6:177\n1225#2,6:183\n1225#2,6:190\n1225#2,6:196\n1225#2,6:203\n1225#2,6:209\n1225#2,6:215\n1225#2,6:221\n1225#2,6:227\n1225#2,6:233\n1225#2,6:244\n1225#2,6:250\n86#3:107\n83#3,6:108\n89#3:142\n93#3:243\n79#4,6:114\n86#4,4:129\n90#4,2:139\n94#4:242\n368#5,9:120\n377#5:141\n378#5,2:240\n4034#6,6:133\n777#7:143\n873#7,2:144\n777#7:256\n873#7,2:257\n149#8:164\n149#8:189\n149#8:202\n149#8:239\n81#9:259\n107#9,2:260\n1#10:262\n*S KotlinDebug\n*F\n+ 1 ViewerScreen.kt\ncom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt\n*L\n29#1:101,6\n39#1:146,6\n40#1:152,6\n41#1:158,6\n49#1:165,6\n56#1:171,6\n57#1:177,6\n58#1:183,6\n65#1:190,6\n66#1:196,6\n71#1:203,6\n72#1:209,6\n73#1:215,6\n74#1:221,6\n75#1:227,6\n76#1:233,6\n82#1:244,6\n83#1:250,6\n31#1:107\n31#1:108,6\n31#1:142\n31#1:243\n31#1:114,6\n31#1:129,4\n31#1:139,2\n31#1:242\n31#1:120,9\n31#1:141\n31#1:240,2\n31#1:133,6\n37#1:143\n37#1:144,2\n93#1:256\n93#1:257,2\n43#1:164\n60#1:189\n68#1:202\n78#1:239\n29#1:259\n29#1:260,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\u001a+\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0007H\u0007\u00a2\u0006\u0002\u0010\u0008\u001a\u0012\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\nH\u0002\u00a8\u0006\u000c\u00b2\u0006\n\u0010\r\u001a\u00020\u000eX\u008a\u008e\u0002"
    }
    d2 = {
        "ViewerScreen",
        "",
        "state",
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        "vm",
        "Lcom/dpan/kickmultiviewer/ui/MainViewModel;",
        "onOpenSettings",
        "Lkotlin/Function0;",
        "(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V",
        "parseChannelSlug",
        "",
        "url",
        "app",
        "showAddStream",
        ""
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
.method public static final ViewerScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
    .locals 56
    .param p0, "state"    # Lcom/dpan/kickmultiviewer/ui/MainUiState;
    .param p1, "vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p2, "onOpenSettings"    # Lkotlin/jvm/functions/Function0;
    .param p3, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p4, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
            "Lcom/dpan/kickmultiviewer/ui/MainViewModel;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    move/from16 v8, p4

    const-string v2, "state"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "vm"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "onOpenSettings"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    const v2, 0x4a7dd16f    # 4158555.8f

    move-object/from16 v4, p3

    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v9

    .end local p3    # "$composer":Landroidx/compose/runtime/Composer;
    .local v9, "$composer":Landroidx/compose/runtime/Composer;
    const-string v4, "C(ViewerScreen)P(1,2)28@1330L34,32@1444L21,30@1370L2243:ViewerScreen.kt#hh6uce"

    invoke-static {v9, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v4, p4

    .local v4, "$dirty":I
    and-int/lit8 v5, v8, 0x6

    const/4 v6, 0x2

    if-nez v5, :cond_1

    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    or-int/2addr v4, v5

    :cond_1
    and-int/lit8 v5, v8, 0x30

    if-nez v5, :cond_3

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_1

    :cond_2
    const/16 v5, 0x10

    :goto_1
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v8, 0x180

    if-nez v5, :cond_5

    invoke-interface {v9, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_2

    :cond_4
    const/16 v5, 0x80

    :goto_2
    or-int/2addr v4, v5

    :cond_5
    move v10, v4

    .end local v4    # "$dirty":I
    .local v10, "$dirty":I
    and-int/lit16 v4, v10, 0x93

    const/16 v5, 0x92

    if-ne v4, v5, :cond_7

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_3

    .line 25
    :cond_6
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2d

    .line 26
    :cond_7
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v4, -0x1

    const-string v5, "com.dpan.kickmultiviewer.ui.screens.ViewerScreen (ViewerScreen.kt:25)"

    invoke-static {v2, v10, v4, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 27
    :cond_8
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getActiveAccount()Lcom/dpan/kickmultiviewer/data/Account;

    move-result-object v11

    .line 28
    .local v11, "active":Lcom/dpan/kickmultiviewer/data/Account;
    const/4 v2, 0x1

    if-eqz v11, :cond_9

    invoke-virtual {v11}, Lcom/dpan/kickmultiviewer/data/Account;->getProxy()Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->isComplete()Z

    move-result v5

    if-ne v5, v2, :cond_9

    move v5, v2

    goto :goto_4

    :cond_9
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_a

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getSettings()Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getProxyEnabledGlobally()Z

    move-result v5

    if-eqz v5, :cond_a

    move v5, v2

    goto :goto_5

    :cond_a
    const/4 v5, 0x0

    :goto_5
    move v14, v5

    .line 29
    .local v14, "proxyOn":Z
    const v5, -0x5db0ae8f

    const-string v12, "CC(remember):ViewerScreen.kt#9igjgp"

    invoke-static {v9, v5, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v5, 0x0

    .local v5, "invalid\\1":Z
    move-object v7, v9

    .local v7, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v13, 0x0

    .line 101
    .local v13, "$i$f$cache\\1\\29":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v15

    .local v15, "it\\1":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 102
    .local v16, "$i$a$-let-ComposerKt$cache$1\\2\\101\\1":I
    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    const/16 p3, 0x0

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v4

    const/4 v2, 0x0

    if-ne v15, v4, :cond_b

    .line 103
    const/4 v4, 0x0

    .line 29
    .local v4, "$i$a$-cache-ViewerScreenKt$ViewerScreen$showAddStream$2\\3\\103\\0":I
    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v3, v2, v6, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v3

    .line 103
    .end local v4    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$showAddStream$2\\3\\103\\0":I
    nop

    .line 104
    .local v3, "value\\2":Ljava/lang/Object;
    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 105
    nop

    .end local v3    # "value\\2":Ljava/lang/Object;
    goto :goto_6

    .line 106
    :cond_b
    move-object v3, v15

    .line 102
    :goto_6
    nop

    .line 101
    .end local v15    # "it\\1":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-ComposerKt$cache$1\\2\\101\\1":I
    nop

    .line 29
    .end local v5    # "invalid\\1":Z
    .end local v7    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v13    # "$i$f$cache\\1\\29":I
    move-object v13, v3

    check-cast v13, Landroidx/compose/runtime/MutableState;

    .local v13, "showAddStream$delegate":Landroidx/compose/runtime/MutableState;
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 31
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    .line 32
    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v3, v4, v5, v2}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    .line 33
    move/from16 v3, p3

    invoke-static {v3, v9, v3, v5}, Landroidx/compose/foundation/ScrollKt;->rememberScrollState(ILandroidx/compose/runtime/Composer;II)Landroidx/compose/foundation/ScrollState;

    move-result-object v16

    const/16 v20, 0xe

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v15 .. v21}, Landroidx/compose/foundation/ScrollKt;->verticalScroll$default(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollState;ZLandroidx/compose/foundation/gestures/FlingBehavior;ZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 31
    move-object v15, v9

    .local v15, "$composer\\4":Landroidx/compose/runtime/Composer;
    move/from16 v24, v3

    .local v24, "$changed\\4":I
    move-object v3, v4

    .local v3, "modifier\\4":Landroidx/compose/ui/Modifier;
    const/16 v25, 0x0

    .line 107
    .local v25, "$i$f$Column\\4\\31":I
    const v4, -0x1cd0f17e

    const-string v5, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo"

    invoke-static {v15, v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 108
    sget-object v4, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v4}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v4

    .line 109
    .local v4, "verticalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v5, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v5

    .line 112
    .local v5, "horizontalAlignment\\4":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v6, v24, 0x3

    and-int/lit8 v6, v6, 0xe

    shr-int/lit8 v7, v24, 0x3

    and-int/lit8 v7, v7, 0x70

    or-int/2addr v6, v7

    invoke-static {v4, v5, v15, v6}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v6

    .local v6, "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v7, v24, 0x3

    and-int/lit8 v7, v7, 0x70

    .line 113
    move/from16 v26, v7

    .local v26, "$changed\\5":I
    const/16 v27, 0x0

    .line 114
    .local v27, "$i$f$Layout\\5\\113":I
    const v7, -0x4ee9b9da

    const-string v2, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v15, v7, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 115
    const/4 v2, 0x0

    invoke-static {v15, v2}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v28

    .line 116
    .local v28, "compositeKeyHash\\5":I
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v2

    .line 117
    .local v2, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v15, v3}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v7

    .line 119
    .local v7, "materialized\\5":Landroidx/compose/ui/Modifier;
    sget-object v17, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v17

    move-object/from16 p3, v3

    .end local v3    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .local p3, "modifier\\4":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v3, v26, 0x6

    and-int/lit16 v3, v3, 0x380

    move-object/from16 v18, v4

    .end local v4    # "verticalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v18, "verticalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    const/4 v4, 0x6

    or-int/2addr v3, v4

    .line 118
    move/from16 v29, v3

    .local v29, "$changed\\6":I
    move-object/from16 v3, v17

    .local v3, "factory\\6":Lkotlin/jvm/functions/Function0;
    const/16 v30, 0x0

    .line 120
    .local v30, "$i$f$ReusableComposeNode\\6\\118":I
    move/from16 v17, v4

    const v4, -0x2942ffcf

    move-object/from16 v19, v5

    .end local v5    # "horizontalAlignment\\4":Landroidx/compose/ui/Alignment$Horizontal;
    .local v19, "horizontalAlignment\\4":Landroidx/compose/ui/Alignment$Horizontal;
    const-string v5, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v15, v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 121
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v4

    instance-of v4, v4, Landroidx/compose/runtime/Applier;

    if-nez v4, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 122
    :cond_c
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 123
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 124
    invoke-interface {v15, v3}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_7

    .line 126
    :cond_d
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 128
    :goto_7
    invoke-static {v15}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .local v4, "$this$Layout_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 129
    .local v5, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    sget-object v20, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v21, v3

    .end local v3    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .local v21, "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v20 .. v20}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v4, v6, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 130
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v4, v2, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 132
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    .local v3, "block\\8":Lkotlin/jvm/functions/Function2;
    const/16 v20, 0x0

    .line 133
    .local v20, "$i$f$set-impl\\8\\132":I
    move-object/from16 v22, v4

    .local v22, "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    const/16 v23, 0x0

    .line 134
    .local v23, "$i$a$-with-Updater$set$1\\9\\133\\8":I
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v31

    if-nez v31, :cond_f

    move-object/from16 v31, v2

    .end local v2    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v31, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move/from16 v32, v5

    .end local v5    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    .local v32, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_8

    :cond_e
    move-object/from16 v5, v22

    goto :goto_9

    .end local v31    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v32    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    .restart local v2    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v5    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    :cond_f
    move-object/from16 v31, v2

    move/from16 v32, v5

    .line 135
    .end local v2    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v5    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    .restart local v31    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v32    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    :goto_8
    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v5, v22

    .end local v22    # "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    .local v5, "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 136
    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2, v3}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 138
    :goto_9
    nop

    .line 133
    .end local v5    # "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    .end local v23    # "$i$a$-with-Updater$set$1\\9\\133\\8":I
    nop

    .line 138
    nop

    .line 139
    .end local v3    # "block\\8":Lkotlin/jvm/functions/Function2;
    .end local v20    # "$i$f$set-impl\\8\\132":I
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v4, v7, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 140
    nop

    .line 128
    .end local v4    # "$this$Layout_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .end local v32    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\128\\5":I
    nop

    .line 141
    shr-int/lit8 v2, v29, 0x6

    and-int/lit8 v32, v2, 0xe

    .local v32, "$changed\\10":I
    move-object v2, v15

    .local v2, "$composer\\10":Landroidx/compose/runtime/Composer;
    const/16 v33, 0x0

    .line 142
    .local v33, "$i$a$-Layout-ColumnKt$Column$1\\10\\141\\4":I
    const v3, -0x16ef5699

    const-string v4, "C88@4444L9:Column.kt#2w3rfo"

    invoke-static {v2, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v3, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v4, v24, 0x6

    and-int/lit8 v4, v4, 0x70

    or-int/lit8 v34, v4, 0x6

    .local v34, "$changed\\11":I
    check-cast v3, Landroidx/compose/foundation/layout/ColumnScope;

    .local v3, "$this$ViewerScreen_u24lambda_u2441\\11":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v35, v3

    .end local v3    # "$this$ViewerScreen_u24lambda_u2441\\11":Landroidx/compose/foundation/layout/ColumnScope;
    .local v35, "$this$ViewerScreen_u24lambda_u2441\\11":Landroidx/compose/foundation/layout/ColumnScope;
    move-object v5, v2

    .local v5, "$composer\\11":Landroidx/compose/runtime/Composer;
    const/16 v47, 0x0

    .line 35
    .local v47, "$i$a$-Column-ViewerScreenKt$ViewerScreen$1\\11\\142\\0":I
    const v3, 0x6f925d7f

    const-string v4, "C34@1484L61,38@1693L27,39@1744L24,40@1790L48,35@1554L295,42@1858L29,48@2137L327,55@2490L2,56@2522L82,57@2627L2,43@1896L744,59@2649L30,64@2862L24,65@2911L57,60@2688L291,67@2988L30,70@3104L20,71@3149L56,72@3234L64,73@3327L74,74@3431L70,75@3530L27,68@3027L541,77@3577L30:ViewerScreen.kt#hh6uce"

    invoke-static {v5, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    shr-int/lit8 v3, v10, 0x3

    and-int/lit8 v3, v3, 0x70

    move-object v4, v7

    .end local v7    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .local v4, "materialized\\5":Landroidx/compose/ui/Modifier;
    const/4 v7, 0x4

    move-object/from16 v20, v4

    .end local v4    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .local v20, "materialized\\5":Landroidx/compose/ui/Modifier;
    const/4 v4, 0x0

    move-object/from16 v48, p3

    move-object/from16 v55, v2

    move-object/from16 v51, v6

    move v2, v14

    move/from16 v14, v17

    move-object/from16 v49, v18

    move-object/from16 v50, v19

    move-object/from16 v53, v20

    move-object/from16 v54, v21

    move-object/from16 v52, v31

    const/16 v31, 0x0

    move v6, v3

    move-object/from16 v3, p2

    .end local v6    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v14    # "proxyOn":Z
    .end local v18    # "verticalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v19    # "horizontalAlignment\\4":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v20    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .end local v21    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .end local v31    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local p3    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .local v2, "proxyOn":Z
    .local v48, "modifier\\4":Landroidx/compose/ui/Modifier;
    .local v49, "verticalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v50, "horizontalAlignment\\4":Landroidx/compose/ui/Alignment$Horizontal;
    .local v51, "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v52, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v53, "materialized\\5":Landroidx/compose/ui/Modifier;
    .local v54, "factory\\6":Lkotlin/jvm/functions/Function0;
    .local v55, "$composer\\10":Landroidx/compose/runtime/Composer;
    invoke-static/range {v2 .. v7}, Lcom/dpan/kickmultiviewer/ui/components/HeaderKt;->AppHeader(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 37
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getAccounts()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter\\12":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 143
    .local v6, "$i$f$filter\\12\\37":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination\\13":Ljava/util/Collection;
    move-object/from16 v16, v4

    .local v16, "$this$filterTo\\13":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 144
    .local v17, "$i$f$filterTo\\13\\143":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_a
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_11

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element\\13":Ljava/lang/Object;
    move-object/from16 v20, v14

    check-cast v20, Lcom/dpan/kickmultiviewer/data/Account;

    .local v20, "it\\14":Lcom/dpan/kickmultiviewer/data/Account;
    const/16 v21, 0x0

    .line 37
    .local v21, "$i$a$-filter-ViewerScreenKt$ViewerScreen$1$1\\14\\144\\11":I
    move/from16 p3, v2

    .end local v2    # "proxyOn":Z
    .local p3, "proxyOn":Z
    invoke-virtual/range {v20 .. v20}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v22, v4

    .end local v4    # "$this$filter\\12":Ljava/lang/Iterable;
    .local v22, "$this$filter\\12":Ljava/lang/Iterable;
    const-string v4, "seed-marker"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    .line 144
    .end local v20    # "it\\14":Lcom/dpan/kickmultiviewer/data/Account;
    .end local v21    # "$i$a$-filter-ViewerScreenKt$ViewerScreen$1$1\\14\\144\\11":I
    if-nez v2, :cond_10

    invoke-interface {v7, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_10
    move/from16 v2, p3

    move-object/from16 v4, v22

    const/4 v14, 0x6

    goto :goto_a

    .line 145
    .end local v14    # "element\\13":Ljava/lang/Object;
    .end local v22    # "$this$filter\\12":Ljava/lang/Iterable;
    .end local p3    # "proxyOn":Z
    .restart local v2    # "proxyOn":Z
    .restart local v4    # "$this$filter\\12":Ljava/lang/Iterable;
    :cond_11
    move/from16 p3, v2

    move-object/from16 v22, v4

    .end local v2    # "proxyOn":Z
    .end local v4    # "$this$filter\\12":Ljava/lang/Iterable;
    .end local v7    # "destination\\13":Ljava/util/Collection;
    .end local v16    # "$this$filterTo\\13":Ljava/lang/Iterable;
    .end local v17    # "$i$f$filterTo\\13\\143":I
    .restart local v22    # "$this$filter\\12":Ljava/lang/Iterable;
    .restart local p3    # "proxyOn":Z
    move-object/from16 v36, v7

    check-cast v36, Ljava/util/List;

    .line 143
    nop

    .line 38
    .end local v6    # "$i$f$filter\\12\\37":I
    .end local v22    # "$this$filter\\12":Ljava/lang/Iterable;
    if-eqz v11, :cond_12

    invoke-virtual {v11}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v37, v2

    goto :goto_b

    :cond_12
    move-object/from16 v37, v31

    .line 39
    :goto_b
    const v2, 0x562e14f4

    invoke-static {v5, v2, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\15":Z
    move-object v4, v5

    .local v4, "$this$cache\\15":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 146
    .local v6, "$i$f$cache\\15\\39":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\15":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 147
    .local v14, "$i$a$-let-ComposerKt$cache$1\\16\\146\\15":I
    if-nez v2, :cond_14

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v17, v2

    .end local v2    # "invalid\\15":Z
    .local v17, "invalid\\15":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v7, v2, :cond_13

    goto :goto_c

    .line 151
    :cond_13
    move-object v2, v7

    goto :goto_d

    .line 147
    .end local v17    # "invalid\\15":Z
    .restart local v2    # "invalid\\15":Z
    :cond_14
    move/from16 v17, v2

    .line 148
    .end local v2    # "invalid\\15":Z
    .restart local v17    # "invalid\\15":Z
    :goto_c
    const/4 v2, 0x0

    .line 39
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$2\\17\\148\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$2\\17\\148\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$2\\17\\148\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda4;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 148
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$2\\17\\148\\11":I
    nop

    .line 149
    .local v2, "value\\16":Ljava/lang/Object;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 150
    nop

    .line 147
    .end local v2    # "value\\16":Ljava/lang/Object;
    :goto_d
    nop

    .line 146
    .end local v7    # "it\\15":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-ComposerKt$cache$1\\16\\146\\15":I
    nop

    .line 39
    .end local v4    # "$this$cache\\15":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\15\\39":I
    .end local v17    # "invalid\\15":Z
    move-object/from16 v38, v2

    check-cast v38, Lkotlin/jvm/functions/Function1;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 40
    const v2, 0x562e1b51

    invoke-static {v5, v2, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\18":Z
    move-object v4, v5

    .local v4, "$this$cache\\18":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 152
    .local v6, "$i$f$cache\\18\\40":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\18":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 153
    .local v14, "$i$a$-let-ComposerKt$cache$1\\19\\152\\18":I
    if-nez v2, :cond_16

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v17, v2

    .end local v2    # "invalid\\18":Z
    .local v17, "invalid\\18":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v7, v2, :cond_15

    goto :goto_e

    .line 157
    :cond_15
    move-object v2, v7

    goto :goto_f

    .line 153
    .end local v17    # "invalid\\18":Z
    .restart local v2    # "invalid\\18":Z
    :cond_16
    move/from16 v17, v2

    .line 154
    .end local v2    # "invalid\\18":Z
    .restart local v17    # "invalid\\18":Z
    :goto_e
    const/4 v2, 0x0

    .line 40
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$3\\20\\154\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$3\\20\\154\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$3\\20\\154\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda13;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda13;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 154
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$3\\20\\154\\11":I
    nop

    .line 155
    .local v2, "value\\19":Ljava/lang/Object;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 156
    nop

    .line 153
    .end local v2    # "value\\19":Ljava/lang/Object;
    :goto_f
    nop

    .line 152
    .end local v7    # "it\\18":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-ComposerKt$cache$1\\19\\152\\18":I
    nop

    .line 40
    .end local v4    # "$this$cache\\18":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\18\\40":I
    .end local v17    # "invalid\\18":Z
    move-object/from16 v39, v2

    check-cast v39, Lkotlin/jvm/functions/Function1;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 41
    const v2, 0x562e2129

    invoke-static {v5, v2, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    .local v2, "invalid\\21":Z
    move-object v4, v5

    .local v4, "$this$cache\\21":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 158
    .local v6, "$i$f$cache\\21\\41":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\21":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 159
    .local v14, "$i$a$-let-ComposerKt$cache$1\\22\\158\\21":I
    if-nez v2, :cond_18

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v17, v2

    .end local v2    # "invalid\\21":Z
    .local v17, "invalid\\21":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v7, v2, :cond_17

    goto :goto_10

    .line 163
    :cond_17
    move-object v2, v7

    goto :goto_11

    .line 159
    .end local v17    # "invalid\\21":Z
    .restart local v2    # "invalid\\21":Z
    :cond_18
    move/from16 v17, v2

    .line 160
    .end local v2    # "invalid\\21":Z
    .restart local v17    # "invalid\\21":Z
    :goto_10
    const/4 v2, 0x0

    .line 41
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$4\\23\\160\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$4\\23\\160\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$4\\23\\160\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda14;

    invoke-direct {v2, v1, v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda14;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/ui/MainUiState;)V

    .line 160
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$4\\23\\160\\11":I
    nop

    .line 161
    .local v2, "value\\22":Ljava/lang/Object;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 162
    nop

    .line 159
    .end local v2    # "value\\22":Ljava/lang/Object;
    :goto_11
    nop

    .line 158
    .end local v7    # "it\\21":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-ComposerKt$cache$1\\22\\158\\21":I
    nop

    .line 41
    .end local v4    # "$this$cache\\21":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\21\\41":I
    .end local v17    # "invalid\\21":Z
    move-object/from16 v40, v2

    check-cast v40, Lkotlin/jvm/functions/Function0;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 36
    const/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x20

    move-object/from16 v42, v5

    .end local v5    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v42, "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-static/range {v36 .. v44}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;->TabBar(Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 43
    .end local v42    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v5    # "$composer\\11":Landroidx/compose/runtime/Composer;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/16 v4, 0x8

    .local v4, "$this$dp\\24":I
    const/4 v6, 0x0

    .line 164
    .local v6, "$i$f$getDp\\24\\43":I
    int-to-float v7, v4

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 43
    .end local v4    # "$this$dp\\24":I
    .end local v6    # "$i$f$getDp\\24\\43":I
    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/4 v14, 0x6

    invoke-static {v2, v5, v14}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 45
    if-eqz v11, :cond_19

    invoke-virtual {v11}, Lcom/dpan/kickmultiviewer/data/Account;->getChannelUrl()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1a

    :cond_19
    const-string v2, "https://player.kick.com/"

    .line 46
    :cond_1a
    const-string v4, "_none"

    if-eqz v11, :cond_1b

    invoke-virtual {v11}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1c

    :cond_1b
    move-object v6, v4

    .line 47
    :cond_1c
    nop

    .line 48
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getSettings()Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getProxyEnabledGlobally()Z

    move-result v7

    .line 49
    const v14, 0x562e4da0

    invoke-static {v5, v14, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v11}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v14

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v16

    or-int v14, v14, v16

    .local v14, "invalid\\25":Z
    move-object/from16 v16, v5

    .local v16, "$this$cache\\25":Landroidx/compose/runtime/Composer;
    const/16 v18, 0x0

    .line 165
    .local v18, "$i$f$cache\\25\\49":I
    move-object/from16 v19, v2

    invoke-interface/range {v16 .. v16}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .local v2, "it\\25":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 166
    .local v20, "$i$a$-let-ComposerKt$cache$1\\26\\165\\25":I
    if-nez v14, :cond_1e

    sget-object v21, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 v36, v4

    invoke-virtual/range {v21 .. v21}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v4

    if-ne v2, v4, :cond_1d

    goto :goto_12

    .line 170
    :cond_1d
    move-object/from16 v21, v2

    move-object/from16 v4, v16

    goto :goto_13

    .line 166
    :cond_1e
    move-object/from16 v36, v4

    .line 167
    :goto_12
    const/4 v4, 0x0

    .line 49
    .local v4, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$5\\27\\167\\11":I
    move-object/from16 v21, v2

    .end local v2    # "it\\25":Ljava/lang/Object;
    .local v21, "it\\25":Ljava/lang/Object;
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda15;

    invoke-direct {v2, v11, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda15;-><init>(Lcom/dpan/kickmultiviewer/data/Account;Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 167
    .end local v4    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$5\\27\\167\\11":I
    nop

    .line 168
    .local v2, "value\\26":Ljava/lang/Object;
    move-object/from16 v4, v16

    .end local v16    # "$this$cache\\25":Landroidx/compose/runtime/Composer;
    .local v4, "$this$cache\\25":Landroidx/compose/runtime/Composer;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 169
    nop

    .line 166
    .end local v2    # "value\\26":Ljava/lang/Object;
    :goto_13
    nop

    .line 165
    .end local v20    # "$i$a$-let-ComposerKt$cache$1\\26\\165\\25":I
    .end local v21    # "it\\25":Ljava/lang/Object;
    nop

    .line 49
    .end local v4    # "$this$cache\\25":Landroidx/compose/runtime/Composer;
    .end local v14    # "invalid\\25":Z
    .end local v18    # "$i$f$cache\\25\\49":I
    move-object/from16 v16, v2

    check-cast v16, Lkotlin/jvm/functions/Function1;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 56
    const v2, 0x562e787b

    invoke-static {v5, v2, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v2, 0x0

    .local v2, "invalid\\28":Z
    move-object v4, v5

    .local v4, "$this$cache\\28":Landroidx/compose/runtime/Composer;
    const/4 v14, 0x0

    .line 171
    .local v14, "$i$f$cache\\28\\56":I
    move/from16 v18, v2

    .end local v2    # "invalid\\28":Z
    .local v18, "invalid\\28":Z
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .local v2, "it\\28":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 172
    .local v20, "$i$a$-let-ComposerKt$cache$1\\29\\171\\28":I
    sget-object v21, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 v22, v6

    invoke-virtual/range {v21 .. v21}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v2, v6, :cond_1f

    .line 173
    const/4 v6, 0x0

    .local v6, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$6\\30\\173\\11":I
    new-instance v21, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda16;

    invoke-direct/range {v21 .. v21}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda16;-><init>()V

    .end local v6    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$6\\30\\173\\11":I
    move-object/from16 v6, v21

    .line 174
    .local v6, "value\\29":Ljava/lang/Object;
    invoke-interface {v4, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 175
    nop

    .end local v6    # "value\\29":Ljava/lang/Object;
    goto :goto_14

    .line 176
    :cond_1f
    move-object v6, v2

    .line 172
    :goto_14
    nop

    .line 171
    .end local v2    # "it\\28":Ljava/lang/Object;
    .end local v20    # "$i$a$-let-ComposerKt$cache$1\\29\\171\\28":I
    nop

    .line 56
    .end local v4    # "$this$cache\\28":Landroidx/compose/runtime/Composer;
    .end local v14    # "$i$f$cache\\28\\56":I
    .end local v18    # "invalid\\28":Z
    check-cast v6, Lkotlin/jvm/functions/Function0;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 57
    const v2, 0x562e7ccb

    invoke-static {v5, v2, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\31":Z
    move-object v4, v5

    .local v4, "$this$cache\\31":Landroidx/compose/runtime/Composer;
    const/4 v14, 0x0

    .line 177
    .local v14, "$i$f$cache\\31\\57":I
    move/from16 v18, v2

    .end local v2    # "invalid\\31":Z
    .local v18, "invalid\\31":Z
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .local v2, "it\\31":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 178
    .local v20, "$i$a$-let-ComposerKt$cache$1\\32\\177\\31":I
    if-nez v18, :cond_21

    sget-object v21, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 v23, v6

    invoke-virtual/range {v21 .. v21}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v2, v6, :cond_20

    goto :goto_15

    .line 182
    :cond_20
    move-object/from16 v21, v2

    goto :goto_16

    .line 178
    :cond_21
    move-object/from16 v23, v6

    .line 179
    :goto_15
    const/4 v6, 0x0

    .line 57
    .local v6, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$7\\33\\179\\11":I
    move-object/from16 v21, v2

    .end local v2    # "it\\31":Ljava/lang/Object;
    .local v21, "it\\31":Ljava/lang/Object;
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda17;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda17;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 179
    .end local v6    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$7\\33\\179\\11":I
    nop

    .line 180
    .local v2, "value\\32":Ljava/lang/Object;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 181
    nop

    .line 178
    .end local v2    # "value\\32":Ljava/lang/Object;
    :goto_16
    nop

    .line 177
    .end local v20    # "$i$a$-let-ComposerKt$cache$1\\32\\177\\31":I
    .end local v21    # "it\\31":Ljava/lang/Object;
    nop

    .line 57
    .end local v4    # "$this$cache\\31":Landroidx/compose/runtime/Composer;
    .end local v14    # "$i$f$cache\\31\\57":I
    .end local v18    # "invalid\\31":Z
    move-object/from16 v18, v2

    check-cast v18, Lkotlin/jvm/functions/Function0;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 58
    const v2, 0x562e899b

    invoke-static {v5, v2, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v2, 0x0

    .local v2, "invalid\\34":Z
    move-object v4, v5

    .local v4, "$this$cache\\34":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 183
    .local v6, "$i$f$cache\\34\\58":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v14

    .local v14, "it\\34":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 184
    .local v20, "$i$a$-let-ComposerKt$cache$1\\35\\183\\34":I
    sget-object v21, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v37, v2

    .end local v2    # "invalid\\34":Z
    .local v37, "invalid\\34":Z
    invoke-virtual/range {v21 .. v21}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v14, v2, :cond_22

    .line 185
    const/4 v2, 0x0

    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$8\\36\\185\\11":I
    new-instance v21, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda18;

    invoke-direct/range {v21 .. v21}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda18;-><init>()V

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$8\\36\\185\\11":I
    move-object/from16 v2, v21

    .line 186
    .local v2, "value\\35":Ljava/lang/Object;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 187
    nop

    .end local v2    # "value\\35":Ljava/lang/Object;
    goto :goto_17

    .line 188
    :cond_22
    move-object v2, v14

    .line 184
    :goto_17
    nop

    .line 183
    .end local v14    # "it\\34":Ljava/lang/Object;
    .end local v20    # "$i$a$-let-ComposerKt$cache$1\\35\\183\\34":I
    nop

    .line 58
    .end local v4    # "$this$cache\\34":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\34\\58":I
    .end local v37    # "invalid\\34":Z
    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 44
    const/16 v20, 0x0

    move-object v4, v13

    move-object/from16 v13, v22

    .end local v13    # "showAddStream$delegate":Landroidx/compose/runtime/MutableState;
    .local v4, "showAddStream$delegate":Landroidx/compose/runtime/MutableState;
    const/high16 v22, 0xc30000

    move-object/from16 v6, v23

    const/16 v23, 0x100

    move/from16 v14, p3

    move-object/from16 v21, v5

    move-object/from16 v17, v6

    move-object v5, v12

    move-object/from16 v12, v19

    const/4 v6, 0x6

    move-object/from16 v19, v2

    move-object v2, v15

    move v15, v7

    .end local v5    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .end local v15    # "$composer\\4":Landroidx/compose/runtime/Composer;
    .end local p3    # "proxyOn":Z
    .local v2, "$composer\\4":Landroidx/compose/runtime/Composer;
    .local v14, "proxyOn":Z
    .local v21, "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-static/range {v12 .. v23}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar(Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 60
    move-object/from16 v7, v21

    .end local v21    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\11":Landroidx/compose/runtime/Composer;
    sget-object v12, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v12, Landroidx/compose/ui/Modifier;

    const/16 v13, 0xa

    .local v13, "$this$dp\\37":I
    const/4 v15, 0x0

    .line 189
    .local v15, "$i$f$getDp\\37\\60":I
    int-to-float v6, v13

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 60
    .end local v13    # "$this$dp\\37":I
    .end local v15    # "$i$f$getDp\\37\\60":I
    invoke-static {v12, v6}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v6

    const/4 v12, 0x6

    invoke-static {v6, v7, v12}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 62
    if-eqz v11, :cond_23

    invoke-virtual {v11}, Lcom/dpan/kickmultiviewer/data/Account;->getWatching()Ljava/util/List;

    move-result-object v6

    move-object/from16 v31, v6

    :cond_23
    if-nez v31, :cond_24

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v31

    .line 63
    :cond_24
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getSettings()Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getLayout()Lcom/dpan/kickmultiviewer/data/LayoutKind;

    move-result-object v37

    .line 64
    if-eqz v11, :cond_26

    invoke-virtual {v11}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_25

    goto :goto_18

    :cond_25
    move-object/from16 v38, v6

    goto :goto_19

    :cond_26
    :goto_18
    move-object/from16 v38, v36

    .line 65
    :goto_19
    const v6, 0x562ea711

    invoke-static {v7, v6, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v6, 0x0

    .local v6, "invalid\\38":Z
    move-object v12, v7

    .local v12, "$this$cache\\38":Landroidx/compose/runtime/Composer;
    const/4 v13, 0x0

    .line 190
    .local v13, "$i$f$cache\\38\\65":I
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v15

    .local v15, "it\\38":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 191
    .local v16, "$i$a$-let-ComposerKt$cache$1\\39\\190\\38":I
    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 p3, v2

    .end local v2    # "$composer\\4":Landroidx/compose/runtime/Composer;
    .local p3, "$composer\\4":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v15, v2, :cond_27

    .line 192
    const/4 v2, 0x0

    .line 65
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$9\\40\\192\\11":I
    move/from16 v18, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$9\\40\\192\\11":I
    .local v18, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$9\\40\\192\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda19;

    invoke-direct {v2, v4}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda19;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 192
    .end local v18    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$9\\40\\192\\11":I
    nop

    .line 193
    .local v2, "value\\39":Ljava/lang/Object;
    invoke-interface {v12, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 194
    nop

    .end local v2    # "value\\39":Ljava/lang/Object;
    goto :goto_1a

    .line 195
    :cond_27
    move-object v2, v15

    .line 191
    :goto_1a
    nop

    .line 190
    .end local v15    # "it\\38":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-ComposerKt$cache$1\\39\\190\\38":I
    nop

    .line 65
    .end local v6    # "invalid\\38":Z
    .end local v12    # "$this$cache\\38":Landroidx/compose/runtime/Composer;
    .end local v13    # "$i$f$cache\\38\\65":I
    move-object/from16 v39, v2

    check-cast v39, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 66
    const v2, 0x562ead52

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v11}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v2, v6

    .local v2, "invalid\\41":Z
    move-object v6, v7

    .local v6, "$this$cache\\41":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 196
    .local v12, "$i$f$cache\\41\\66":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\41":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 197
    .local v15, "$i$a$-let-ComposerKt$cache$1\\42\\196\\41":I
    if-nez v2, :cond_29

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\41":Z
    .local v18, "invalid\\41":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_28

    goto :goto_1b

    .line 201
    :cond_28
    move-object v2, v13

    goto :goto_1c

    .line 197
    .end local v18    # "invalid\\41":Z
    .restart local v2    # "invalid\\41":Z
    :cond_29
    move/from16 v18, v2

    .line 198
    .end local v2    # "invalid\\41":Z
    .restart local v18    # "invalid\\41":Z
    :goto_1b
    const/4 v2, 0x0

    .line 66
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$10\\43\\198\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$10\\43\\198\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$10\\43\\198\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda20;

    invoke-direct {v2, v11, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda20;-><init>(Lcom/dpan/kickmultiviewer/data/Account;Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 198
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$10\\43\\198\\11":I
    nop

    .line 199
    .local v2, "value\\42":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 200
    nop

    .line 197
    .end local v2    # "value\\42":Ljava/lang/Object;
    :goto_1c
    nop

    .line 196
    .end local v13    # "it\\41":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\42\\196\\41":I
    nop

    .line 66
    .end local v6    # "$this$cache\\41":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\41\\66":I
    .end local v18    # "invalid\\41":Z
    move-object/from16 v40, v2

    check-cast v40, Lkotlin/jvm/functions/Function1;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 61
    const/16 v41, 0x0

    const/16 v43, 0xc00

    const/16 v44, 0x20

    move-object/from16 v42, v7

    move-object/from16 v36, v31

    .end local v7    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v42    # "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-static/range {v36 .. v44}, Lcom/dpan/kickmultiviewer/ui/components/StreamGridKt;->StreamGrid(Ljava/util/List;Lcom/dpan/kickmultiviewer/data/LayoutKind;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 68
    .end local v42    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$composer\\11":Landroidx/compose/runtime/Composer;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/16 v6, 0xc

    .local v6, "$this$dp\\44":I
    const/4 v12, 0x0

    .line 202
    .local v12, "$i$f$getDp\\44\\68":I
    int-to-float v13, v6

    invoke-static {v13}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 68
    .end local v6    # "$this$dp\\44":I
    .end local v12    # "$i$f$getDp\\44\\68":I
    invoke-static {v2, v6}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/4 v12, 0x6

    invoke-static {v2, v7, v12}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 70
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getSettings()Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v36

    .line 71
    const v2, 0x562ec54d

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\45":Z
    move-object v6, v7

    .local v6, "$this$cache\\45":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 203
    .local v12, "$i$f$cache\\45\\71":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\45":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 204
    .local v15, "$i$a$-let-ComposerKt$cache$1\\46\\203\\45":I
    if-nez v2, :cond_2b

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\45":Z
    .local v18, "invalid\\45":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_2a

    goto :goto_1d

    .line 208
    :cond_2a
    move-object v2, v13

    goto :goto_1e

    .line 204
    .end local v18    # "invalid\\45":Z
    .restart local v2    # "invalid\\45":Z
    :cond_2b
    move/from16 v18, v2

    .line 205
    .end local v2    # "invalid\\45":Z
    .restart local v18    # "invalid\\45":Z
    :goto_1d
    const/4 v2, 0x0

    .line 71
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$11\\47\\205\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$11\\47\\205\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$11\\47\\205\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda21;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda21;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 205
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$11\\47\\205\\11":I
    nop

    .line 206
    .local v2, "value\\46":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 207
    nop

    .line 204
    .end local v2    # "value\\46":Ljava/lang/Object;
    :goto_1e
    nop

    .line 203
    .end local v13    # "it\\45":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\46\\203\\45":I
    nop

    .line 71
    .end local v6    # "$this$cache\\45":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\45\\71":I
    .end local v18    # "invalid\\45":Z
    move-object/from16 v37, v2

    check-cast v37, Lkotlin/jvm/functions/Function1;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 72
    const v2, 0x562ecb11

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\48":Z
    move-object v6, v7

    .local v6, "$this$cache\\48":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 209
    .local v12, "$i$f$cache\\48\\72":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\48":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 210
    .local v15, "$i$a$-let-ComposerKt$cache$1\\49\\209\\48":I
    if-nez v2, :cond_2d

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\48":Z
    .local v18, "invalid\\48":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_2c

    goto :goto_1f

    .line 214
    :cond_2c
    move-object v2, v13

    goto :goto_20

    .line 210
    .end local v18    # "invalid\\48":Z
    .restart local v2    # "invalid\\48":Z
    :cond_2d
    move/from16 v18, v2

    .line 211
    .end local v2    # "invalid\\48":Z
    .restart local v18    # "invalid\\48":Z
    :goto_1f
    const/4 v2, 0x0

    .line 72
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$12\\50\\211\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$12\\50\\211\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$12\\50\\211\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda5;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 211
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$12\\50\\211\\11":I
    nop

    .line 212
    .local v2, "value\\49":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 213
    nop

    .line 210
    .end local v2    # "value\\49":Ljava/lang/Object;
    :goto_20
    nop

    .line 209
    .end local v13    # "it\\48":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\49\\209\\48":I
    nop

    .line 72
    .end local v6    # "$this$cache\\48":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\48\\72":I
    .end local v18    # "invalid\\48":Z
    move-object/from16 v38, v2

    check-cast v38, Lkotlin/jvm/functions/Function1;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 73
    const v2, 0x562ed5b9

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\51":Z
    move-object v6, v7

    .local v6, "$this$cache\\51":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 215
    .local v12, "$i$f$cache\\51\\73":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\51":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 216
    .local v15, "$i$a$-let-ComposerKt$cache$1\\52\\215\\51":I
    if-nez v2, :cond_2f

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\51":Z
    .local v18, "invalid\\51":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_2e

    goto :goto_21

    .line 220
    :cond_2e
    move-object v2, v13

    goto :goto_22

    .line 216
    .end local v18    # "invalid\\51":Z
    .restart local v2    # "invalid\\51":Z
    :cond_2f
    move/from16 v18, v2

    .line 217
    .end local v2    # "invalid\\51":Z
    .restart local v18    # "invalid\\51":Z
    :goto_21
    const/4 v2, 0x0

    .line 73
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$13\\53\\217\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$13\\53\\217\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$13\\53\\217\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda6;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 217
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$13\\53\\217\\11":I
    nop

    .line 218
    .local v2, "value\\52":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 219
    nop

    .line 216
    .end local v2    # "value\\52":Ljava/lang/Object;
    :goto_22
    nop

    .line 215
    .end local v13    # "it\\51":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\52\\215\\51":I
    nop

    .line 73
    .end local v6    # "$this$cache\\51":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\51\\73":I
    .end local v18    # "invalid\\51":Z
    move-object/from16 v39, v2

    check-cast v39, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 74
    const v2, 0x562ee163

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\54":Z
    move-object v6, v7

    .local v6, "$this$cache\\54":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 221
    .local v12, "$i$f$cache\\54\\74":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\54":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 222
    .local v15, "$i$a$-let-ComposerKt$cache$1\\55\\221\\54":I
    if-nez v2, :cond_31

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\54":Z
    .local v18, "invalid\\54":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_30

    goto :goto_23

    .line 226
    :cond_30
    move-object v2, v13

    goto :goto_24

    .line 222
    .end local v18    # "invalid\\54":Z
    .restart local v2    # "invalid\\54":Z
    :cond_31
    move/from16 v18, v2

    .line 223
    .end local v2    # "invalid\\54":Z
    .restart local v18    # "invalid\\54":Z
    :goto_23
    const/4 v2, 0x0

    .line 74
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$14\\56\\223\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$14\\56\\223\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$14\\56\\223\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda7;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 223
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$14\\56\\223\\11":I
    nop

    .line 224
    .local v2, "value\\55":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 225
    nop

    .line 222
    .end local v2    # "value\\55":Ljava/lang/Object;
    :goto_24
    nop

    .line 221
    .end local v13    # "it\\54":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\55\\221\\54":I
    nop

    .line 74
    .end local v6    # "$this$cache\\54":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\54\\74":I
    .end local v18    # "invalid\\54":Z
    move-object/from16 v40, v2

    check-cast v40, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 75
    const v2, 0x562eee5f

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\57":Z
    move-object v6, v7

    .local v6, "$this$cache\\57":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 227
    .local v12, "$i$f$cache\\57\\75":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\57":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 228
    .local v15, "$i$a$-let-ComposerKt$cache$1\\58\\227\\57":I
    if-nez v2, :cond_33

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\57":Z
    .local v18, "invalid\\57":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_32

    goto :goto_25

    .line 232
    :cond_32
    move-object v2, v13

    goto :goto_26

    .line 228
    .end local v18    # "invalid\\57":Z
    .restart local v2    # "invalid\\57":Z
    :cond_33
    move/from16 v18, v2

    .line 229
    .end local v2    # "invalid\\57":Z
    .restart local v18    # "invalid\\57":Z
    :goto_25
    const/4 v2, 0x0

    .line 75
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$15\\59\\229\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$15\\59\\229\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$15\\59\\229\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda8;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda8;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 229
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$15\\59\\229\\11":I
    nop

    .line 230
    .local v2, "value\\58":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 231
    nop

    .line 228
    .end local v2    # "value\\58":Ljava/lang/Object;
    :goto_26
    nop

    .line 227
    .end local v13    # "it\\57":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\58\\227\\57":I
    nop

    .line 75
    .end local v6    # "$this$cache\\57":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\57\\75":I
    .end local v18    # "invalid\\57":Z
    move-object/from16 v41, v2

    check-cast v41, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 76
    const v2, 0x562efa94

    invoke-static {v7, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\60":Z
    move-object v6, v7

    .local v6, "$this$cache\\60":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 233
    .local v12, "$i$f$cache\\60\\76":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\60":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 234
    .local v15, "$i$a$-let-ComposerKt$cache$1\\61\\233\\60":I
    if-nez v2, :cond_35

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v18, v2

    .end local v2    # "invalid\\60":Z
    .local v18, "invalid\\60":Z
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v13, v2, :cond_34

    goto :goto_27

    .line 238
    :cond_34
    move-object v2, v13

    goto :goto_28

    .line 234
    .end local v18    # "invalid\\60":Z
    .restart local v2    # "invalid\\60":Z
    :cond_35
    move/from16 v18, v2

    .line 235
    .end local v2    # "invalid\\60":Z
    .restart local v18    # "invalid\\60":Z
    :goto_27
    const/4 v2, 0x0

    .line 76
    .local v2, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$16\\62\\235\\11":I
    move/from16 v16, v2

    .end local v2    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$16\\62\\235\\11":I
    .local v16, "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$16\\62\\235\\11":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda9;

    invoke-direct {v2, v1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda9;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)V

    .line 235
    .end local v16    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$1$16\\62\\235\\11":I
    nop

    .line 236
    .local v2, "value\\61":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 237
    nop

    .line 234
    .end local v2    # "value\\61":Ljava/lang/Object;
    :goto_28
    nop

    .line 233
    .end local v13    # "it\\60":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-ComposerKt$cache$1\\61\\233\\60":I
    nop

    .line 76
    .end local v6    # "$this$cache\\60":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\60\\76":I
    .end local v18    # "invalid\\60":Z
    move-object/from16 v42, v2

    check-cast v42, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 69
    const/16 v43, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x80

    move-object/from16 v44, v7

    .end local v7    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v44, "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-static/range {v36 .. v46}, Lcom/dpan/kickmultiviewer/ui/components/BottomToolbarKt;->BottomToolbar(Lcom/dpan/kickmultiviewer/data/AppSettings;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 78
    .end local v44    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$composer\\11":Landroidx/compose/runtime/Composer;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/16 v6, 0x18

    .local v6, "$this$dp\\63":I
    const/4 v12, 0x0

    .line 239
    .local v12, "$i$f$getDp\\63\\78":I
    int-to-float v13, v6

    invoke-static {v13}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 78
    .end local v6    # "$this$dp\\63":I
    .end local v12    # "$i$f$getDp\\63\\78":I
    invoke-static {v2, v6}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/4 v12, 0x6

    invoke-static {v2, v7, v12}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 35
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 79
    nop

    .line 142
    .end local v7    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .end local v34    # "$changed\\11":I
    .end local v35    # "$this$ViewerScreen_u24lambda_u2441\\11":Landroidx/compose/foundation/layout/ColumnScope;
    .end local v47    # "$i$a$-Column-ViewerScreenKt$ViewerScreen$1\\11\\142\\0":I
    invoke-static/range {v55 .. v55}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 141
    .end local v32    # "$changed\\10":I
    .end local v33    # "$i$a$-Layout-ColumnKt$Column$1\\10\\141\\4":I
    .end local v55    # "$composer\\10":Landroidx/compose/runtime/Composer;
    nop

    .line 240
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 120
    invoke-static/range {p3 .. p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 241
    nop

    .line 114
    .end local v29    # "$changed\\6":I
    .end local v30    # "$i$f$ReusableComposeNode\\6\\118":I
    .end local v54    # "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p3 .. p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 242
    nop

    .line 107
    .end local v26    # "$changed\\5":I
    .end local v27    # "$i$f$Layout\\5\\113":I
    .end local v28    # "compositeKeyHash\\5":I
    .end local v52    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v53    # "materialized\\5":Landroidx/compose/ui/Modifier;
    invoke-static/range {p3 .. p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 243
    nop

    .line 80
    .end local v24    # "$changed\\4":I
    .end local v25    # "$i$f$Column\\4\\31":I
    .end local v48    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .end local v49    # "verticalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v50    # "horizontalAlignment\\4":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v51    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local p3    # "$composer\\4":Landroidx/compose/runtime/Composer;
    invoke-static {v4}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    if-eqz v2, :cond_39

    if-eqz v11, :cond_39

    const v2, -0x5841daaf

    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "81@3706L25,82@3756L108,80@3665L210"

    invoke-static {v9, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 82
    const v2, -0x5daf8598

    invoke-static {v9, v2, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v2, 0x0

    .local v2, "invalid\\64":Z
    move-object v6, v9

    .local v6, "$this$cache\\64":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 244
    .local v7, "$i$f$cache\\64\\82":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it\\64":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 245
    .local v13, "$i$a$-let-ComposerKt$cache$1\\65\\244\\64":I
    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v12, v15, :cond_36

    .line 246
    const/4 v15, 0x0

    .line 82
    .local v15, "$i$a$-cache-ViewerScreenKt$ViewerScreen$2\\66\\246\\0":I
    move/from16 p3, v2

    .end local v2    # "invalid\\64":Z
    .local p3, "invalid\\64":Z
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda10;

    invoke-direct {v2, v4}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda10;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 246
    .end local v15    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$2\\66\\246\\0":I
    nop

    .line 247
    .local v2, "value\\65":Ljava/lang/Object;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 248
    nop

    .end local v2    # "value\\65":Ljava/lang/Object;
    goto :goto_29

    .line 249
    .end local p3    # "invalid\\64":Z
    .local v2, "invalid\\64":Z
    :cond_36
    move/from16 p3, v2

    .end local v2    # "invalid\\64":Z
    .restart local p3    # "invalid\\64":Z
    move-object v2, v12

    .line 245
    :goto_29
    nop

    .line 244
    .end local v12    # "it\\64":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1\\65\\244\\64":I
    nop

    .line 82
    .end local v6    # "$this$cache\\64":Landroidx/compose/runtime/Composer;
    .end local v7    # "$i$f$cache\\64\\82":I
    .end local p3    # "invalid\\64":Z
    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 83
    const v6, -0x5daf7f05

    invoke-static {v9, v6, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    invoke-interface {v9, v11}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    .local v5, "invalid\\67":Z
    move-object v6, v9

    .local v6, "$this$cache\\67":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 250
    .local v7, "$i$f$cache\\67\\83":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it\\67":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 251
    .local v13, "$i$a$-let-ComposerKt$cache$1\\68\\250\\67":I
    if-nez v5, :cond_38

    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v12, v15, :cond_37

    goto :goto_2a

    .line 255
    :cond_37
    move/from16 p3, v5

    move-object v5, v12

    goto :goto_2b

    .line 252
    :cond_38
    :goto_2a
    const/4 v15, 0x0

    .line 83
    .local v15, "$i$a$-cache-ViewerScreenKt$ViewerScreen$3\\69\\252\\0":I
    move/from16 p3, v5

    .end local v5    # "invalid\\67":Z
    .local p3, "invalid\\67":Z
    new-instance v5, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;

    invoke-direct {v5, v1, v11, v4}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda11;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/Account;Landroidx/compose/runtime/MutableState;)V

    .line 252
    .end local v15    # "$i$a$-cache-ViewerScreenKt$ViewerScreen$3\\69\\252\\0":I
    nop

    .line 253
    .local v5, "value\\68":Ljava/lang/Object;
    invoke-interface {v6, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 254
    nop

    .line 251
    .end local v5    # "value\\68":Ljava/lang/Object;
    :goto_2b
    nop

    .line 250
    .end local v12    # "it\\67":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1\\68\\250\\67":I
    nop

    .line 83
    .end local v6    # "$this$cache\\67":Landroidx/compose/runtime/Composer;
    .end local v7    # "$i$f$cache\\67\\83":I
    .end local p3    # "invalid\\67":Z
    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 81
    const/4 v12, 0x6

    invoke-static {v2, v5, v9, v12}, Lcom/dpan/kickmultiviewer/ui/components/AddStreamDialogKt;->AddStreamDialog(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 80
    goto :goto_2c

    :cond_39
    const v2, -0x58794d0d

    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    :goto_2c
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 89
    .end local v4    # "showAddStream$delegate":Landroidx/compose/runtime/MutableState;
    .end local v11    # "active":Lcom/dpan/kickmultiviewer/data/Account;
    .end local v14    # "proxyOn":Z
    :cond_3a
    :goto_2d
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v2

    if-eqz v2, :cond_3b

    new-instance v4, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0, v1, v3, v8}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda12;-><init>(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function0;I)V

    invoke-interface {v2, v4}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_3b
    return-void
.end method

.method private static final ViewerScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Z
    .locals 4
    .param p0, "$showAddStream$delegate"    # Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 29
    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "this_\\1":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v3, 0x0

    .line 259
    .local v3, "$i$f$getValue\\1\\29":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v1    # "this_\\1":Ljava/lang/Object;
    .end local v2    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v3    # "$i$f$getValue\\1\\29":I
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 29
    return v0
.end method

.method private static final ViewerScreen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V
    .locals 5
    .param p0, "$showAddStream$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p1, "<set-?>"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    .local v0, "this_\\1":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .local v2, "value\\1":Ljava/lang/Object;
    move-object v3, p0

    .local v3, "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    const/4 v4, 0x0

    .line 260
    .local v4, "$i$f$setValue\\1\\29":I
    invoke-interface {v3, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 261
    nop

    .line 29
    .end local v0    # "this_\\1":Ljava/lang/Object;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "value\\1":Ljava/lang/Object;
    .end local v3    # "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    .end local v4    # "$i$f$setValue\\1\\29":I
    return-void
.end method

.method static final ViewerScreen$lambda$41$lambda$12$lambda$11(Lcom/dpan/kickmultiviewer/data/Account;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;)Lkotlin/Unit;
    .locals 4
    .param p0, "$active"    # Lcom/dpan/kickmultiviewer/data/Account;
    .param p1, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p2, "v"    # Ljava/lang/String;

    const-string v0, "v"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    if-eqz p0, :cond_1

    .line 51
    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "http"

    const/4 v3, 0x0

    invoke-static {p2, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [C

    const/16 v1, 0x2f

    aput-char v1, v0, v3

    invoke-static {p2, v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://player.kick.com/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 52
    .local v0, "normalized":Ljava/lang/String;
    :goto_0
    invoke-virtual {p0}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->setChannelUrl(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;

    .line 53
    invoke-static {v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->parseChannelSlug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 262
    .local v1, "it\\1":Ljava/lang/String;
    const/4 v2, 0x0

    .line 53
    .local v2, "$i$a$-let-ViewerScreenKt$ViewerScreen$1$5$1$1\\1\\53\\0":I
    invoke-virtual {p0}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3, v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->addWatched(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;

    .line 55
    .end local v0    # "normalized":Ljava/lang/String;
    .end local v1    # "it\\1":Ljava/lang/String;
    .end local v2    # "$i$a$-let-ViewerScreenKt$ViewerScreen$1$5$1$1\\1\\53\\0":I
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$14$lambda$13()Lkotlin/Unit;
    .locals 1

    .line 56
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$17$lambda$16(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 57
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda22;-><init>()V

    invoke-virtual {p0, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->updateSettings(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$17$lambda$16$lambda$15(Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 17
    .param p0, "it"    # Lcom/dpan/kickmultiviewer/data/AppSettings;

    const-string v0, "it"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getProxyEnabledGlobally()Z

    move-result v0

    xor-int/lit8 v13, v0, 0x1

    const/16 v15, 0x17ff

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static/range {v1 .. v16}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v0

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$19$lambda$18()Lkotlin/Unit;
    .locals 1

    .line 58
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$21$lambda$20(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1
    .param p0, "$showAddStream$delegate"    # Landroidx/compose/runtime/MutableState;

    .line 65
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$24$lambda$23(Lcom/dpan/kickmultiviewer/data/Account;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;)Lkotlin/Unit;
    .locals 3
    .param p0, "$active"    # Lcom/dpan/kickmultiviewer/data/Account;
    .param p1, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p2, "slug"    # Ljava/lang/String;

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    if-eqz p0, :cond_0

    move-object v0, p0

    .line 262
    .local v0, "it\\1":Lcom/dpan/kickmultiviewer/data/Account;
    const/4 v1, 0x0

    .line 66
    .local v1, "$i$a$-let-ViewerScreenKt$ViewerScreen$1$10$1$1\\1\\66\\0":I
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->removeWatched(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;

    .end local v0    # "it\\1":Lcom/dpan/kickmultiviewer/data/Account;
    .end local v1    # "$i$a$-let-ViewerScreenKt$ViewerScreen$1$10$1$1\\1\\66\\0":I
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$26$lambda$25(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/LayoutKind;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p1, "it"    # Lcom/dpan/kickmultiviewer/data/LayoutKind;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0, p1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->setLayout(Lcom/dpan/kickmultiviewer/data/LayoutKind;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$29$lambda$28(Lcom/dpan/kickmultiviewer/ui/MainViewModel;F)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p1, "v"    # F

    .line 72
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda1;-><init>(F)V

    invoke-virtual {p0, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->updateSettings(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$29$lambda$28$lambda$27(FLcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 17
    .param p0, "$v"    # F
    .param p1, "it"    # Lcom/dpan/kickmultiviewer/data/AppSettings;

    const-string v0, "it"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    const/16 v15, 0x1ffe

    const/16 v16, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move/from16 v2, p0

    invoke-static/range {v1 .. v16}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v0

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$32$lambda$31(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 73
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->updateSettings(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$32$lambda$31$lambda$30(Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 17
    .param p0, "it"    # Lcom/dpan/kickmultiviewer/data/AppSettings;

    const-string v0, "it"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getSyncRefresh()Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    const/16 v15, 0x1ffd

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v1 .. v16}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v0

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$35$lambda$34(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 74
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->updateSettings(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$35$lambda$34$lambda$33(Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 17
    .param p0, "it"    # Lcom/dpan/kickmultiviewer/data/AppSettings;

    const-string v0, "it"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getMuteInactiveTabs()Z

    move-result v0

    xor-int/lit8 v4, v0, 0x1

    const/16 v15, 0x1ffb

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v1 .. v16}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v0

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$38$lambda$37(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 75
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->updateSettings(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$38$lambda$37$lambda$36(Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 17
    .param p0, "it"    # Lcom/dpan/kickmultiviewer/data/AppSettings;

    const-string v0, "it"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getAutoClaimDrops()Z

    move-result v0

    xor-int/lit8 v5, v0, 0x1

    const/16 v15, 0x1ff7

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v1 .. v16}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v0

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$40$lambda$39(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 76
    invoke-virtual {p0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->clearWatchedActive()Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$5$lambda$4(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p1, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0, p1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->setActiveAccount(Ljava/lang/String;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$7$lambda$6(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p1, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-virtual {p0, p1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->removeAccount(Ljava/lang/String;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$41$lambda$9$lambda$8(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/ui/MainUiState;)Lkotlin/Unit;
    .locals 3
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p1, "$state"    # Lcom/dpan/kickmultiviewer/ui/MainUiState;

    .line 41
    invoke-virtual {p1}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getAccounts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "akun_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->addAccount(Ljava/lang/String;)Lkotlinx/coroutines/Job;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$43$lambda$42(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1
    .param p0, "$showAddStream$delegate"    # Landroidx/compose/runtime/MutableState;

    .line 82
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$45$lambda$44(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/Account;Landroidx/compose/runtime/MutableState;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .param p0, "$vm"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .param p1, "$active"    # Lcom/dpan/kickmultiviewer/data/Account;
    .param p2, "$showAddStream$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p3, "slug"    # Ljava/lang/String;

    const-string v0, "slug"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p1}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p3}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->addWatched(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;

    .line 85
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    .line 86
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final ViewerScreen$lambda$46(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 1

    or-int/lit8 v0, p3, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v0

    invoke-static {p0, p1, p2, p4, v0}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final parseChannelSlug(Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p0, "url"    # Ljava/lang/String;

    .line 92
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 93
    .local v0, "s":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    new-array v2, v7, [C

    const/4 v8, 0x0

    const/16 v3, 0x2f

    aput-char v3, v2, v8

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter\\1":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 256
    .local v2, "$i$f$filter\\1\\93":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\2":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo\\2":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 257
    .local v5, "$i$f$filterTo\\2\\256":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\2":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/lang/String;

    .local v10, "it\\3":Ljava/lang/String;
    const/4 v11, 0x0

    .line 93
    .local v11, "$i$a$-filter-ViewerScreenKt$parseChannelSlug$parts$1\\3\\257\\0":I
    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    .line 257
    .end local v10    # "it\\3":Ljava/lang/String;
    .end local v11    # "$i$a$-filter-ViewerScreenKt$parseChannelSlug$parts$1\\3\\257\\0":I
    if-nez v12, :cond_0

    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 258
    .end local v9    # "element\\2":Ljava/lang/Object;
    :cond_1
    nop

    .end local v3    # "destination\\2":Ljava/util/Collection;
    .end local v4    # "$this$filterTo\\2":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo\\2\\256":I
    check-cast v3, Ljava/util/List;

    .line 256
    nop

    .line 93
    .end local v1    # "$this$filter\\1":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter\\1\\93":I
    nop

    .line 94
    .local v3, "parts":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    const/4 v4, 0x0

    if-ge v1, v2, :cond_2

    return-object v4

    .line 95
    :cond_2
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const-string v5, "kick"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v1, v5, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_3

    return-object v4

    .line 96
    :cond_3
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 97
    .local v1, "slug":Ljava/lang/String;
    const/4 v5, 0x6

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "login"

    aput-object v6, v5, v8

    const-string v6, "register"

    aput-object v6, v5, v7

    const-string v6, "popout"

    aput-object v6, v5, v2

    const/4 v2, 0x3

    const-string v6, "categories"

    aput-object v6, v5, v2

    const/4 v2, 0x4

    const-string v6, "video"

    aput-object v6, v5, v2

    const/4 v2, 0x5

    const-string v6, "videos"

    aput-object v6, v5, v2

    invoke-static {v5}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v4

    .line 98
    :cond_4
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "toLowerCase(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2
.end method
