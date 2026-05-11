.class public final Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;
.super Ljava/lang/Object;
.source "KickViewerRoot.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKickViewerRoot.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KickViewerRoot.kt\ncom/dpan/kickmultiviewer/ui/KickViewerRootKt\n+ 2 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 3 ViewModel.kt\nandroidx/lifecycle/viewmodel/compose/ViewModelKt__ViewModelKt\n+ 4 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 5 Box.kt\nandroidx/compose/foundation/layout/BoxKt\n+ 6 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 7 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 8 Composer.kt\nandroidx/compose/runtime/Updater\n+ 9 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 10 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 11 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,65:1\n77#2:66\n55#3,11:67\n1225#4,6:78\n1225#4,6:157\n1225#4,6:167\n71#5:84\n68#5,6:85\n74#5:119\n78#5:177\n79#6,6:91\n86#6,4:106\n90#6,2:116\n79#6,6:128\n86#6,4:143\n90#6,2:153\n94#6:165\n94#6:176\n368#7,9:97\n377#7:118\n368#7,9:134\n377#7:155\n378#7,2:163\n378#7,2:174\n4034#8,6:110\n4034#8,6:147\n149#9:120\n149#9:173\n86#10:121\n83#10,6:122\n89#10:156\n93#10:166\n81#11:178\n81#11:179\n107#11,2:180\n*S KotlinDebug\n*F\n+ 1 KickViewerRoot.kt\ncom/dpan/kickmultiviewer/ui/KickViewerRootKt\n*L\n32#1:66\n33#1:67,11\n35#1:78,6\n49#1:157,6\n58#1:167,6\n37#1:84\n37#1:85,6\n37#1:119\n37#1:177\n37#1:91,6\n37#1:106,4\n37#1:116,2\n42#1:128,6\n42#1:143,4\n42#1:153,2\n42#1:165\n37#1:176\n37#1:97,9\n37#1:118\n42#1:134,9\n42#1:155\n42#1:163,2\n37#1:174,2\n37#1:110,6\n42#1:147,6\n46#1:120\n61#1:173\n42#1:121\n42#1:122,6\n42#1:156\n42#1:166\n34#1:178\n35#1:179\n35#1:180,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001H\u0007\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0003\u00b2\u0006\n\u0010\u0004\u001a\u00020\u0005X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u0006\u001a\u00020\u0007X\u008a\u008e\u0002"
    }
    d2 = {
        "KickViewerRoot",
        "",
        "(Landroidx/compose/runtime/Composer;I)V",
        "app",
        "state",
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        "screen",
        "Lcom/dpan/kickmultiviewer/ui/components/Screen;"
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
.method public static final KickViewerRoot(Landroidx/compose/runtime/Composer;I)V
    .locals 59
    .param p0, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p1, "$changed"    # I

    .line 31
    move/from16 v0, p1

    const v1, -0x4a8db2e7

    move-object/from16 v2, p0

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .end local p0    # "$composer":Landroidx/compose/runtime/Composer;
    .local v2, "$composer":Landroidx/compose/runtime/Composer;
    const-string v3, "C(KickViewerRoot)31@1405L7,32@1441L53,33@1523L16,34@1558L42,39@1704L11,36@1606L940:KickViewerRoot.kt#r4hpj9"

    invoke-static {v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    if-nez v0, :cond_1

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v26, v2

    goto/16 :goto_c

    .line 31
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v4, "com.dpan.kickmultiviewer.ui.KickViewerRoot (KickViewerRoot.kt:30)"

    invoke-static {v1, v0, v3, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 32
    :cond_2
    invoke-static {}, Lcom/dpan/kickmultiviewer/data/AppContainerKt;->getLocalAppContainer()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v1

    check-cast v1, Landroidx/compose/runtime/CompositionLocal;

    .local v1, "this_\\1":Landroidx/compose/runtime/CompositionLocal;
    const/4 v3, 0x6

    .local v3, "$changed\\1":I
    move-object v4, v2

    .local v4, "$composer\\1":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 66
    .local v5, "$i$f$getCurrent\\1\\32":I
    const v6, 0x789c5f52

    const-string v7, "CC:CompositionLocal.kt#9igjgp"

    invoke-static {v4, v6, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 32
    .end local v1    # "this_\\1":Landroidx/compose/runtime/CompositionLocal;
    .end local v3    # "$changed\\1":I
    .end local v4    # "$composer\\1":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$getCurrent\\1\\32":I
    move-object v1, v6

    check-cast v1, Lcom/dpan/kickmultiviewer/data/AppContainer;

    .line 33
    .local v1, "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    new-instance v3, Lcom/dpan/kickmultiviewer/ui/MainViewModel$Factory;

    invoke-direct {v3, v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$Factory;-><init>(Lcom/dpan/kickmultiviewer/data/AppContainer;)V

    move-object v7, v3

    check-cast v7, Landroidx/lifecycle/ViewModelProvider$Factory;

    .local v7, "factory\\2":Landroidx/lifecycle/ViewModelProvider$Factory;
    const/4 v3, 0x0

    .local v3, "$changed\\2":I
    move-object v9, v2

    .local v9, "$composer\\2":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .local v12, "$i$f$viewModel\\2\\33":I
    const v4, 0x671a9c9b

    invoke-interface {v9, v4}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v4, "CC(viewModel)P(3,2,1)*54@2502L7,64@2877L63:ViewModel.kt#3tja67"

    invoke-static {v9, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 67
    sget-object v4, Landroidx/lifecycle/viewmodel/compose/LocalViewModelStoreOwner;->INSTANCE:Landroidx/lifecycle/viewmodel/compose/LocalViewModelStoreOwner;

    const/4 v13, 0x6

    invoke-virtual {v4, v9, v13}, Landroidx/lifecycle/viewmodel/compose/LocalViewModelStoreOwner;->getCurrent(Landroidx/compose/runtime/Composer;I)Landroidx/lifecycle/ViewModelStoreOwner;

    move-result-object v5

    if-eqz v5, :cond_11

    .line 70
    .local v5, "viewModelStoreOwner\\2":Landroidx/lifecycle/ViewModelStoreOwner;
    const/4 v6, 0x0

    .line 72
    .local v6, "key\\2":Ljava/lang/String;
    instance-of v4, v5, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;

    if-eqz v4, :cond_3

    .line 73
    move-object v4, v5

    check-cast v4, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;

    invoke-interface {v4}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v4

    move-object v8, v4

    goto :goto_1

    .line 75
    :cond_3
    sget-object v4, Landroidx/lifecycle/viewmodel/CreationExtras$Empty;->INSTANCE:Landroidx/lifecycle/viewmodel/CreationExtras$Empty;

    check-cast v4, Landroidx/lifecycle/viewmodel/CreationExtras;

    move-object v8, v4

    :goto_1
    nop

    .local v8, "extras\\2":Landroidx/lifecycle/viewmodel/CreationExtras;
    const-class v4, Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    invoke-static {v4}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v4

    .line 77
    shl-int/lit8 v10, v3, 0x3

    and-int/lit8 v10, v10, 0x70

    shl-int/lit8 v11, v3, 0x3

    and-int/lit16 v11, v11, 0x380

    or-int/2addr v10, v11

    shl-int/lit8 v11, v3, 0x3

    and-int/lit16 v11, v11, 0x1c00

    or-int/2addr v10, v11

    shl-int/lit8 v11, v3, 0x3

    const v14, 0xe000

    and-int/2addr v11, v14

    or-int/2addr v10, v11

    const/4 v11, 0x0

    invoke-static/range {v4 .. v11}, Landroidx/lifecycle/viewmodel/compose/ViewModelKt;->viewModel(Lkotlin/reflect/KClass;Landroidx/lifecycle/ViewModelStoreOwner;Ljava/lang/String;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;Landroidx/compose/runtime/Composer;II)Landroidx/lifecycle/ViewModel;

    move-result-object v4

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    .line 33
    .end local v3    # "$changed\\2":I
    .end local v5    # "viewModelStoreOwner\\2":Landroidx/lifecycle/ViewModelStoreOwner;
    .end local v6    # "key\\2":Ljava/lang/String;
    .end local v7    # "factory\\2":Landroidx/lifecycle/ViewModelProvider$Factory;
    .end local v8    # "extras\\2":Landroidx/lifecycle/viewmodel/CreationExtras;
    .end local v9    # "$composer\\2":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$viewModel\\2\\33":I
    move-object v3, v4

    check-cast v3, Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 34
    .local v3, "vm":Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    invoke-virtual {v3}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->getUiState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v4, v5, v2, v6, v7}, Landroidx/compose/runtime/SnapshotStateKt;->collectAsState(Lkotlinx/coroutines/flow/StateFlow;Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;II)Landroidx/compose/runtime/State;

    move-result-object v4

    .line 35
    .local v4, "state$delegate":Landroidx/compose/runtime/State;
    const v8, 0x22138743    # 1.9993822E-18f

    const-string v9, "CC(remember):KickViewerRoot.kt#9igjgp"

    invoke-static {v2, v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v8, 0x0

    .local v8, "invalid\\4":Z
    move-object v10, v2

    .local v10, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 78
    .local v11, "$i$f$cache\\4\\35":I
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it\\4":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 79
    .local v14, "$i$a$-let-ComposerKt$cache$1\\5\\78\\4":I
    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v12, v15, :cond_4

    .line 80
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-cache-KickViewerRootKt$KickViewerRoot$screen$2\\6\\80\\0":I
    move/from16 p0, v13

    sget-object v13, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Viewer:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    move/from16 v16, v6

    const/4 v6, 0x2

    invoke-static {v13, v5, v6, v5}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v6

    .line 80
    .end local v15    # "$i$a$-cache-KickViewerRootKt$KickViewerRoot$screen$2\\6\\80\\0":I
    nop

    .line 81
    .local v6, "value\\5":Ljava/lang/Object;
    invoke-interface {v10, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 82
    nop

    .end local v6    # "value\\5":Ljava/lang/Object;
    goto :goto_2

    .line 83
    :cond_4
    move/from16 v16, v6

    move/from16 p0, v13

    move-object v6, v12

    .line 79
    :goto_2
    nop

    .line 78
    .end local v12    # "it\\4":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-ComposerKt$cache$1\\5\\78\\4":I
    nop

    .line 35
    .end local v8    # "invalid\\4":Z
    .end local v10    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .end local v11    # "$i$f$cache\\4\\35":I
    check-cast v6, Landroidx/compose/runtime/MutableState;

    .local v6, "screen$delegate":Landroidx/compose/runtime/MutableState;
    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 38
    sget-object v8, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v8, Landroidx/compose/ui/Modifier;

    .line 39
    const/4 v10, 0x0

    invoke-static {v8, v10, v7, v5}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v17

    .line 40
    sget-object v8, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v11, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v8, v2, v11}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/material3/ColorScheme;->getBackground-0d7_KjU()J

    move-result-wide v18

    const/16 v21, 0x2

    const/16 v22, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 37
    nop

    .local v8, "modifier\\7":Landroidx/compose/ui/Modifier;
    move-object v11, v2

    .local v11, "$composer\\7":Landroidx/compose/runtime/Composer;
    move/from16 v12, v16

    .local v12, "$changed\\7":I
    const/4 v13, 0x0

    .line 84
    .local v13, "$i$f$Box\\7\\37":I
    const v14, 0x2bb5b5d7

    const-string v15, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo"

    invoke-static {v11, v14, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 85
    sget-object v14, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v14}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object v14

    .line 86
    .local v14, "contentAlignment\\7":Landroidx/compose/ui/Alignment;
    const/4 v15, 0x0

    .line 89
    .local v15, "propagateMinConstraints\\7":Z
    invoke-static {v14, v15}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v5

    .local v5, "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v18, v12, 0x3

    and-int/lit8 v18, v18, 0x70

    .line 90
    nop

    .local v18, "$changed\\8":I
    const/16 v19, 0x0

    .line 91
    .local v19, "$i$f$Layout\\8\\90":I
    const v7, -0x4ee9b9da

    const-string v10, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v11, v7, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 92
    move/from16 v7, v16

    invoke-static {v11, v7}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v23

    .line 93
    .local v23, "compositeKeyHash\\8":I
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v7

    .line 94
    .local v7, "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v24, v1

    .end local v1    # "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    .local v24, "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    invoke-static {v11, v8}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 96
    .local v1, "materialized\\8":Landroidx/compose/ui/Modifier;
    sget-object v25, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v25 .. v25}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v25

    move-object/from16 v26, v2

    .end local v2    # "$composer":Landroidx/compose/runtime/Composer;
    .local v26, "$composer":Landroidx/compose/runtime/Composer;
    shl-int/lit8 v2, v18, 0x6

    and-int/lit16 v2, v2, 0x380

    or-int/lit8 v2, v2, 0x6

    .line 95
    nop

    .local v2, "$changed\\9":I
    move-object/from16 v27, v25

    .local v27, "factory\\9":Lkotlin/jvm/functions/Function0;
    const/16 v25, 0x0

    .line 97
    .local v25, "$i$f$ReusableComposeNode\\9\\95":I
    move/from16 v28, v2

    .end local v2    # "$changed\\9":I
    .local v28, "$changed\\9":I
    const v2, -0x2942ffcf

    move-object/from16 v29, v4

    .end local v4    # "state$delegate":Landroidx/compose/runtime/State;
    .local v29, "state$delegate":Landroidx/compose/runtime/State;
    const-string v4, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v11, v2, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 98
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 99
    :cond_5
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 100
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 101
    move-object/from16 v2, v27

    .end local v27    # "factory\\9":Lkotlin/jvm/functions/Function0;
    .local v2, "factory\\9":Lkotlin/jvm/functions/Function0;
    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_3

    .line 103
    .end local v2    # "factory\\9":Lkotlin/jvm/functions/Function0;
    .restart local v27    # "factory\\9":Lkotlin/jvm/functions/Function0;
    :cond_6
    move-object/from16 v2, v27

    .end local v27    # "factory\\9":Lkotlin/jvm/functions/Function0;
    .restart local v2    # "factory\\9":Lkotlin/jvm/functions/Function0;
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 105
    :goto_3
    move-object/from16 v27, v2

    .end local v2    # "factory\\9":Lkotlin/jvm/functions/Function0;
    .restart local v27    # "factory\\9":Lkotlin/jvm/functions/Function0;
    invoke-static {v11}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .local v2, "$this$Layout_u24lambda_u240\\10":Landroidx/compose/runtime/Composer;
    const/16 v31, 0x0

    .line 106
    .local v31, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\10\\105\\8":I
    sget-object v32, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v33, v8

    .end local v8    # "modifier\\7":Landroidx/compose/ui/Modifier;
    .local v33, "modifier\\7":Landroidx/compose/ui/Modifier;
    invoke-virtual/range {v32 .. v32}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v8

    invoke-static {v2, v5, v8}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 107
    sget-object v8, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v8

    invoke-static {v2, v7, v8}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 109
    sget-object v8, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v8

    .local v8, "block\\11":Lkotlin/jvm/functions/Function2;
    const/16 v32, 0x0

    .line 110
    .local v32, "$i$f$set-impl\\11\\109":I
    move-object/from16 v34, v2

    .local v34, "$this$set_impl_u24lambda_u240\\11":Landroidx/compose/runtime/Composer;
    const/16 v35, 0x0

    .line 111
    .local v35, "$i$a$-with-Updater$set$1\\12\\110\\11":I
    invoke-interface/range {v34 .. v34}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v36

    if-nez v36, :cond_8

    move-object/from16 v36, v5

    .end local v5    # "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v36, "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-interface/range {v34 .. v34}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v37, v7

    .end local v7    # "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    .local v37, "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_4

    :cond_7
    move-object/from16 v7, v34

    goto :goto_5

    .end local v36    # "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v37    # "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v5    # "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v7    # "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_8
    move-object/from16 v36, v5

    move-object/from16 v37, v7

    .line 112
    .end local v5    # "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v7    # "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v36    # "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v37    # "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_4
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v7, v34

    .end local v34    # "$this$set_impl_u24lambda_u240\\11":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240\\11":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 113
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5, v8}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 115
    :goto_5
    nop

    .line 110
    .end local v7    # "$this$set_impl_u24lambda_u240\\11":Landroidx/compose/runtime/Composer;
    .end local v35    # "$i$a$-with-Updater$set$1\\12\\110\\11":I
    nop

    .line 115
    nop

    .line 116
    .end local v8    # "block\\11":Lkotlin/jvm/functions/Function2;
    .end local v32    # "$i$f$set-impl\\11\\109":I
    sget-object v5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v5

    invoke-static {v2, v1, v5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 117
    nop

    .line 105
    .end local v2    # "$this$Layout_u24lambda_u240\\10":Landroidx/compose/runtime/Composer;
    .end local v31    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\10\\105\\8":I
    nop

    .line 118
    shr-int/lit8 v2, v28, 0x6

    and-int/lit8 v2, v2, 0xe

    .local v2, "$changed\\13":I
    move-object v5, v11

    .local v5, "$composer\\13":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 119
    .local v7, "$i$a$-Layout-BoxKt$Box$1\\13\\118\\7":I
    const v8, -0x7ff519f7    # -1.000876E-39f

    move-object/from16 v31, v1

    .end local v1    # "materialized\\8":Landroidx/compose/ui/Modifier;
    .local v31, "materialized\\8":Landroidx/compose/ui/Modifier;
    const-string v1, "C73@3429L9:Box.kt#2w3rfo"

    invoke-static {v5, v8, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v1, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    shr-int/lit8 v8, v12, 0x6

    and-int/lit8 v8, v8, 0x70

    or-int/lit8 v8, v8, 0x6

    .local v8, "$changed\\14":I
    check-cast v1, Landroidx/compose/foundation/layout/BoxScope;

    .local v1, "$this$KickViewerRoot_u24lambda_u249\\14":Landroidx/compose/foundation/layout/BoxScope;
    move-object/from16 v41, v5

    .local v41, "$composer\\14":Landroidx/compose/runtime/Composer;
    const/16 v32, 0x0

    .line 42
    .local v32, "$i$a$-Box-KickViewerRootKt$KickViewerRoot$1\\14\\119\\0":I
    move-object/from16 v34, v1

    .end local v1    # "$this$KickViewerRoot_u24lambda_u249\\14":Landroidx/compose/foundation/layout/BoxScope;
    .local v34, "$this$KickViewerRoot_u24lambda_u249\\14":Landroidx/compose/foundation/layout/BoxScope;
    const v1, -0x35200af7    # -7338628.5f

    move/from16 v35, v2

    .end local v2    # "$changed\\13":I
    .local v35, "$changed\\13":I
    const-string v2, "C44@1866L10,41@1745L570,57@2388L15,59@2487L10,55@2324L216:KickViewerRoot.kt#r4hpj9"

    move-object/from16 v44, v5

    .end local v41    # "$composer\\14":Landroidx/compose/runtime/Composer;
    .local v5, "$composer\\14":Landroidx/compose/runtime/Composer;
    .local v44, "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-static {v5, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 43
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    .line 44
    move/from16 v17, v7

    move/from16 v20, v8

    const/4 v2, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    .end local v7    # "$i$a$-Layout-BoxKt$Box$1\\13\\118\\7":I
    .end local v8    # "$changed\\14":I
    .local v17, "$i$a$-Layout-BoxKt$Box$1\\13\\118\\7":I
    .local v20, "$changed\\14":I
    invoke-static {v1, v2, v7, v8}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 45
    sget-object v2, Landroidx/compose/foundation/layout/WindowInsets;->Companion:Landroidx/compose/foundation/layout/WindowInsets$Companion;

    move/from16 v7, p0

    invoke-static {v2, v5, v7}, Landroidx/compose/foundation/layout/WindowInsets_androidKt;->getSystemBars(Landroidx/compose/foundation/layout/WindowInsets$Companion;Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/WindowInsetsPaddingKt;->windowInsetsPadding(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;)Landroidx/compose/ui/Modifier;

    move-result-object v45

    .line 46
    const/16 v1, 0x4c

    .local v1, "$this$dp\\15":I
    const/4 v2, 0x0

    .line 120
    .local v2, "$i$f$getDp\\15\\46":I
    int-to-float v7, v1

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v49

    .line 46
    .end local v1    # "$this$dp\\15":I
    .end local v2    # "$i$f$getDp\\15\\46":I
    const/16 v50, 0x7

    const/16 v51, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    invoke-static/range {v45 .. v51}, Landroidx/compose/foundation/layout/PaddingKt;->padding-qDBjuR0$default(Landroidx/compose/ui/Modifier;FFFFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 42
    const/16 v16, 0x0

    move/from16 v2, v16

    .local v1, "modifier\\16":Landroidx/compose/ui/Modifier;
    .local v2, "$changed\\16":I
    move-object v7, v5

    .local v7, "$composer\\16":Landroidx/compose/runtime/Composer;
    const/4 v8, 0x0

    .line 121
    .local v8, "$i$f$Column\\16\\42":I
    move/from16 v21, v2

    .end local v2    # "$changed\\16":I
    .local v21, "$changed\\16":I
    const v2, -0x1cd0f17e

    move/from16 v38, v8

    .end local v8    # "$i$f$Column\\16\\42":I
    .local v38, "$i$f$Column\\16\\42":I
    const-string v8, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo"

    invoke-static {v7, v2, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 122
    sget-object v2, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v2}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v2

    .line 123
    .local v2, "verticalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v8, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v8

    .line 126
    .local v8, "horizontalAlignment\\16":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v39, v21, 0x3

    and-int/lit8 v39, v39, 0xe

    shr-int/lit8 v40, v21, 0x3

    and-int/lit8 v40, v40, 0x70

    move-object/from16 v45, v11

    .end local v11    # "$composer\\7":Landroidx/compose/runtime/Composer;
    .local v45, "$composer\\7":Landroidx/compose/runtime/Composer;
    or-int v11, v39, v40

    invoke-static {v2, v8, v7, v11}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v11

    .local v11, "measurePolicy\\16":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v39, v21, 0x3

    and-int/lit8 v39, v39, 0x70

    .line 127
    nop

    .local v39, "$changed\\17":I
    const/16 v40, 0x0

    .line 128
    .local v40, "$i$f$Layout\\17\\127":I
    move-object/from16 v41, v2

    const v2, -0x4ee9b9da

    .end local v2    # "verticalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v41, "verticalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    invoke-static {v7, v2, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 129
    const/4 v2, 0x0

    invoke-static {v7, v2}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v10

    .line 130
    .local v10, "compositeKeyHash\\17":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v2

    .line 131
    .local v2, "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v22, v8

    .end local v8    # "horizontalAlignment\\16":Landroidx/compose/ui/Alignment$Horizontal;
    .local v22, "horizontalAlignment\\16":Landroidx/compose/ui/Alignment$Horizontal;
    invoke-static {v7, v1}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 133
    .local v8, "materialized\\17":Landroidx/compose/ui/Modifier;
    sget-object v42, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v42 .. v42}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v42

    move-object/from16 v43, v1

    .end local v1    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .local v43, "modifier\\16":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v1, v39, 0x6

    and-int/lit16 v1, v1, 0x380

    const/16 v46, 0x6

    or-int/lit8 v1, v1, 0x6

    .line 132
    nop

    .local v1, "$changed\\18":I
    move-object/from16 v46, v42

    .local v46, "factory\\18":Lkotlin/jvm/functions/Function0;
    const/16 v42, 0x0

    .line 134
    .local v42, "$i$f$ReusableComposeNode\\18\\132":I
    move/from16 v47, v1

    const v1, -0x2942ffcf

    .end local v1    # "$changed\\18":I
    .local v47, "$changed\\18":I
    invoke-static {v7, v1, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 135
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v1

    instance-of v1, v1, Landroidx/compose/runtime/Applier;

    if-nez v1, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 136
    :cond_9
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 137
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 138
    move-object/from16 v1, v46

    .end local v46    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .local v1, "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7, v1}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_6

    .line 140
    .end local v1    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .restart local v46    # "factory\\18":Lkotlin/jvm/functions/Function0;
    :cond_a
    move-object/from16 v1, v46

    .end local v46    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .restart local v1    # "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 142
    :goto_6
    invoke-static {v7}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .local v4, "$this$Layout_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    const/16 v30, 0x0

    .line 143
    .local v30, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\19\\142\\17":I
    sget-object v46, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v48, v1

    .end local v1    # "factory\\18":Lkotlin/jvm/functions/Function0;
    .local v48, "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v46 .. v46}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v4, v11, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 144
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v4, v2, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 146
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    .local v1, "block\\20":Lkotlin/jvm/functions/Function2;
    const/16 v46, 0x0

    .line 147
    .local v46, "$i$f$set-impl\\20\\146":I
    move-object/from16 v49, v4

    .local v49, "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    const/16 v50, 0x0

    .line 148
    .local v50, "$i$a$-with-Updater$set$1\\21\\147\\20":I
    invoke-interface/range {v49 .. v49}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v51

    if-nez v51, :cond_c

    move-object/from16 v51, v2

    .end local v2    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .local v51, "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v49 .. v49}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v52, v7

    .end local v7    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .local v52, "$composer\\16":Landroidx/compose/runtime/Composer;
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_7

    :cond_b
    move-object/from16 v7, v49

    goto :goto_8

    .end local v51    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v52    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .restart local v2    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v7    # "$composer\\16":Landroidx/compose/runtime/Composer;
    :cond_c
    move-object/from16 v51, v2

    move-object/from16 v52, v7

    .line 149
    .end local v2    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v7    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .restart local v51    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v52    # "$composer\\16":Landroidx/compose/runtime/Composer;
    :goto_7
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v7, v49

    .end local v49    # "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 150
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2, v1}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 152
    :goto_8
    nop

    .line 147
    .end local v7    # "$this$set_impl_u24lambda_u240\\20":Landroidx/compose/runtime/Composer;
    .end local v50    # "$i$a$-with-Updater$set$1\\21\\147\\20":I
    nop

    .line 152
    nop

    .line 153
    .end local v1    # "block\\20":Lkotlin/jvm/functions/Function2;
    .end local v46    # "$i$f$set-impl\\20\\146":I
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v4, v8, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 154
    nop

    .line 142
    .end local v4    # "$this$Layout_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    .end local v30    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\19\\142\\17":I
    nop

    .line 155
    shr-int/lit8 v1, v47, 0x6

    and-int/lit8 v1, v1, 0xe

    .local v1, "$changed\\22":I
    move-object/from16 v2, v52

    .local v2, "$composer\\22":Landroidx/compose/runtime/Composer;
    const/4 v4, 0x0

    .line 156
    .local v4, "$i$a$-Layout-ColumnKt$Column$1\\22\\155\\16":I
    const v7, -0x16ef5699

    move/from16 v30, v1

    .end local v1    # "$changed\\22":I
    .local v30, "$changed\\22":I
    const-string v1, "C88@4444L9:Column.kt#2w3rfo"

    invoke-static {v2, v7, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v1, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v7, v21, 0x6

    and-int/lit8 v7, v7, 0x70

    const/16 v46, 0x6

    or-int/lit8 v7, v7, 0x6

    .local v7, "$changed\\23":I
    check-cast v1, Landroidx/compose/foundation/layout/ColumnScope;

    .local v1, "$this$KickViewerRoot_u24lambda_u249_u24lambda_u246\\23":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v46, v2

    .local v46, "$composer\\23":Landroidx/compose/runtime/Composer;
    const/16 v49, 0x0

    .line 48
    .local v49, "$i$a$-Column-KickViewerRootKt$KickViewerRoot$1$1\\23\\156\\14":I
    move-object/from16 v50, v1

    .end local v1    # "$this$KickViewerRoot_u24lambda_u249_u24lambda_u246\\23":Landroidx/compose/foundation/layout/ColumnScope;
    .local v50, "$this$KickViewerRoot_u24lambda_u249_u24lambda_u246\\23":Landroidx/compose/foundation/layout/ColumnScope;
    const v1, -0xef8d23b

    move-object/from16 v53, v2

    .end local v2    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .local v53, "$composer\\22":Landroidx/compose/runtime/Composer;
    const-string v2, "C:KickViewerRoot.kt#r4hpj9"

    move/from16 v54, v4

    move-object/from16 v4, v46

    .end local v46    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v4, "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v54, "$i$a$-Layout-ColumnKt$Column$1\\22\\155\\16":I
    invoke-static {v4, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {v6}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$2(Landroidx/compose/runtime/MutableState;)Lcom/dpan/kickmultiviewer/ui/components/Screen;

    move-result-object v1

    sget-object v2, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/ui/components/Screen;->ordinal()I

    move-result v1

    aget v1, v2, v1

    packed-switch v1, :pswitch_data_0

    const v1, 0x5a5b11fe

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    .line 53
    :pswitch_0
    const v1, 0x5a5b38ee

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "52@2266L25"

    invoke-static {v4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static/range {v29 .. v29}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$0(Landroidx/compose/runtime/State;)Lcom/dpan/kickmultiviewer/ui/MainUiState;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v3, v4, v2}, Lcom/dpan/kickmultiviewer/ui/screens/SettingsScreenKt;->SettingsScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v58, v7

    goto/16 :goto_a

    .line 52
    :pswitch_1
    const/4 v2, 0x0

    const v1, 0x5a5b3227

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "51@2212L18"

    invoke-static {v4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static/range {v29 .. v29}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$0(Landroidx/compose/runtime/State;)Lcom/dpan/kickmultiviewer/ui/MainUiState;

    move-result-object v1

    invoke-static {v1, v4, v2}, Lcom/dpan/kickmultiviewer/ui/screens/DropsScreenKt;->DropsScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v58, v7

    goto/16 :goto_a

    .line 51
    :pswitch_2
    const/4 v2, 0x0

    const v1, 0x5a5b2b4b

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "50@2157L22"

    invoke-static {v4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static/range {v29 .. v29}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$0(Landroidx/compose/runtime/State;)Lcom/dpan/kickmultiviewer/ui/MainUiState;

    move-result-object v1

    invoke-static {v1, v3, v4, v2}, Lcom/dpan/kickmultiviewer/ui/screens/ToolsScreenKt;->ToolsScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v58, v7

    goto :goto_a

    .line 50
    :pswitch_3
    const/4 v2, 0x0

    const v1, 0x5a5b240e

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "49@2099L25"

    invoke-static {v4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static/range {v29 .. v29}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$0(Landroidx/compose/runtime/State;)Lcom/dpan/kickmultiviewer/ui/MainUiState;

    move-result-object v1

    invoke-static {v1, v3, v4, v2}, Lcom/dpan/kickmultiviewer/ui/screens/AccountsScreenKt;->AccountsScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move/from16 v58, v7

    goto :goto_a

    .line 49
    :pswitch_4
    const v1, 0x5a5b16fb

    invoke-interface {v4, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "48@2034L28,48@1993L70"

    invoke-static {v4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static/range {v29 .. v29}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$0(Landroidx/compose/runtime/State;)Lcom/dpan/kickmultiviewer/ui/MainUiState;

    move-result-object v1

    const v2, 0x5a5b1bf1

    invoke-static {v4, v2, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v2, 0x0

    .local v2, "invalid\\24":Z
    move-object/from16 v16, v4

    .local v16, "$this$cache\\24":Landroidx/compose/runtime/Composer;
    const/16 v46, 0x0

    .line 157
    .local v46, "$i$f$cache\\24\\49":I
    move/from16 v55, v2

    .end local v2    # "invalid\\24":Z
    .local v55, "invalid\\24":Z
    invoke-interface/range {v16 .. v16}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .local v2, "it\\24":Ljava/lang/Object;
    const/16 v56, 0x0

    .line 158
    .local v56, "$i$a$-let-ComposerKt$cache$1\\25\\157\\24":I
    sget-object v57, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v58, v7

    .end local v7    # "$changed\\23":I
    .local v58, "$changed\\23":I
    invoke-virtual/range {v57 .. v57}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v2, v7, :cond_d

    .line 159
    const/4 v7, 0x0

    .line 49
    .local v7, "$i$a$-cache-KickViewerRootKt$KickViewerRoot$1$1$1\\26\\159\\23":I
    move-object/from16 v57, v2

    .end local v2    # "it\\24":Ljava/lang/Object;
    .local v57, "it\\24":Ljava/lang/Object;
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$$ExternalSyntheticLambda0;

    invoke-direct {v2, v6}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 159
    .end local v7    # "$i$a$-cache-KickViewerRootKt$KickViewerRoot$1$1$1\\26\\159\\23":I
    nop

    .line 160
    .local v2, "value\\25":Ljava/lang/Object;
    move-object/from16 v7, v16

    .end local v16    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    .local v7, "$this$cache\\24":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 161
    nop

    .end local v2    # "value\\25":Ljava/lang/Object;
    goto :goto_9

    .line 162
    .end local v7    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    .end local v57    # "it\\24":Ljava/lang/Object;
    .local v2, "it\\24":Ljava/lang/Object;
    .restart local v16    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    :cond_d
    move-object/from16 v57, v2

    move-object/from16 v7, v16

    .line 158
    .end local v2    # "it\\24":Ljava/lang/Object;
    .end local v16    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    .restart local v57    # "it\\24":Ljava/lang/Object;
    :goto_9
    nop

    .line 157
    .end local v56    # "$i$a$-let-ComposerKt$cache$1\\25\\157\\24":I
    .end local v57    # "it\\24":Ljava/lang/Object;
    nop

    .line 49
    .end local v7    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    .end local v46    # "$i$f$cache\\24\\49":I
    .end local v55    # "invalid\\24":Z
    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/16 v7, 0x180

    invoke-static {v1, v3, v2, v4, v7}, Lcom/dpan/kickmultiviewer/ui/screens/ViewerScreenKt;->ViewerScreen(Lcom/dpan/kickmultiviewer/ui/MainUiState;Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 48
    :goto_a
    invoke-static {v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 55
    nop

    .line 156
    .end local v4    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .end local v49    # "$i$a$-Column-KickViewerRootKt$KickViewerRoot$1$1\\23\\156\\14":I
    .end local v50    # "$this$KickViewerRoot_u24lambda_u249_u24lambda_u246\\23":Landroidx/compose/foundation/layout/ColumnScope;
    .end local v58    # "$changed\\23":I
    invoke-static/range {v53 .. v53}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 155
    .end local v30    # "$changed\\22":I
    .end local v53    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .end local v54    # "$i$a$-Layout-ColumnKt$Column$1\\22\\155\\16":I
    nop

    .line 163
    invoke-interface/range {v52 .. v52}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 134
    invoke-static/range {v52 .. v52}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 164
    nop

    .line 128
    .end local v42    # "$i$f$ReusableComposeNode\\18\\132":I
    .end local v47    # "$changed\\18":I
    .end local v48    # "factory\\18":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v52 .. v52}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 165
    nop

    .line 121
    .end local v8    # "materialized\\17":Landroidx/compose/ui/Modifier;
    .end local v10    # "compositeKeyHash\\17":I
    .end local v39    # "$changed\\17":I
    .end local v40    # "$i$f$Layout\\17\\127":I
    .end local v51    # "localMap\\17":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v52 .. v52}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 166
    nop

    .line 57
    .end local v11    # "measurePolicy\\16":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v21    # "$changed\\16":I
    .end local v22    # "horizontalAlignment\\16":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v38    # "$i$f$Column\\16\\42":I
    .end local v41    # "verticalArrangement\\16":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v43    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .end local v52    # "$composer\\16":Landroidx/compose/runtime/Composer;
    invoke-static {v6}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$2(Landroidx/compose/runtime/MutableState;)Lcom/dpan/kickmultiviewer/ui/components/Screen;

    move-result-object v38

    .line 58
    const v1, -0x7d956072

    invoke-static {v5, v1, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v1, 0x0

    .local v1, "invalid\\27":Z
    move-object v2, v5

    .local v2, "$this$cache\\27":Landroidx/compose/runtime/Composer;
    const/4 v4, 0x0

    .line 167
    .local v4, "$i$f$cache\\27\\58":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\27":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 168
    .local v8, "$i$a$-let-ComposerKt$cache$1\\28\\167\\27":I
    sget-object v9, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v9}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v9

    if-ne v7, v9, :cond_e

    .line 169
    const/4 v9, 0x0

    .line 58
    .local v9, "$i$a$-cache-KickViewerRootKt$KickViewerRoot$1$2\\29\\169\\14":I
    new-instance v10, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$$ExternalSyntheticLambda1;

    invoke-direct {v10, v6}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 169
    .end local v9    # "$i$a$-cache-KickViewerRootKt$KickViewerRoot$1$2\\29\\169\\14":I
    nop

    .line 170
    .local v10, "value\\28":Ljava/lang/Object;
    invoke-interface {v2, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 171
    nop

    .end local v10    # "value\\28":Ljava/lang/Object;
    goto :goto_b

    .line 172
    :cond_e
    move-object v10, v7

    .line 168
    :goto_b
    nop

    .line 167
    .end local v7    # "it\\27":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-ComposerKt$cache$1\\28\\167\\27":I
    nop

    .line 58
    .end local v1    # "invalid\\27":Z
    .end local v2    # "$this$cache\\27":Landroidx/compose/runtime/Composer;
    .end local v4    # "$i$f$cache\\27\\58":I
    move-object/from16 v39, v10

    check-cast v39, Lkotlin/jvm/functions/Function1;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 59
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    .line 60
    sget-object v2, Landroidx/compose/foundation/layout/WindowInsets;->Companion:Landroidx/compose/foundation/layout/WindowInsets$Companion;

    const/4 v7, 0x6

    invoke-static {v2, v5, v7}, Landroidx/compose/foundation/layout/WindowInsets_androidKt;->getSystemBars(Landroidx/compose/foundation/layout/WindowInsets$Companion;Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/WindowInsetsPaddingKt;->windowInsetsPadding(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 61
    const/4 v2, 0x0

    .local v2, "$this$dp\\30":I
    const/4 v4, 0x0

    .line 173
    .local v4, "$i$f$getDp\\30\\61":I
    int-to-float v7, v2

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 61
    .end local v2    # "$this$dp\\30":I
    .end local v4    # "$i$f$getDp\\30\\61":I
    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v40

    .line 56
    const/16 v42, 0x30

    const/16 v43, 0x0

    move-object/from16 v41, v5

    .end local v5    # "$composer\\14":Landroidx/compose/runtime/Composer;
    .local v41, "$composer\\14":Landroidx/compose/runtime/Composer;
    invoke-static/range {v38 .. v43}, Lcom/dpan/kickmultiviewer/ui/components/BottomNavKt;->BottomNav(Lcom/dpan/kickmultiviewer/ui/components/Screen;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    .line 42
    .end local v41    # "$composer\\14":Landroidx/compose/runtime/Composer;
    .restart local v5    # "$composer\\14":Landroidx/compose/runtime/Composer;
    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 63
    nop

    .line 119
    .end local v5    # "$composer\\14":Landroidx/compose/runtime/Composer;
    .end local v20    # "$changed\\14":I
    .end local v32    # "$i$a$-Box-KickViewerRootKt$KickViewerRoot$1\\14\\119\\0":I
    .end local v34    # "$this$KickViewerRoot_u24lambda_u249\\14":Landroidx/compose/foundation/layout/BoxScope;
    invoke-static/range {v44 .. v44}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 118
    .end local v17    # "$i$a$-Layout-BoxKt$Box$1\\13\\118\\7":I
    .end local v35    # "$changed\\13":I
    .end local v44    # "$composer\\13":Landroidx/compose/runtime/Composer;
    nop

    .line 174
    invoke-interface/range {v45 .. v45}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 97
    invoke-static/range {v45 .. v45}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 175
    nop

    .line 91
    .end local v25    # "$i$f$ReusableComposeNode\\9\\95":I
    .end local v27    # "factory\\9":Lkotlin/jvm/functions/Function0;
    .end local v28    # "$changed\\9":I
    invoke-static/range {v45 .. v45}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 176
    nop

    .line 84
    .end local v18    # "$changed\\8":I
    .end local v19    # "$i$f$Layout\\8\\90":I
    .end local v23    # "compositeKeyHash\\8":I
    .end local v31    # "materialized\\8":Landroidx/compose/ui/Modifier;
    .end local v37    # "localMap\\8":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v45 .. v45}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 177
    nop

    .end local v12    # "$changed\\7":I
    .end local v13    # "$i$f$Box\\7\\37":I
    .end local v14    # "contentAlignment\\7":Landroidx/compose/ui/Alignment;
    .end local v15    # "propagateMinConstraints\\7":Z
    .end local v33    # "modifier\\7":Landroidx/compose/ui/Modifier;
    .end local v36    # "measurePolicy\\7":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v45    # "$composer\\7":Landroidx/compose/runtime/Composer;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 64
    .end local v3    # "vm":Lcom/dpan/kickmultiviewer/ui/MainViewModel;
    .end local v6    # "screen$delegate":Landroidx/compose/runtime/MutableState;
    .end local v24    # "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    .end local v29    # "state$delegate":Landroidx/compose/runtime/State;
    :cond_f
    :goto_c
    invoke-interface/range {v26 .. v26}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v1

    if-eqz v1, :cond_10

    new-instance v2, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-interface {v1, v2}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_10
    return-void

    .line 67
    .end local v26    # "$composer":Landroidx/compose/runtime/Composer;
    .local v1, "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    .local v2, "$composer":Landroidx/compose/runtime/Composer;
    .local v3, "$changed\\2":I
    .local v7, "factory\\2":Landroidx/lifecycle/ViewModelProvider$Factory;
    .local v9, "$composer\\2":Landroidx/compose/runtime/Composer;
    .local v12, "$i$f$viewModel\\2\\33":I
    :cond_11
    move-object/from16 v24, v1

    move-object/from16 v26, v2

    .end local v1    # "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    .end local v2    # "$composer":Landroidx/compose/runtime/Composer;
    .restart local v24    # "container":Lcom/dpan/kickmultiviewer/data/AppContainer;
    .restart local v26    # "$composer":Landroidx/compose/runtime/Composer;
    const/4 v1, 0x0

    .line 68
    .local v1, "$i$a$-checkNotNull-ViewModelKt__ViewModelKt$viewModel$1\\3\\67\\2":I
    nop

    .line 67
    .end local v1    # "$i$a$-checkNotNull-ViewModelKt__ViewModelKt$viewModel$1\\3\\67\\2":I
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "No ViewModelStoreOwner was provided via LocalViewModelStoreOwner"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final KickViewerRoot$lambda$0(Landroidx/compose/runtime/State;)Lcom/dpan/kickmultiviewer/ui/MainUiState;
    .locals 4
    .param p0, "$state$delegate"    # Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
            ">;)",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;"
        }
    .end annotation

    .line 34
    const/4 v0, 0x0

    .local v0, "this_\\1":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    move-object v2, p0

    .local v2, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v3, 0x0

    .line 178
    .local v3, "$i$f$getValue\\1\\34":I
    invoke-interface {v2}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "this_\\1":Ljava/lang/Object;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v3    # "$i$f$getValue\\1\\34":I
    check-cast v0, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    .line 34
    return-object v0
.end method

.method static final KickViewerRoot$lambda$10(ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 1

    or-int/lit8 v0, p0, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v0

    invoke-static {p1, v0}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final KickViewerRoot$lambda$2(Landroidx/compose/runtime/MutableState;)Lcom/dpan/kickmultiviewer/ui/components/Screen;
    .locals 4
    .param p0, "$screen$delegate"    # Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/dpan/kickmultiviewer/ui/components/Screen;",
            ">;)",
            "Lcom/dpan/kickmultiviewer/ui/components/Screen;"
        }
    .end annotation

    .line 35
    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "this_\\1":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v3, 0x0

    .line 179
    .local v3, "$i$f$getValue\\1\\35":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v1    # "this_\\1":Ljava/lang/Object;
    .end local v2    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v3    # "$i$f$getValue\\1\\35":I
    check-cast v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    .line 35
    return-object v0
.end method

.method private static final KickViewerRoot$lambda$3(Landroidx/compose/runtime/MutableState;Lcom/dpan/kickmultiviewer/ui/components/Screen;)V
    .locals 5
    .param p0, "$screen$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p1, "<set-?>"    # Lcom/dpan/kickmultiviewer/ui/components/Screen;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/dpan/kickmultiviewer/ui/components/Screen;",
            ">;",
            "Lcom/dpan/kickmultiviewer/ui/components/Screen;",
            ")V"
        }
    .end annotation

    .line 35
    const/4 v0, 0x0

    .local v0, "this_\\1":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    move-object v2, p1

    .local v2, "value\\1":Ljava/lang/Object;
    move-object v3, p0

    .local v3, "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    const/4 v4, 0x0

    .line 180
    .local v4, "$i$f$setValue\\1\\35":I
    invoke-interface {v3, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 181
    nop

    .line 35
    .end local v0    # "this_\\1":Ljava/lang/Object;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "value\\1":Ljava/lang/Object;
    .end local v3    # "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    .end local v4    # "$i$f$setValue\\1\\35":I
    return-void
.end method

.method static final KickViewerRoot$lambda$9$lambda$6$lambda$5$lambda$4(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1
    .param p0, "$screen$delegate"    # Landroidx/compose/runtime/MutableState;

    .line 49
    sget-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Settings:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    invoke-static {p0, v0}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$3(Landroidx/compose/runtime/MutableState;Lcom/dpan/kickmultiviewer/ui/components/Screen;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final KickViewerRoot$lambda$9$lambda$8$lambda$7(Landroidx/compose/runtime/MutableState;Lcom/dpan/kickmultiviewer/ui/components/Screen;)Lkotlin/Unit;
    .locals 1
    .param p0, "$screen$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p1, "it"    # Lcom/dpan/kickmultiviewer/ui/components/Screen;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-static {p0, p1}, Lcom/dpan/kickmultiviewer/ui/KickViewerRootKt;->KickViewerRoot$lambda$3(Landroidx/compose/runtime/MutableState;Lcom/dpan/kickmultiviewer/ui/components/Screen;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
