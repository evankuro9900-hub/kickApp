.class public final Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt;
.super Ljava/lang/Object;
.source "LoginSheet.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLoginSheet.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LoginSheet.kt\ncom/dpan/kickmultiviewer/ui/components/LoginSheetKt\n+ 2 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 3 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 4 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 5 Composer.kt\nandroidx/compose/runtime/Updater\n+ 6 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 7 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 8 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 9 Box.kt\nandroidx/compose/foundation/layout/BoxKt\n*L\n1#1,76:1\n86#2:77\n83#2,6:78\n89#2:112\n86#2:150\n83#2,6:151\n89#2:185\n93#2:189\n93#2:289\n79#3,6:84\n86#3,4:99\n90#3,2:109\n79#3,6:121\n86#3,4:136\n90#3,2:146\n79#3,6:157\n86#3,4:172\n90#3,2:182\n94#3:188\n79#3,6:205\n86#3,4:220\n90#3,2:230\n94#3:236\n94#3:240\n79#3,6:252\n86#3,4:267\n90#3,2:277\n94#3:283\n94#3:288\n368#4,9:90\n377#4:111\n368#4,9:127\n377#4:148\n368#4,9:163\n377#4:184\n378#4,2:186\n368#4,9:211\n377#4:232\n378#4,2:234\n378#4,2:238\n368#4,9:258\n377#4:279\n378#4,2:281\n378#4,2:286\n4034#5,6:103\n4034#5,6:140\n4034#5,6:176\n4034#5,6:224\n4034#5,6:271\n149#6:113\n149#6:190\n149#6:197\n149#6:242\n149#6:243\n149#6:244\n149#6:285\n99#7:114\n96#7,6:115\n102#7:149\n106#7:241\n1225#8,6:191\n71#9:198\n68#9,6:199\n74#9:233\n78#9:237\n71#9:245\n68#9,6:246\n74#9:280\n78#9:284\n*S KotlinDebug\n*F\n+ 1 LoginSheet.kt\ncom/dpan/kickmultiviewer/ui/components/LoginSheetKt\n*L\n36#1:77\n36#1:78,6\n36#1:112\n47#1:150\n47#1:151,6\n47#1:185\n47#1:189\n36#1:289\n36#1:84,6\n36#1:99,4\n36#1:109,2\n41#1:121,6\n41#1:136,4\n41#1:146,2\n47#1:157,6\n47#1:172,4\n47#1:182,2\n47#1:188\n51#1:205,6\n51#1:220,4\n51#1:230,2\n51#1:236\n41#1:240\n61#1:252,6\n61#1:267,4\n61#1:277,2\n61#1:283\n36#1:288\n36#1:90,9\n36#1:111\n41#1:127,9\n41#1:148\n47#1:163,9\n47#1:184\n47#1:186,2\n51#1:211,9\n51#1:232\n51#1:234,2\n41#1:238,2\n61#1:258,9\n61#1:279\n61#1:281,2\n36#1:286,2\n36#1:103,6\n41#1:140,6\n47#1:176,6\n51#1:224,6\n61#1:271,6\n44#1:113\n53#1:190\n56#1:197\n64#1:242\n66#1:243\n68#1:244\n72#1:285\n41#1:114\n41#1:115,6\n41#1:149\n41#1:241\n55#1:191,6\n51#1:198\n51#1:199,6\n51#1:233\n51#1:237\n61#1:245\n61#1:246,6\n61#1:280\n61#1:284\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a#\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u0005H\u0007\u00a2\u0006\u0002\u0010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "LoginSheet",
        "",
        "accountId",
        "",
        "onClose",
        "Lkotlin/Function0;",
        "(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V",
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
.method public static final LoginSheet(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
    .locals 11
    .param p0, "accountId"    # Ljava/lang/String;
    .param p1, "onClose"    # Lkotlin/jvm/functions/Function0;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)V"
        }
    .end annotation

    const-string v0, "accountId"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClose"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    const v0, -0x5907a204

    invoke-interface {p2, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v4

    .end local p2    # "$composer":Landroidx/compose/runtime/Composer;
    .local v4, "$composer":Landroidx/compose/runtime/Composer;
    const-string p2, "C(LoginSheet)34@1462L1858,31@1340L1980:LoginSheet.kt#f7o7xb"

    invoke-static {v4, p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move p2, p3

    .local p2, "$dirty":I
    and-int/lit8 v1, p3, 0x6

    if-nez v1, :cond_1

    invoke-interface {v4, p0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr p2, v1

    :cond_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-interface {v4, p1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_1

    :cond_2
    const/16 v1, 0x10

    :goto_1
    or-int/2addr p2, v1

    :cond_3
    and-int/lit8 v1, p2, 0x13

    const/16 v2, 0x12

    if-ne v1, v2, :cond_5

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_2

    .line 30
    :cond_4
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v1, p1

    goto :goto_3

    .line 31
    :cond_5
    :goto_2
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, -0x1

    const-string v2, "com.dpan.kickmultiviewer.ui.components.LoginSheet (LoginSheet.kt:30)"

    invoke-static {v0, p2, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 33
    :cond_6
    nop

    .line 34
    new-instance v2, Landroidx/compose/ui/window/DialogProperties;

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Landroidx/compose/ui/window/DialogProperties;-><init>(ZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 35
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p0}, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;Ljava/lang/String;)V

    const/16 v1, 0x36

    const v3, 0x39a7b1c5

    const/4 v5, 0x1

    invoke-static {v3, v5, v0, v4, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function2;

    shr-int/lit8 v0, p2, 0x3

    and-int/lit8 v0, v0, 0xe

    or-int/lit16 v5, v0, 0x1b0

    .line 32
    move-object v1, p1

    .end local p1    # "onClose":Lkotlin/jvm/functions/Function0;
    .local v1, "onClose":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v1 .. v6}, Landroidx/compose/ui/window/AndroidDialog_androidKt;->Dialog(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/window/DialogProperties;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 75
    :cond_7
    :goto_3
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object p1

    if-eqz p1, :cond_8

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v1, p3}, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;I)V

    invoke-interface {p1, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_8
    return-void
.end method

.method static final LoginSheet$lambda$6(Lkotlin/jvm/functions/Function0;Ljava/lang/String;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 136
    .param p0, "$onClose"    # Lkotlin/jvm/functions/Function0;
    .param p1, "$accountId"    # Ljava/lang/String;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "C38@1585L11,35@1472L1842:LoginSheet.kt#f7o7xb"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_12

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v5, "com.dpan.kickmultiviewer.ui.components.LoginSheet.<anonymous> (LoginSheet.kt:35)"

    const v6, 0x39a7b1c5

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 37
    :cond_2
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    .line 38
    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v3, v5, v6, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 39
    sget-object v3, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v9, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v3, v1, v9}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/compose/material3/ColorScheme;->getBackground-0d7_KjU()J

    move-result-wide v9

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 36
    nop

    .local v3, "modifier\\1":Landroidx/compose/ui/Modifier;
    const/4 v8, 0x0

    move v9, v8

    .local v9, "$changed\\1":I
    move-object/from16 v10, p2

    .local v10, "$composer\\1":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 77
    .local v11, "$i$f$Column\\1\\36":I
    const v12, -0x1cd0f17e

    const-string v13, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo"

    invoke-static {v10, v12, v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 78
    sget-object v14, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v14}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v14

    .line 79
    .local v14, "verticalArrangement\\1":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v15, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v15}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v15

    .line 82
    .local v15, "horizontalAlignment\\1":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v16, v9, 0x3

    and-int/lit8 v16, v16, 0xe

    shr-int/lit8 v17, v9, 0x3

    and-int/lit8 v17, v17, 0x70

    or-int v4, v16, v17

    invoke-static {v14, v15, v10, v4}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v4

    .local v4, "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v16, v9, 0x3

    and-int/lit8 v16, v16, 0x70

    .line 83
    nop

    .local v16, "$changed\\2":I
    const/16 v17, 0x0

    .line 84
    .local v17, "$i$f$Layout\\2\\83":I
    const v12, -0x4ee9b9da

    const-string v5, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v10, v12, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 85
    invoke-static {v10, v8}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v21

    .line 86
    .local v21, "compositeKeyHash\\2":I
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v8

    .line 87
    .local v8, "localMap\\2":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v10, v3}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v12

    .line 89
    .local v12, "materialized\\2":Landroidx/compose/ui/Modifier;
    sget-object v24, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v24 .. v24}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v24

    shl-int/lit8 v6, v16, 0x6

    and-int/lit16 v6, v6, 0x380

    const/4 v7, 0x6

    or-int/2addr v6, v7

    .line 88
    move-object/from16 v25, v24

    .local v6, "$changed\\3":I
    .local v25, "factory\\3":Lkotlin/jvm/functions/Function0;
    const/16 v24, 0x0

    .line 90
    .local v24, "$i$f$ReusableComposeNode\\3\\88":I
    move/from16 v26, v7

    const v7, -0x2942ffcf

    const-string v1, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v10, v7, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 91
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v7

    instance-of v7, v7, Landroidx/compose/runtime/Applier;

    if-nez v7, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 92
    :cond_3
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 93
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 94
    move-object/from16 v7, v25

    .end local v25    # "factory\\3":Lkotlin/jvm/functions/Function0;
    .local v7, "factory\\3":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10, v7}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 96
    .end local v7    # "factory\\3":Lkotlin/jvm/functions/Function0;
    .restart local v25    # "factory\\3":Lkotlin/jvm/functions/Function0;
    :cond_4
    move-object/from16 v7, v25

    .end local v25    # "factory\\3":Lkotlin/jvm/functions/Function0;
    .restart local v7    # "factory\\3":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 98
    :goto_1
    invoke-static {v10}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .local v2, "$this$Layout_u24lambda_u240\\4":Landroidx/compose/runtime/Composer;
    const/16 v25, 0x0

    .line 99
    .local v25, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\4\\98\\2":I
    sget-object v28, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v29, v3

    .end local v3    # "modifier\\1":Landroidx/compose/ui/Modifier;
    .local v29, "modifier\\1":Landroidx/compose/ui/Modifier;
    invoke-virtual/range {v28 .. v28}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v2, v4, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 100
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v2, v8, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 102
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    .local v3, "block\\5":Lkotlin/jvm/functions/Function2;
    const/16 v28, 0x0

    .line 103
    .local v28, "$i$f$set-impl\\5\\102":I
    move-object/from16 v30, v2

    .local v30, "$this$set_impl_u24lambda_u240\\5":Landroidx/compose/runtime/Composer;
    const/16 v31, 0x0

    .line 104
    .local v31, "$i$a$-with-Updater$set$1\\6\\103\\5":I
    invoke-interface/range {v30 .. v30}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v32

    if-nez v32, :cond_6

    move-object/from16 v32, v4

    .end local v4    # "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v32, "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-interface/range {v30 .. v30}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    move/from16 v33, v6

    .end local v6    # "$changed\\3":I
    .local v33, "$changed\\3":I
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v6, v30

    goto :goto_3

    .end local v32    # "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v33    # "$changed\\3":I
    .restart local v4    # "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v6    # "$changed\\3":I
    :cond_6
    move-object/from16 v32, v4

    move/from16 v33, v6

    .line 105
    .end local v4    # "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v6    # "$changed\\3":I
    .restart local v32    # "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v33    # "$changed\\3":I
    :goto_2
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v6, v30

    .end local v30    # "$this$set_impl_u24lambda_u240\\5":Landroidx/compose/runtime/Composer;
    .local v6, "$this$set_impl_u24lambda_u240\\5":Landroidx/compose/runtime/Composer;
    invoke-interface {v6, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 106
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 108
    :goto_3
    nop

    .line 103
    .end local v6    # "$this$set_impl_u24lambda_u240\\5":Landroidx/compose/runtime/Composer;
    .end local v31    # "$i$a$-with-Updater$set$1\\6\\103\\5":I
    nop

    .line 108
    nop

    .line 109
    .end local v3    # "block\\5":Lkotlin/jvm/functions/Function2;
    .end local v28    # "$i$f$set-impl\\5\\102":I
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v2, v12, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 110
    nop

    .line 98
    .end local v2    # "$this$Layout_u24lambda_u240\\4":Landroidx/compose/runtime/Composer;
    .end local v25    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\4\\98\\2":I
    nop

    .line 111
    shr-int/lit8 v2, v33, 0x6

    and-int/lit8 v2, v2, 0xe

    .local v2, "$changed\\7":I
    move-object v3, v10

    .local v3, "$composer\\7":Landroidx/compose/runtime/Composer;
    const/4 v4, 0x0

    .line 112
    .local v4, "$i$a$-Layout-ColumnKt$Column$1\\7\\111\\1":I
    const v6, -0x16ef5699

    move/from16 v25, v2

    .end local v2    # "$changed\\7":I
    .local v25, "$changed\\7":I
    const-string v2, "C88@4444L9:Column.kt#2w3rfo"

    invoke-static {v3, v6, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v28, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v30, v9, 0x6

    and-int/lit8 v30, v30, 0x70

    or-int/lit8 v30, v30, 0x6

    .local v30, "$changed\\8":I
    check-cast v28, Landroidx/compose/foundation/layout/ColumnScope;

    .local v28, "$this$LoginSheet_u24lambda_u246_u24lambda_u245\\8":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v31, v3

    .local v31, "$composer\\8":Landroidx/compose/runtime/Composer;
    move-object/from16 v34, v28

    .end local v28    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245\\8":Landroidx/compose/foundation/layout/ColumnScope;
    .local v34, "$this$LoginSheet_u24lambda_u246_u24lambda_u245\\8":Landroidx/compose/foundation/layout/ColumnScope;
    const/16 v28, 0x0

    .line 41
    .local v28, "$i$a$-Column-LoginSheetKt$LoginSheet$1$1\\8\\112\\0":I
    const v6, 0x7e42170e

    move-object/from16 v40, v3

    .end local v3    # "$composer\\7":Landroidx/compose/runtime/Composer;
    .local v40, "$composer\\7":Landroidx/compose/runtime/Composer;
    const-string v3, "C40@1634L1149,60@2796L465,71@3274L30:LoginSheet.kt#f7o7xb"

    move/from16 v41, v4

    move-object/from16 v4, v31

    .end local v31    # "$composer\\8":Landroidx/compose/runtime/Composer;
    .local v4, "$composer\\8":Landroidx/compose/runtime/Composer;
    .local v41, "$i$a$-Layout-ColumnKt$Column$1\\7\\111\\1":I
    invoke-static {v4, v6, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 42
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    .line 43
    move-object/from16 v31, v7

    move-object/from16 v42, v8

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    .end local v7    # "factory\\3":Lkotlin/jvm/functions/Function0;
    .end local v8    # "localMap\\2":Landroidx/compose/runtime/CompositionLocalMap;
    .local v31, "factory\\3":Lkotlin/jvm/functions/Function0;
    .local v42, "localMap\\2":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v3, v7, v6, v8}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 44
    const/16 v6, 0x10

    .local v6, "$this$dp\\9":I
    const/4 v7, 0x0

    .line 113
    .local v7, "$i$f$getDp\\9\\44":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 44
    .end local v6    # "$this$dp\\9":I
    .end local v7    # "$i$f$getDp\\9\\44":I
    const/16 v7, 0xc

    .local v7, "$this$dp\\10":I
    const/4 v8, 0x0

    .line 113
    .local v8, "$i$f$getDp\\10\\44":I
    move/from16 v36, v8

    .end local v8    # "$i$f$getDp\\10\\44":I
    .local v36, "$i$f$getDp\\10\\44":I
    int-to-float v8, v7

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 44
    .end local v7    # "$this$dp\\10":I
    .end local v36    # "$i$f$getDp\\10\\44":I
    invoke-static {v3, v6, v7}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 45
    sget-object v6, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v6

    .line 41
    move-object v7, v4

    .local v3, "modifier\\11":Landroidx/compose/ui/Modifier;
    .local v6, "verticalAlignment\\11":Landroidx/compose/ui/Alignment$Vertical;
    .local v7, "$composer\\11":Landroidx/compose/runtime/Composer;
    const/16 v8, 0x186

    .local v8, "$changed\\11":I
    const/16 v36, 0x0

    .line 114
    .local v36, "$i$f$Row\\11\\41":I
    move/from16 v37, v8

    .end local v8    # "$changed\\11":I
    .local v37, "$changed\\11":I
    const v8, 0x2952b718

    move/from16 v43, v9

    .end local v9    # "$changed\\1":I
    .local v43, "$changed\\1":I
    const-string v9, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo"

    invoke-static {v7, v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 115
    sget-object v8, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v8}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v8

    .line 119
    .local v8, "horizontalArrangement\\11":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v9, v37, 0x3

    and-int/lit8 v9, v9, 0xe

    shr-int/lit8 v38, v37, 0x3

    and-int/lit8 v38, v38, 0x70

    or-int v9, v9, v38

    invoke-static {v8, v6, v7, v9}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    .local v9, "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v38, v37, 0x3

    and-int/lit8 v38, v38, 0x70

    .line 120
    nop

    .local v38, "$changed\\12":I
    const/16 v39, 0x0

    .line 121
    .local v39, "$i$f$Layout\\12\\120":I
    move-object/from16 v44, v6

    const v6, -0x4ee9b9da

    .end local v6    # "verticalAlignment\\11":Landroidx/compose/ui/Alignment$Vertical;
    .local v44, "verticalAlignment\\11":Landroidx/compose/ui/Alignment$Vertical;
    invoke-static {v7, v6, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 122
    const/4 v6, 0x0

    invoke-static {v7, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v45

    .line 123
    .local v45, "compositeKeyHash\\12":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v6

    .line 124
    .local v6, "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v46, v8

    .end local v8    # "horizontalArrangement\\11":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v46, "horizontalArrangement\\11":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static {v7, v3}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 126
    .local v8, "materialized\\12":Landroidx/compose/ui/Modifier;
    sget-object v47, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v47 .. v47}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v47

    move-object/from16 v48, v3

    .end local v3    # "modifier\\11":Landroidx/compose/ui/Modifier;
    .local v48, "modifier\\11":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v3, v38, 0x6

    and-int/lit16 v3, v3, 0x380

    or-int/lit8 v3, v3, 0x6

    .line 125
    move-object/from16 v49, v47

    .local v3, "$changed\\13":I
    .local v49, "factory\\13":Lkotlin/jvm/functions/Function0;
    const/16 v47, 0x0

    .line 127
    .local v47, "$i$f$ReusableComposeNode\\13\\125":I
    move/from16 v50, v3

    const v3, -0x2942ffcf

    .end local v3    # "$changed\\13":I
    .local v50, "$changed\\13":I
    invoke-static {v7, v3, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 128
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v3

    instance-of v3, v3, Landroidx/compose/runtime/Applier;

    if-nez v3, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 129
    :cond_7
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 130
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 131
    move-object/from16 v3, v49

    .end local v49    # "factory\\13":Lkotlin/jvm/functions/Function0;
    .local v3, "factory\\13":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_4

    .line 133
    .end local v3    # "factory\\13":Lkotlin/jvm/functions/Function0;
    .restart local v49    # "factory\\13":Lkotlin/jvm/functions/Function0;
    :cond_8
    move-object/from16 v3, v49

    .end local v49    # "factory\\13":Lkotlin/jvm/functions/Function0;
    .restart local v3    # "factory\\13":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 135
    :goto_4
    move-object/from16 v49, v3

    .end local v3    # "factory\\13":Lkotlin/jvm/functions/Function0;
    .restart local v49    # "factory\\13":Lkotlin/jvm/functions/Function0;
    invoke-static {v7}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v3

    .local v3, "$this$Layout_u24lambda_u240\\14":Landroidx/compose/runtime/Composer;
    const/16 v51, 0x0

    .line 136
    .local v51, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\14\\135\\12":I
    sget-object v52, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v53, v7

    .end local v7    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v53, "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v52 .. v52}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v3, v9, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 137
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v3, v6, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 139
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    .local v7, "block\\15":Lkotlin/jvm/functions/Function2;
    const/16 v52, 0x0

    .line 140
    .local v52, "$i$f$set-impl\\15\\139":I
    move-object/from16 v54, v3

    .local v54, "$this$set_impl_u24lambda_u240\\15":Landroidx/compose/runtime/Composer;
    const/16 v55, 0x0

    .line 141
    .local v55, "$i$a$-with-Updater$set$1\\16\\140\\15":I
    invoke-interface/range {v54 .. v54}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v56

    if-nez v56, :cond_a

    move-object/from16 v56, v6

    .end local v6    # "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    .local v56, "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v54 .. v54}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v57, v9

    .end local v9    # "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v57, "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    goto :goto_5

    :cond_9
    move-object/from16 v9, v54

    goto :goto_6

    .end local v56    # "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v57    # "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v6    # "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v9    # "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_a
    move-object/from16 v56, v6

    move-object/from16 v57, v9

    .line 142
    .end local v6    # "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v9    # "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v56    # "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v57    # "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_5
    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object/from16 v9, v54

    .end local v54    # "$this$set_impl_u24lambda_u240\\15":Landroidx/compose/runtime/Composer;
    .local v9, "$this$set_impl_u24lambda_u240\\15":Landroidx/compose/runtime/Composer;
    invoke-interface {v9, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 143
    invoke-static/range {v45 .. v45}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v7}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 145
    :goto_6
    nop

    .line 140
    .end local v9    # "$this$set_impl_u24lambda_u240\\15":Landroidx/compose/runtime/Composer;
    .end local v55    # "$i$a$-with-Updater$set$1\\16\\140\\15":I
    nop

    .line 145
    nop

    .line 146
    .end local v7    # "block\\15":Lkotlin/jvm/functions/Function2;
    .end local v52    # "$i$f$set-impl\\15\\139":I
    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v3, v8, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 147
    nop

    .line 135
    .end local v3    # "$this$Layout_u24lambda_u240\\14":Landroidx/compose/runtime/Composer;
    .end local v51    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\14\\135\\12":I
    nop

    .line 148
    shr-int/lit8 v3, v50, 0x6

    and-int/lit8 v3, v3, 0xe

    .local v3, "$changed\\17":I
    move-object/from16 v6, v53

    .local v6, "$composer\\17":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 149
    .local v7, "$i$a$-Layout-RowKt$Row$1\\17\\148\\11":I
    const v9, -0x184f2606

    move/from16 v51, v3

    .end local v3    # "$changed\\17":I
    .local v51, "$changed\\17":I
    const-string v3, "C101@5126L9:Row.kt#2w3rfo"

    invoke-static {v6, v9, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v3, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v9, v37, 0x6

    and-int/lit8 v9, v9, 0x70

    or-int/lit8 v9, v9, 0x6

    .local v9, "$changed\\18":I
    move-object/from16 v58, v3

    check-cast v58, Landroidx/compose/foundation/layout/RowScope;

    .local v58, "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243\\18":Landroidx/compose/foundation/layout/RowScope;
    move-object v3, v6

    .local v3, "$composer\\18":Landroidx/compose/runtime/Composer;
    const/16 v52, 0x0

    .line 47
    .local v52, "$i$a$-Row-LoginSheetKt$LoginSheet$1$1$1\\18\\149\\8":I
    move-object/from16 v54, v6

    .end local v6    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .local v54, "$composer\\17":Landroidx/compose/runtime/Composer;
    const v6, -0x16508306

    move/from16 v55, v7

    .end local v7    # "$i$a$-Layout-RowKt$Row$1\\17\\148\\11":I
    .local v55, "$i$a$-Layout-RowKt$Row$1\\17\\148\\11":I
    const-string v7, "C46@1875L388,54@2473L44,50@2280L489:LoginSheet.kt#f7o7xb"

    invoke-static {v3, v6, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v6, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v59, v6

    check-cast v59, Landroidx/compose/ui/Modifier;

    const/16 v62, 0x2

    const/16 v63, 0x0

    const/high16 v60, 0x3f800000    # 1.0f

    const/16 v61, 0x0

    invoke-static/range {v58 .. v63}, Landroidx/compose/foundation/layout/RowScope;->weight$default(Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    .local v6, "modifier\\19":Landroidx/compose/ui/Modifier;
    const/4 v7, 0x0

    .local v7, "$changed\\19":I
    move-object/from16 v59, v3

    .local v59, "$composer\\19":Landroidx/compose/runtime/Composer;
    const/16 v60, 0x0

    .line 150
    .local v60, "$i$f$Column\\19\\47":I
    move/from16 v61, v7

    move-object/from16 v19, v8

    move-object/from16 v7, v59

    const v8, -0x1cd0f17e

    .end local v8    # "materialized\\12":Landroidx/compose/ui/Modifier;
    .end local v59    # "$composer\\19":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\19":Landroidx/compose/runtime/Composer;
    .local v19, "materialized\\12":Landroidx/compose/ui/Modifier;
    .local v61, "$changed\\19":I
    invoke-static {v7, v8, v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 151
    sget-object v8, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v8}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v8

    .line 152
    .local v8, "verticalArrangement\\19":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v13, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v13}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v13

    .line 155
    .local v13, "horizontalAlignment\\19":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v59, v61, 0x3

    and-int/lit8 v59, v59, 0xe

    shr-int/lit8 v62, v61, 0x3

    and-int/lit8 v62, v62, 0x70

    move/from16 v63, v9

    .end local v9    # "$changed\\18":I
    .local v63, "$changed\\18":I
    or-int v9, v59, v62

    invoke-static {v8, v13, v7, v9}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    .local v9, "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v59, v61, 0x3

    and-int/lit8 v59, v59, 0x70

    .line 156
    nop

    .local v59, "$changed\\20":I
    const/16 v62, 0x0

    .line 157
    .local v62, "$i$f$Layout\\20\\156":I
    move-object/from16 v64, v8

    const v8, -0x4ee9b9da

    .end local v8    # "verticalArrangement\\19":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v64, "verticalArrangement\\19":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    invoke-static {v7, v8, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 158
    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v65

    .line 159
    .local v65, "compositeKeyHash\\20":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v8

    .line 160
    .local v8, "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v66, v10

    .end local v10    # "$composer\\1":Landroidx/compose/runtime/Composer;
    .local v66, "$composer\\1":Landroidx/compose/runtime/Composer;
    invoke-static {v7, v6}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v10

    .line 162
    .local v10, "materialized\\20":Landroidx/compose/ui/Modifier;
    sget-object v67, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v67 .. v67}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v67

    move-object/from16 v68, v6

    .end local v6    # "modifier\\19":Landroidx/compose/ui/Modifier;
    .local v68, "modifier\\19":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v6, v59, 0x6

    and-int/lit16 v6, v6, 0x380

    or-int/lit8 v6, v6, 0x6

    .line 161
    move-object/from16 v69, v67

    .local v6, "$changed\\21":I
    .local v69, "factory\\21":Lkotlin/jvm/functions/Function0;
    const/16 v67, 0x0

    .line 163
    .local v67, "$i$f$ReusableComposeNode\\21\\161":I
    move/from16 v70, v6

    const v6, -0x2942ffcf

    .end local v6    # "$changed\\21":I
    .local v70, "$changed\\21":I
    invoke-static {v7, v6, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 164
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v6

    instance-of v6, v6, Landroidx/compose/runtime/Applier;

    if-nez v6, :cond_b

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 165
    :cond_b
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 166
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 167
    move-object/from16 v6, v69

    .end local v69    # "factory\\21":Lkotlin/jvm/functions/Function0;
    .local v6, "factory\\21":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_7

    .line 169
    .end local v6    # "factory\\21":Lkotlin/jvm/functions/Function0;
    .restart local v69    # "factory\\21":Lkotlin/jvm/functions/Function0;
    :cond_c
    move-object/from16 v6, v69

    .end local v69    # "factory\\21":Lkotlin/jvm/functions/Function0;
    .restart local v6    # "factory\\21":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 171
    :goto_7
    move-object/from16 v69, v6

    .end local v6    # "factory\\21":Lkotlin/jvm/functions/Function0;
    .restart local v69    # "factory\\21":Lkotlin/jvm/functions/Function0;
    invoke-static {v7}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v6

    .local v6, "$this$Layout_u24lambda_u240\\22":Landroidx/compose/runtime/Composer;
    const/16 v71, 0x0

    .line 172
    .local v71, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\22\\171\\20":I
    sget-object v72, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v73, v7

    .end local v7    # "$composer\\19":Landroidx/compose/runtime/Composer;
    .local v73, "$composer\\19":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v72 .. v72}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v6, v9, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 173
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v6, v8, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 175
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    .local v7, "block\\23":Lkotlin/jvm/functions/Function2;
    const/16 v72, 0x0

    .line 176
    .local v72, "$i$f$set-impl\\23\\175":I
    move-object/from16 v74, v6

    .local v74, "$this$set_impl_u24lambda_u240\\23":Landroidx/compose/runtime/Composer;
    const/16 v75, 0x0

    .line 177
    .local v75, "$i$a$-with-Updater$set$1\\24\\176\\23":I
    invoke-interface/range {v74 .. v74}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v76

    if-nez v76, :cond_e

    move-object/from16 v76, v8

    .end local v8    # "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    .local v76, "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v74 .. v74}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v77, v9

    .end local v9    # "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v77, "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v65 .. v65}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d

    goto :goto_8

    :cond_d
    move-object/from16 v9, v74

    goto :goto_9

    .end local v76    # "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v77    # "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v8    # "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v9    # "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_e
    move-object/from16 v76, v8

    move-object/from16 v77, v9

    .line 178
    .end local v8    # "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v9    # "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v76    # "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v77    # "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_8
    invoke-static/range {v65 .. v65}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v9, v74

    .end local v74    # "$this$set_impl_u24lambda_u240\\23":Landroidx/compose/runtime/Composer;
    .local v9, "$this$set_impl_u24lambda_u240\\23":Landroidx/compose/runtime/Composer;
    invoke-interface {v9, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 179
    invoke-static/range {v65 .. v65}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8, v7}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 181
    :goto_9
    nop

    .line 176
    .end local v9    # "$this$set_impl_u24lambda_u240\\23":Landroidx/compose/runtime/Composer;
    .end local v75    # "$i$a$-with-Updater$set$1\\24\\176\\23":I
    nop

    .line 181
    nop

    .line 182
    .end local v7    # "block\\23":Lkotlin/jvm/functions/Function2;
    .end local v72    # "$i$f$set-impl\\23\\175":I
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v6, v10, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 183
    nop

    .line 171
    .end local v6    # "$this$Layout_u24lambda_u240\\22":Landroidx/compose/runtime/Composer;
    .end local v71    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\22\\171\\20":I
    nop

    .line 184
    shr-int/lit8 v6, v70, 0x6

    and-int/lit8 v6, v6, 0xe

    .local v6, "$changed\\25":I
    move-object/from16 v7, v73

    .local v7, "$composer\\25":Landroidx/compose/runtime/Composer;
    const/4 v8, 0x0

    .line 185
    .local v8, "$i$a$-Layout-ColumnKt$Column$1\\25\\184\\19":I
    const v9, -0x16ef5699

    invoke-static {v7, v9, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v9, v61, 0x6

    and-int/lit8 v9, v9, 0x70

    or-int/lit8 v9, v9, 0x6

    .local v9, "$changed\\26":I
    check-cast v2, Landroidx/compose/foundation/layout/ColumnScope;

    .local v2, "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243_u24lambda_u240\\26":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v99, v7

    .local v99, "$composer\\26":Landroidx/compose/runtime/Composer;
    const/16 v35, 0x0

    .line 48
    .local v35, "$i$a$-Column-LoginSheetKt$LoginSheet$1$1$1$1\\26\\185\\18":I
    move-object/from16 v71, v2

    .end local v2    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243_u24lambda_u240\\26":Landroidx/compose/foundation/layout/ColumnScope;
    .local v71, "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243_u24lambda_u240\\26":Landroidx/compose/foundation/layout/ColumnScope;
    const v2, -0x1a88ad67

    move/from16 v72, v6

    .end local v6    # "$changed\\25":I
    .local v72, "$changed\\25":I
    const-string v6, "C47@1981L11,47@2029L10,47@1936L150,48@2172L11,48@2224L10,48@2107L138:LoginSheet.kt#f7o7xb"

    move-object/from16 v74, v7

    .end local v99    # "$composer\\26":Landroidx/compose/runtime/Composer;
    .local v7, "$composer\\26":Landroidx/compose/runtime/Composer;
    .local v74, "$composer\\25":Landroidx/compose/runtime/Composer;
    invoke-static {v7, v2, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v6, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v7, v6}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnBackground-0d7_KjU()J

    move-result-wide v80

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v6, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v7, v6}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getTitleLarge()Landroidx/compose/ui/text/TextStyle;

    move-result-object v82

    sget-object v2, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v87

    const v112, 0xfffffb

    const/16 v113, 0x0

    const-wide/16 v83, 0x0

    const-wide/16 v85, 0x0

    const/16 v88, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const-wide/16 v92, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    const-wide/16 v97, 0x0

    const/16 v99, 0x0

    const/16 v100, 0x0

    const/16 v101, 0x0

    const/16 v102, 0x0

    const/16 v103, 0x0

    const-wide/16 v104, 0x0

    const/16 v106, 0x0

    const/16 v107, 0x0

    const/16 v108, 0x0

    const/16 v109, 0x0

    const/16 v110, 0x0

    const/16 v111, 0x0

    invoke-static/range {v82 .. v113}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v98

    const/16 v101, 0x0

    const v102, 0xfffa

    const/16 v79, 0x0

    const-wide/16 v82, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    const/16 v86, 0x0

    const-wide/16 v87, 0x0

    const-wide/16 v91, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    const/16 v97, 0x0

    const/16 v100, 0x6

    const-string v78, "Login Kick.com"

    move-object/from16 v99, v7

    .end local v7    # "$composer\\26":Landroidx/compose/runtime/Composer;
    .restart local v99    # "$composer\\26":Landroidx/compose/runtime/Composer;
    invoke-static/range {v78 .. v102}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 49
    .end local v99    # "$composer\\26":Landroidx/compose/runtime/Composer;
    .restart local v7    # "$composer\\26":Landroidx/compose/runtime/Composer;
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v6, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v7, v6}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v80

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v6, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v7, v6}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v98

    const-string v78, "Sesi disimpan ke profile akun ini."

    .end local v7    # "$composer\\26":Landroidx/compose/runtime/Composer;
    .restart local v99    # "$composer\\26":Landroidx/compose/runtime/Composer;
    invoke-static/range {v78 .. v102}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 48
    invoke-static/range {v99 .. v99}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 50
    nop

    .line 185
    .end local v9    # "$changed\\26":I
    .end local v35    # "$i$a$-Column-LoginSheetKt$LoginSheet$1$1$1$1\\26\\185\\18":I
    .end local v71    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243_u24lambda_u240\\26":Landroidx/compose/foundation/layout/ColumnScope;
    .end local v99    # "$composer\\26":Landroidx/compose/runtime/Composer;
    invoke-static/range {v74 .. v74}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 184
    .end local v8    # "$i$a$-Layout-ColumnKt$Column$1\\25\\184\\19":I
    .end local v72    # "$changed\\25":I
    .end local v74    # "$composer\\25":Landroidx/compose/runtime/Composer;
    nop

    .line 186
    invoke-interface/range {v73 .. v73}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 163
    invoke-static/range {v73 .. v73}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 187
    nop

    .line 157
    .end local v67    # "$i$f$ReusableComposeNode\\21\\161":I
    .end local v69    # "factory\\21":Lkotlin/jvm/functions/Function0;
    .end local v70    # "$changed\\21":I
    invoke-static/range {v73 .. v73}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 188
    nop

    .line 150
    .end local v10    # "materialized\\20":Landroidx/compose/ui/Modifier;
    .end local v59    # "$changed\\20":I
    .end local v62    # "$i$f$Layout\\20\\156":I
    .end local v65    # "compositeKeyHash\\20":I
    .end local v76    # "localMap\\20":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v73 .. v73}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 189
    nop

    .line 52
    .end local v13    # "horizontalAlignment\\19":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v60    # "$i$f$Column\\19\\47":I
    .end local v61    # "$changed\\19":I
    .end local v64    # "verticalArrangement\\19":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v68    # "modifier\\19":Landroidx/compose/ui/Modifier;
    .end local v73    # "$composer\\19":Landroidx/compose/runtime/Composer;
    .end local v77    # "measurePolicy\\19":Landroidx/compose/ui/layout/MeasurePolicy;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    .line 53
    const/16 v6, 0xa

    .local v6, "$this$dp\\27":I
    const/4 v7, 0x0

    .line 190
    .local v7, "$i$f$getDp\\27\\53":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 53
    .end local v6    # "$this$dp\\27":I
    .end local v7    # "$i$f$getDp\\27\\53":I
    invoke-static {v6}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v6}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v67

    .line 54
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v68

    const/16 v71, 0x2

    const/16 v72, 0x0

    const/16 v70, 0x0

    invoke-static/range {v67 .. v72}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 55
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const v7, -0x197e3069

    const-string v8, "CC(remember):LoginSheet.kt#9igjgp"

    invoke-static {v3, v7, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v7

    .local v7, "invalid\\28":Z
    move-object v8, v3

    .local v8, "$this$cache\\28":Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0

    .line 191
    .local v9, "$i$f$cache\\28\\55":I
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    .local v10, "it\\28":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 192
    .local v13, "$i$a$-let-ComposerKt$cache$1\\29\\191\\28":I
    if-nez v7, :cond_10

    sget-object v35, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 v59, v3

    .end local v3    # "$composer\\18":Landroidx/compose/runtime/Composer;
    .local v59, "$composer\\18":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v35 .. v35}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v10, v3, :cond_f

    goto :goto_a

    .line 196
    :cond_f
    move/from16 v60, v7

    move-object v3, v10

    goto :goto_b

    .line 192
    .end local v59    # "$composer\\18":Landroidx/compose/runtime/Composer;
    .restart local v3    # "$composer\\18":Landroidx/compose/runtime/Composer;
    :cond_10
    move-object/from16 v59, v3

    .line 193
    .end local v3    # "$composer\\18":Landroidx/compose/runtime/Composer;
    .restart local v59    # "$composer\\18":Landroidx/compose/runtime/Composer;
    :goto_a
    const/4 v3, 0x0

    .line 55
    .local v3, "$i$a$-cache-LoginSheetKt$LoginSheet$1$1$1$2\\30\\193\\18":I
    move/from16 v35, v3

    .end local v3    # "$i$a$-cache-LoginSheetKt$LoginSheet$1$1$1$2\\30\\193\\18":I
    .local v35, "$i$a$-cache-LoginSheetKt$LoginSheet$1$1$1$2\\30\\193\\18":I
    new-instance v3, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt$LoginSheet$1$1$1$2$1;

    move/from16 v60, v7

    const/4 v7, 0x0

    .end local v7    # "invalid\\28":Z
    .local v60, "invalid\\28":Z
    invoke-direct {v3, v0, v7}, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt$LoginSheet$1$1$1$2$1;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    .line 193
    .end local v35    # "$i$a$-cache-LoginSheetKt$LoginSheet$1$1$1$2\\30\\193\\18":I
    nop

    .line 194
    .local v3, "value\\29":Ljava/lang/Object;
    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 195
    nop

    .line 192
    .end local v3    # "value\\29":Ljava/lang/Object;
    :goto_b
    nop

    .line 191
    .end local v10    # "it\\28":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1\\29\\191\\28":I
    nop

    .line 55
    .end local v8    # "$this$cache\\28":Landroidx/compose/runtime/Composer;
    .end local v9    # "$i$f$cache\\28\\55":I
    .end local v60    # "invalid\\28":Z
    check-cast v3, Lkotlin/jvm/functions/Function2;

    invoke-static/range {v59 .. v59}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v2, v6, v3}, Landroidx/compose/ui/input/pointer/SuspendingPointerInputFilterKt;->pointerInput(Landroidx/compose/ui/Modifier;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 56
    const/16 v3, 0xc

    .local v3, "$this$dp\\31":I
    const/4 v6, 0x0

    .line 197
    .local v6, "$i$f$getDp\\31\\56":I
    int-to-float v7, v3

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 56
    .end local v3    # "$this$dp\\31":I
    .end local v6    # "$i$f$getDp\\31\\56":I
    const/16 v6, 0x8

    .local v6, "$this$dp\\32":I
    const/4 v7, 0x0

    .line 197
    .local v7, "$i$f$getDp\\32\\56":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 56
    .end local v6    # "$this$dp\\32":I
    .end local v7    # "$i$f$getDp\\32\\56":I
    invoke-static {v2, v3, v6}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 51
    nop

    .local v2, "modifier\\33":Landroidx/compose/ui/Modifier;
    move-object/from16 v3, v59

    const/16 v22, 0x0

    .local v3, "$composer\\33":Landroidx/compose/runtime/Composer;
    move/from16 v6, v22

    .local v6, "$changed\\33":I
    const/4 v7, 0x0

    .line 198
    .local v7, "$i$f$Box\\33\\51":I
    const v8, 0x2bb5b5d7

    const-string v9, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo"

    invoke-static {v3, v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 199
    sget-object v10, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v10}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object v10

    .line 200
    .local v10, "contentAlignment\\33":Landroidx/compose/ui/Alignment;
    const/4 v13, 0x0

    .line 203
    .local v13, "propagateMinConstraints\\33":Z
    invoke-static {v10, v13}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v8

    .local v8, "measurePolicy\\33":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v35, v6, 0x3

    and-int/lit8 v35, v35, 0x70

    .line 204
    nop

    .local v35, "$changed\\34":I
    const/16 v61, 0x0

    .line 205
    .local v61, "$i$f$Layout\\34\\204":I
    const v0, -0x4ee9b9da

    invoke-static {v3, v0, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 206
    const/4 v0, 0x0

    invoke-static {v3, v0}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v62

    .line 207
    .local v62, "compositeKeyHash\\34":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v0

    .line 208
    .local v0, "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v64, v6

    .end local v6    # "$changed\\33":I
    .local v64, "$changed\\33":I
    invoke-static {v3, v2}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    .line 210
    .local v6, "materialized\\34":Landroidx/compose/ui/Modifier;
    sget-object v65, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v65 .. v65}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v65

    move-object/from16 v67, v2

    .end local v2    # "modifier\\33":Landroidx/compose/ui/Modifier;
    .local v67, "modifier\\33":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v2, v35, 0x6

    and-int/lit16 v2, v2, 0x380

    or-int/lit8 v2, v2, 0x6

    .line 209
    move-object/from16 v68, v65

    .local v2, "$changed\\35":I
    .local v68, "factory\\35":Lkotlin/jvm/functions/Function0;
    const/16 v65, 0x0

    .line 211
    .local v65, "$i$f$ReusableComposeNode\\35\\209":I
    move/from16 v69, v2

    const v2, -0x2942ffcf

    .end local v2    # "$changed\\35":I
    .local v69, "$changed\\35":I
    invoke-static {v3, v2, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 212
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_11

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 213
    :cond_11
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 214
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 215
    move-object/from16 v2, v68

    .end local v68    # "factory\\35":Lkotlin/jvm/functions/Function0;
    .local v2, "factory\\35":Lkotlin/jvm/functions/Function0;
    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_c

    .line 217
    .end local v2    # "factory\\35":Lkotlin/jvm/functions/Function0;
    .restart local v68    # "factory\\35":Lkotlin/jvm/functions/Function0;
    :cond_12
    move-object/from16 v2, v68

    .end local v68    # "factory\\35":Lkotlin/jvm/functions/Function0;
    .restart local v2    # "factory\\35":Lkotlin/jvm/functions/Function0;
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 219
    :goto_c
    move-object/from16 v68, v2

    .end local v2    # "factory\\35":Lkotlin/jvm/functions/Function0;
    .restart local v68    # "factory\\35":Lkotlin/jvm/functions/Function0;
    invoke-static {v3}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .local v2, "$this$Layout_u24lambda_u240\\36":Landroidx/compose/runtime/Composer;
    const/16 v70, 0x0

    .line 220
    .local v70, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\36\\219\\34":I
    sget-object v71, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v72, v3

    .end local v3    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .local v72, "$composer\\33":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v71 .. v71}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v2, v8, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 221
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v2, v0, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 223
    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    .local v3, "block\\37":Lkotlin/jvm/functions/Function2;
    const/16 v71, 0x0

    .line 224
    .local v71, "$i$f$set-impl\\37\\223":I
    move-object/from16 v73, v2

    .local v73, "$this$set_impl_u24lambda_u240\\37":Landroidx/compose/runtime/Composer;
    const/16 v74, 0x0

    .line 225
    .local v74, "$i$a$-with-Updater$set$1\\38\\224\\37":I
    invoke-interface/range {v73 .. v73}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v75

    if-nez v75, :cond_14

    move-object/from16 v75, v0

    .end local v0    # "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    .local v75, "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v73 .. v73}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    move/from16 v76, v7

    .end local v7    # "$i$f$Box\\33\\51":I
    .local v76, "$i$f$Box\\33\\51":I
    invoke-static/range {v62 .. v62}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_d

    :cond_13
    move-object/from16 v7, v73

    goto :goto_e

    .end local v75    # "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v76    # "$i$f$Box\\33\\51":I
    .restart local v0    # "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v7    # "$i$f$Box\\33\\51":I
    :cond_14
    move-object/from16 v75, v0

    move/from16 v76, v7

    .line 226
    .end local v0    # "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v7    # "$i$f$Box\\33\\51":I
    .restart local v75    # "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v76    # "$i$f$Box\\33\\51":I
    :goto_d
    invoke-static/range {v62 .. v62}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v7, v73

    .end local v73    # "$this$set_impl_u24lambda_u240\\37":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240\\37":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 227
    invoke-static/range {v62 .. v62}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0, v3}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 229
    :goto_e
    nop

    .line 224
    .end local v7    # "$this$set_impl_u24lambda_u240\\37":Landroidx/compose/runtime/Composer;
    .end local v74    # "$i$a$-with-Updater$set$1\\38\\224\\37":I
    nop

    .line 229
    nop

    .line 230
    .end local v3    # "block\\37":Lkotlin/jvm/functions/Function2;
    .end local v71    # "$i$f$set-impl\\37\\223":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v2, v6, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 231
    nop

    .line 219
    .end local v2    # "$this$Layout_u24lambda_u240\\36":Landroidx/compose/runtime/Composer;
    .end local v70    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\36\\219\\34":I
    nop

    .line 232
    shr-int/lit8 v0, v69, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\39":I
    move-object/from16 v2, v72

    .local v2, "$composer\\39":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 233
    .local v3, "$i$a$-Layout-BoxKt$Box$1\\39\\232\\33":I
    const v7, -0x7ff519f7    # -1.000876E-39f

    move/from16 v70, v0

    .end local v0    # "$changed\\39":I
    .local v70, "$changed\\39":I
    const-string v0, "C73@3429L9:Box.kt#2w3rfo"

    invoke-static {v2, v7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v7, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    shr-int/lit8 v71, v64, 0x6

    and-int/lit8 v71, v71, 0x70

    or-int/lit8 v71, v71, 0x6

    .local v71, "$changed\\40":I
    check-cast v7, Landroidx/compose/foundation/layout/BoxScope;

    .local v7, "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243_u24lambda_u242\\40":Landroidx/compose/foundation/layout/BoxScope;
    move-object/from16 v98, v2

    .local v98, "$composer\\40":Landroidx/compose/runtime/Composer;
    const/16 v73, 0x0

    .line 58
    .local v73, "$i$a$-Box-LoginSheetKt$LoginSheet$1$1$1$3\\40\\233\\18":I
    move-object/from16 v74, v2

    .end local v2    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .local v74, "$composer\\39":Landroidx/compose/runtime/Composer;
    const v2, -0x6cc2dc7c

    move/from16 v102, v3

    .end local v3    # "$i$a$-Layout-BoxKt$Box$1\\39\\232\\33":I
    .local v102, "$i$a$-Layout-BoxKt$Box$1\\39\\232\\33":I
    const-string v3, "C57@2694L10,57@2629L122:LoginSheet.kt#f7o7xb"

    move-object/from16 v103, v6

    move-object/from16 v6, v98

    .end local v98    # "$composer\\40":Landroidx/compose/runtime/Composer;
    .local v6, "$composer\\40":Landroidx/compose/runtime/Composer;
    .local v103, "materialized\\34":Landroidx/compose/ui/Modifier;
    invoke-static {v6, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const-wide v2, 0xff06070aL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v79

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v6, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getLabelLarge()Landroidx/compose/ui/text/TextStyle;

    move-result-object v104

    sget-object v2, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v109

    const v134, 0xfffffb

    const/16 v135, 0x0

    const-wide/16 v105, 0x0

    const-wide/16 v107, 0x0

    const/16 v110, 0x0

    const/16 v111, 0x0

    const/16 v112, 0x0

    const/16 v113, 0x0

    const-wide/16 v114, 0x0

    const/16 v116, 0x0

    const/16 v117, 0x0

    const/16 v118, 0x0

    const-wide/16 v119, 0x0

    const/16 v121, 0x0

    const/16 v122, 0x0

    const/16 v123, 0x0

    const/16 v124, 0x0

    const/16 v125, 0x0

    const-wide/16 v126, 0x0

    const/16 v128, 0x0

    const/16 v129, 0x0

    const/16 v130, 0x0

    const/16 v131, 0x0

    const/16 v132, 0x0

    const/16 v133, 0x0

    invoke-static/range {v104 .. v135}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v97

    const/16 v100, 0x0

    const v101, 0xfffa

    const/16 v78, 0x0

    const-wide/16 v81, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    const-wide/16 v86, 0x0

    const/16 v88, 0x0

    const/16 v89, 0x0

    const-wide/16 v90, 0x0

    const/16 v92, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    const/16 v99, 0x186

    const-string v77, "Selesai"

    .end local v6    # "$composer\\40":Landroidx/compose/runtime/Composer;
    .restart local v98    # "$composer\\40":Landroidx/compose/runtime/Composer;
    invoke-static/range {v77 .. v101}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static/range {v98 .. v98}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 59
    nop

    .line 233
    .end local v7    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243_u24lambda_u242\\40":Landroidx/compose/foundation/layout/BoxScope;
    .end local v71    # "$changed\\40":I
    .end local v73    # "$i$a$-Box-LoginSheetKt$LoginSheet$1$1$1$3\\40\\233\\18":I
    .end local v98    # "$composer\\40":Landroidx/compose/runtime/Composer;
    invoke-static/range {v74 .. v74}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 232
    .end local v70    # "$changed\\39":I
    .end local v74    # "$composer\\39":Landroidx/compose/runtime/Composer;
    .end local v102    # "$i$a$-Layout-BoxKt$Box$1\\39\\232\\33":I
    nop

    .line 234
    invoke-interface/range {v72 .. v72}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 211
    invoke-static/range {v72 .. v72}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 235
    nop

    .line 205
    .end local v65    # "$i$f$ReusableComposeNode\\35\\209":I
    .end local v68    # "factory\\35":Lkotlin/jvm/functions/Function0;
    .end local v69    # "$changed\\35":I
    invoke-static/range {v72 .. v72}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 236
    nop

    .line 198
    .end local v35    # "$changed\\34":I
    .end local v61    # "$i$f$Layout\\34\\204":I
    .end local v62    # "compositeKeyHash\\34":I
    .end local v75    # "localMap\\34":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v103    # "materialized\\34":Landroidx/compose/ui/Modifier;
    invoke-static/range {v72 .. v72}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 237
    nop

    .line 47
    .end local v8    # "measurePolicy\\33":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v10    # "contentAlignment\\33":Landroidx/compose/ui/Alignment;
    .end local v13    # "propagateMinConstraints\\33":Z
    .end local v64    # "$changed\\33":I
    .end local v67    # "modifier\\33":Landroidx/compose/ui/Modifier;
    .end local v72    # "$composer\\33":Landroidx/compose/runtime/Composer;
    .end local v76    # "$i$f$Box\\33\\51":I
    invoke-static/range {v59 .. v59}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 60
    nop

    .line 149
    .end local v52    # "$i$a$-Row-LoginSheetKt$LoginSheet$1$1$1\\18\\149\\8":I
    .end local v58    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u243\\18":Landroidx/compose/foundation/layout/RowScope;
    .end local v59    # "$composer\\18":Landroidx/compose/runtime/Composer;
    .end local v63    # "$changed\\18":I
    invoke-static/range {v54 .. v54}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 148
    .end local v51    # "$changed\\17":I
    .end local v54    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .end local v55    # "$i$a$-Layout-RowKt$Row$1\\17\\148\\11":I
    nop

    .line 238
    invoke-interface/range {v53 .. v53}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 127
    invoke-static/range {v53 .. v53}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 239
    nop

    .line 121
    .end local v47    # "$i$f$ReusableComposeNode\\13\\125":I
    .end local v49    # "factory\\13":Lkotlin/jvm/functions/Function0;
    .end local v50    # "$changed\\13":I
    invoke-static/range {v53 .. v53}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 240
    nop

    .line 114
    .end local v19    # "materialized\\12":Landroidx/compose/ui/Modifier;
    .end local v38    # "$changed\\12":I
    .end local v39    # "$i$f$Layout\\12\\120":I
    .end local v45    # "compositeKeyHash\\12":I
    .end local v56    # "localMap\\12":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v53 .. v53}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 241
    nop

    .line 62
    .end local v36    # "$i$f$Row\\11\\41":I
    .end local v37    # "$changed\\11":I
    .end local v44    # "verticalAlignment\\11":Landroidx/compose/ui/Alignment$Vertical;
    .end local v46    # "horizontalArrangement\\11":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v48    # "modifier\\11":Landroidx/compose/ui/Modifier;
    .end local v53    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .end local v57    # "measurePolicy\\11":Landroidx/compose/ui/layout/MeasurePolicy;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    .line 63
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v7, v6, v8}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 64
    const/16 v3, 0x10

    .local v3, "$this$dp\\41":I
    const/4 v6, 0x0

    .line 242
    .local v6, "$i$f$getDp\\41\\64":I
    int-to-float v10, v3

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 64
    .end local v3    # "$this$dp\\41":I
    .end local v6    # "$i$f$getDp\\41\\64":I
    const/4 v6, 0x2

    invoke-static {v2, v3, v7, v6, v8}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v35

    .line 65
    const/16 v38, 0x2

    const/16 v39, 0x0

    const/high16 v36, 0x3f800000    # 1.0f

    const/16 v37, 0x0

    invoke-static/range {v34 .. v39}, Landroidx/compose/foundation/layout/ColumnScope;->weight$default(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 66
    const/16 v3, 0x10

    .local v3, "$this$dp\\42":I
    const/4 v6, 0x0

    .line 243
    .local v6, "$i$f$getDp\\42\\66":I
    int-to-float v7, v3

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 66
    .end local v3    # "$this$dp\\42":I
    .end local v6    # "$i$f$getDp\\42\\66":I
    invoke-static {v3}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v3

    check-cast v3, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v3}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v44

    .line 67
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk800()J

    move-result-wide v45

    const/16 v48, 0x2

    const/16 v49, 0x0

    const/16 v47, 0x0

    invoke-static/range {v44 .. v49}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 68
    const/4 v3, 0x1

    .local v3, "$this$dp\\43":I
    const/4 v6, 0x0

    .line 244
    .local v6, "$i$f$getDp\\43\\68":I
    int-to-float v7, v3

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 68
    .end local v3    # "$this$dp\\43":I
    .end local v6    # "$i$f$getDp\\43\\68":I
    sget-object v6, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v44

    const/16 v50, 0xe

    const/16 v51, 0x0

    const v46, 0x3d75c28f    # 0.06f

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    invoke-static/range {v44 .. v51}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v6

    const/16 v8, 0x10

    .local v8, "$this$dp\\44":I
    const/4 v10, 0x0

    .line 244
    .local v10, "$i$f$getDp\\44\\68":I
    int-to-float v13, v8

    invoke-static {v13}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 68
    .end local v8    # "$this$dp\\44":I
    .end local v10    # "$i$f$getDp\\44\\68":I
    invoke-static {v8}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v8

    check-cast v8, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v3, v6, v7, v8}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 61
    move-object v3, v4

    .local v3, "$composer\\45":Landroidx/compose/runtime/Composer;
    const/16 v22, 0x0

    .local v2, "modifier\\45":Landroidx/compose/ui/Modifier;
    move/from16 v6, v22

    .local v6, "$changed\\45":I
    const/4 v7, 0x0

    .line 245
    .local v7, "$i$f$Box\\45\\61":I
    const v8, 0x2bb5b5d7

    invoke-static {v3, v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 246
    sget-object v8, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object v8

    .line 247
    .local v8, "contentAlignment\\45":Landroidx/compose/ui/Alignment;
    const/4 v9, 0x0

    .line 250
    .local v9, "propagateMinConstraints\\45":Z
    invoke-static {v8, v9}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v10

    .local v10, "measurePolicy\\45":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v13, v6, 0x3

    and-int/lit8 v13, v13, 0x70

    .line 251
    nop

    .local v13, "$changed\\46":I
    const/16 v18, 0x0

    .line 252
    .local v18, "$i$f$Layout\\46\\251":I
    move/from16 v19, v6

    const v6, -0x4ee9b9da

    .end local v6    # "$changed\\45":I
    .local v19, "$changed\\45":I
    invoke-static {v3, v6, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 253
    const/4 v6, 0x0

    invoke-static {v3, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v5

    .line 254
    .local v5, "compositeKeyHash\\46":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v6

    .line 255
    .local v6, "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v22, v5

    .end local v5    # "compositeKeyHash\\46":I
    .local v22, "compositeKeyHash\\46":I
    invoke-static {v3, v2}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v5

    .line 257
    .local v5, "materialized\\46":Landroidx/compose/ui/Modifier;
    sget-object v23, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v23 .. v23}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v23

    move-object/from16 v35, v2

    .end local v2    # "modifier\\45":Landroidx/compose/ui/Modifier;
    .local v35, "modifier\\45":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v2, v13, 0x6

    and-int/lit16 v2, v2, 0x380

    or-int/lit8 v2, v2, 0x6

    .line 256
    move-object/from16 v36, v23

    .local v2, "$changed\\47":I
    .local v36, "factory\\47":Lkotlin/jvm/functions/Function0;
    const/16 v23, 0x0

    .line 258
    .local v23, "$i$f$ReusableComposeNode\\47\\256":I
    move/from16 v37, v2

    const v2, -0x2942ffcf

    .end local v2    # "$changed\\47":I
    .local v37, "$changed\\47":I
    invoke-static {v3, v2, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 259
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v1

    instance-of v1, v1, Landroidx/compose/runtime/Applier;

    if-nez v1, :cond_15

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 260
    :cond_15
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 261
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 262
    move-object/from16 v1, v36

    .end local v36    # "factory\\47":Lkotlin/jvm/functions/Function0;
    .local v1, "factory\\47":Lkotlin/jvm/functions/Function0;
    invoke-interface {v3, v1}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_f

    .line 264
    .end local v1    # "factory\\47":Lkotlin/jvm/functions/Function0;
    .restart local v36    # "factory\\47":Lkotlin/jvm/functions/Function0;
    :cond_16
    move-object/from16 v1, v36

    .end local v36    # "factory\\47":Lkotlin/jvm/functions/Function0;
    .restart local v1    # "factory\\47":Lkotlin/jvm/functions/Function0;
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 266
    :goto_f
    invoke-static {v3}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .local v2, "$this$Layout_u24lambda_u240\\48":Landroidx/compose/runtime/Composer;
    const/16 v27, 0x0

    .line 267
    .local v27, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\48\\266\\46":I
    sget-object v36, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v38, v1

    .end local v1    # "factory\\47":Lkotlin/jvm/functions/Function0;
    .local v38, "factory\\47":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v36 .. v36}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v2, v10, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 268
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v2, v6, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 270
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    .local v1, "block\\49":Lkotlin/jvm/functions/Function2;
    const/16 v36, 0x0

    .line 271
    .local v36, "$i$f$set-impl\\49\\270":I
    move-object/from16 v39, v2

    .local v39, "$this$set_impl_u24lambda_u240\\49":Landroidx/compose/runtime/Composer;
    const/16 v44, 0x0

    .line 272
    .local v44, "$i$a$-with-Updater$set$1\\50\\271\\49":I
    invoke-interface/range {v39 .. v39}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v45

    if-nez v45, :cond_18

    move-object/from16 v45, v3

    .end local v3    # "$composer\\45":Landroidx/compose/runtime/Composer;
    .local v45, "$composer\\45":Landroidx/compose/runtime/Composer;
    invoke-interface/range {v39 .. v39}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v46, v6

    .end local v6    # "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    .local v46, "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto :goto_10

    :cond_17
    move-object/from16 v6, v39

    goto :goto_11

    .end local v45    # "$composer\\45":Landroidx/compose/runtime/Composer;
    .end local v46    # "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v3    # "$composer\\45":Landroidx/compose/runtime/Composer;
    .restart local v6    # "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_18
    move-object/from16 v45, v3

    move-object/from16 v46, v6

    .line 273
    .end local v3    # "$composer\\45":Landroidx/compose/runtime/Composer;
    .end local v6    # "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v45    # "$composer\\45":Landroidx/compose/runtime/Composer;
    .restart local v46    # "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_10
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v6, v39

    .end local v39    # "$this$set_impl_u24lambda_u240\\49":Landroidx/compose/runtime/Composer;
    .local v6, "$this$set_impl_u24lambda_u240\\49":Landroidx/compose/runtime/Composer;
    invoke-interface {v6, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 274
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 276
    :goto_11
    nop

    .line 271
    .end local v6    # "$this$set_impl_u24lambda_u240\\49":Landroidx/compose/runtime/Composer;
    .end local v44    # "$i$a$-with-Updater$set$1\\50\\271\\49":I
    nop

    .line 276
    nop

    .line 277
    .end local v1    # "block\\49":Lkotlin/jvm/functions/Function2;
    .end local v36    # "$i$f$set-impl\\49\\270":I
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v2, v5, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 278
    nop

    .line 266
    .end local v2    # "$this$Layout_u24lambda_u240\\48":Landroidx/compose/runtime/Composer;
    .end local v27    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\48\\266\\46":I
    nop

    .line 279
    shr-int/lit8 v1, v37, 0x6

    and-int/lit8 v1, v1, 0xe

    .local v1, "$changed\\51":I
    move-object/from16 v2, v45

    .local v2, "$composer\\51":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 280
    .local v3, "$i$a$-Layout-BoxKt$Box$1\\51\\279\\45":I
    const v6, -0x7ff519f7    # -1.000876E-39f

    invoke-static {v2, v6, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    shr-int/lit8 v6, v19, 0x6

    and-int/lit8 v6, v6, 0x70

    or-int/lit8 v6, v6, 0x6

    .local v6, "$changed\\52":I
    check-cast v0, Landroidx/compose/foundation/layout/BoxScope;

    .local v0, "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u244\\52":Landroidx/compose/foundation/layout/BoxScope;
    move-object/from16 v50, v2

    .local v50, "$composer\\52":Landroidx/compose/runtime/Composer;
    const/16 v27, 0x0

    .line 70
    .local v27, "$i$a$-Box-LoginSheetKt$LoginSheet$1$1$2\\52\\280\\8":I
    move-object/from16 v36, v0

    .end local v0    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u244\\52":Landroidx/compose/foundation/layout/BoxScope;
    .local v36, "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u244\\52":Landroidx/compose/foundation/layout/BoxScope;
    const v0, 0x7a64b431    # 2.968746E35f

    move/from16 v39, v1

    .end local v1    # "$changed\\51":I
    .local v39, "$changed\\51":I
    const-string v1, "C69@3174L73:LoginSheet.kt#f7o7xb"

    move-object/from16 v44, v2

    .end local v50    # "$composer\\52":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\52":Landroidx/compose/runtime/Composer;
    .local v44, "$composer\\51":Landroidx/compose/runtime/Composer;
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    move/from16 v20, v3

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .end local v2    # "$composer\\52":Landroidx/compose/runtime/Composer;
    .end local v3    # "$i$a$-Layout-BoxKt$Box$1\\51\\279\\45":I
    .local v20, "$i$a$-Layout-BoxKt$Box$1\\51\\279\\45":I
    .restart local v50    # "$composer\\52":Landroidx/compose/runtime/Composer;
    invoke-static {v0, v2, v1, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v49

    const/16 v51, 0x180

    const/16 v52, 0x2

    const/16 v48, 0x0

    move-object/from16 v47, p1

    invoke-static/range {v47 .. v52}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt;->LoginWebSurface(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    invoke-static/range {v50 .. v50}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 71
    nop

    .line 280
    .end local v6    # "$changed\\52":I
    .end local v27    # "$i$a$-Box-LoginSheetKt$LoginSheet$1$1$2\\52\\280\\8":I
    .end local v36    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245_u24lambda_u244\\52":Landroidx/compose/foundation/layout/BoxScope;
    .end local v50    # "$composer\\52":Landroidx/compose/runtime/Composer;
    invoke-static/range {v44 .. v44}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 279
    .end local v20    # "$i$a$-Layout-BoxKt$Box$1\\51\\279\\45":I
    .end local v39    # "$changed\\51":I
    .end local v44    # "$composer\\51":Landroidx/compose/runtime/Composer;
    nop

    .line 281
    invoke-interface/range {v45 .. v45}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 258
    invoke-static/range {v45 .. v45}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 282
    nop

    .line 252
    .end local v23    # "$i$f$ReusableComposeNode\\47\\256":I
    .end local v37    # "$changed\\47":I
    .end local v38    # "factory\\47":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v45 .. v45}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 283
    nop

    .line 245
    .end local v5    # "materialized\\46":Landroidx/compose/ui/Modifier;
    .end local v13    # "$changed\\46":I
    .end local v18    # "$i$f$Layout\\46\\251":I
    .end local v22    # "compositeKeyHash\\46":I
    .end local v46    # "localMap\\46":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v45 .. v45}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 284
    nop

    .line 72
    .end local v7    # "$i$f$Box\\45\\61":I
    .end local v8    # "contentAlignment\\45":Landroidx/compose/ui/Alignment;
    .end local v9    # "propagateMinConstraints\\45":Z
    .end local v10    # "measurePolicy\\45":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v19    # "$changed\\45":I
    .end local v35    # "modifier\\45":Landroidx/compose/ui/Modifier;
    .end local v45    # "$composer\\45":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0x10

    .local v1, "$this$dp\\53":I
    const/4 v2, 0x0

    .line 285
    .local v2, "$i$f$getDp\\53\\72":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 72
    .end local v1    # "$this$dp\\53":I
    .end local v2    # "$i$f$getDp\\53\\72":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    move/from16 v1, v26

    invoke-static {v0, v4, v1}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 41
    invoke-static {v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 73
    nop

    .line 112
    .end local v4    # "$composer\\8":Landroidx/compose/runtime/Composer;
    .end local v28    # "$i$a$-Column-LoginSheetKt$LoginSheet$1$1\\8\\112\\0":I
    .end local v30    # "$changed\\8":I
    .end local v34    # "$this$LoginSheet_u24lambda_u246_u24lambda_u245\\8":Landroidx/compose/foundation/layout/ColumnScope;
    invoke-static/range {v40 .. v40}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 111
    .end local v25    # "$changed\\7":I
    .end local v40    # "$composer\\7":Landroidx/compose/runtime/Composer;
    .end local v41    # "$i$a$-Layout-ColumnKt$Column$1\\7\\111\\1":I
    nop

    .line 286
    invoke-interface/range {v66 .. v66}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 90
    invoke-static/range {v66 .. v66}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 287
    nop

    .line 84
    .end local v24    # "$i$f$ReusableComposeNode\\3\\88":I
    .end local v31    # "factory\\3":Lkotlin/jvm/functions/Function0;
    .end local v33    # "$changed\\3":I
    invoke-static/range {v66 .. v66}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 288
    nop

    .line 77
    .end local v12    # "materialized\\2":Landroidx/compose/ui/Modifier;
    .end local v16    # "$changed\\2":I
    .end local v17    # "$i$f$Layout\\2\\83":I
    .end local v21    # "compositeKeyHash\\2":I
    .end local v42    # "localMap\\2":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v66 .. v66}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 289
    nop

    .end local v11    # "$i$f$Column\\1\\36":I
    .end local v14    # "verticalArrangement\\1":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v15    # "horizontalAlignment\\1":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v29    # "modifier\\1":Landroidx/compose/ui/Modifier;
    .end local v32    # "measurePolicy\\1":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v43    # "$changed\\1":I
    .end local v66    # "$composer\\1":Landroidx/compose/runtime/Composer;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 74
    :cond_19
    :goto_12
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final LoginSheet$lambda$7(Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 1

    or-int/lit8 v0, p2, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v0

    invoke-static {p0, p1, p3, v0}, Lcom/dpan/kickmultiviewer/ui/components/LoginSheetKt;->LoginSheet(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
