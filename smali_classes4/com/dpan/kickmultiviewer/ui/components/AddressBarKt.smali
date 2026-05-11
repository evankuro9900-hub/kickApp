.class public final Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;
.super Ljava/lang/Object;
.source "AddressBar.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAddressBar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddressBar.kt\ncom/dpan/kickmultiviewer/ui/components/AddressBarKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 5 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 6 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 7 Composer.kt\nandroidx/compose/runtime/Updater\n+ 8 Box.kt\nandroidx/compose/foundation/layout/BoxKt\n+ 9 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,116:1\n1225#2,6:117\n1225#2,6:123\n1225#2,6:208\n1225#2,6:214\n149#3:129\n149#3:130\n149#3:131\n149#3:132\n149#3:133\n149#3:170\n149#3:171\n149#3:224\n149#3:229\n149#3:236\n99#4:134\n96#4,6:135\n102#4:169\n106#4:228\n79#5,6:141\n86#5,4:156\n90#5,2:166\n79#5,6:179\n86#5,4:194\n90#5,2:204\n94#5:222\n94#5:227\n368#6,9:147\n377#6:168\n368#6,9:185\n377#6:206\n378#6,2:220\n378#6,2:225\n4034#7,6:160\n4034#7,6:198\n71#8:172\n68#8,6:173\n74#8:207\n78#8:223\n81#9:230\n107#9,2:231\n81#9:233\n107#9,2:234\n*S KotlinDebug\n*F\n+ 1 AddressBar.kt\ncom/dpan/kickmultiviewer/ui/components/AddressBarKt\n*L\n58#1:117,6\n59#1:123,6\n86#1:208,6\n81#1:214,6\n68#1:129\n69#1:130\n70#1:131\n72#1:132\n73#1:133\n76#1:170\n77#1:171\n93#1:224\n112#1:229\n113#1:236\n65#1:134\n65#1:135,6\n65#1:169\n65#1:228\n65#1:141,6\n65#1:156,4\n65#1:166,2\n78#1:179,6\n78#1:194,4\n78#1:204,2\n78#1:222\n65#1:227\n65#1:147,9\n65#1:168\n78#1:185,9\n78#1:206\n78#1:220,2\n65#1:225,2\n65#1:160,6\n78#1:198,6\n78#1:172\n78#1:173,6\n78#1:207\n78#1:223\n58#1:230\n58#1:231,2\n59#1:233\n59#1:234,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u001au\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0012\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00010\t2\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000b2\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000b2\u000c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000b2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000fH\u0007\u00a2\u0006\u0002\u0010\u0010\u001a7\u0010\u0011\u001a\u00020\u00012\u0006\u0010\u0012\u001a\u00020\u00132\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000b2\u0006\u0010\u0015\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u0017H\u0003\u00a2\u0006\u0004\u0008\u0018\u0010\u0019\u00a8\u0006\u001a\u00b2\u0006\u0016\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001cX\u008a\u008e\u0002\u00b2\u0006\n\u0010\u001d\u001a\u00020\u0003X\u008a\u008e\u0002"
    }
    d2 = {
        "AddressBar",
        "",
        "url",
        "",
        "accountKey",
        "proxyOn",
        "",
        "canToggleProxy",
        "onSubmit",
        "Lkotlin/Function1;",
        "onRefresh",
        "Lkotlin/Function0;",
        "onToggleProxy",
        "onMore",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "(Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V",
        "ToolbarIconBtn",
        "icon",
        "Landroidx/compose/ui/graphics/vector/ImageVector;",
        "onClick",
        "label",
        "tint",
        "Landroidx/compose/ui/graphics/Color;",
        "ToolbarIconBtn-ww6aTOc",
        "(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V",
        "app",
        "lastSeen",
        "Lkotlin/Pair;",
        "text"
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
.method public static final AddressBar(Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
    .locals 117
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "accountKey"    # Ljava/lang/String;
    .param p2, "proxyOn"    # Z
    .param p3, "canToggleProxy"    # Z
    .param p4, "onSubmit"    # Lkotlin/jvm/functions/Function1;
    .param p5, "onRefresh"    # Lkotlin/jvm/functions/Function0;
    .param p6, "onToggleProxy"    # Lkotlin/jvm/functions/Function0;
    .param p7, "onMore"    # Lkotlin/jvm/functions/Function0;
    .param p8, "modifier"    # Landroidx/compose/ui/Modifier;
    .param p9, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p10, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/Modifier;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v0, p6

    move-object/from16 v14, p7

    move/from16 v15, p10

    const-string v7, "url"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "accountKey"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onSubmit"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onRefresh"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onToggleProxy"

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onMore"

    invoke-static {v14, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    const v7, -0x7104a195

    move-object/from16 v8, p9

    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v8

    .end local p9    # "$composer":Landroidx/compose/runtime/Composer;
    .local v8, "$composer":Landroidx/compose/runtime/Composer;
    const-string v9, "C(AddressBar)P(8!1,7!1,5,4,6,3)57@2337L46,58@2400L32,64@2566L1852:AddressBar.kt#f7o7xb"

    invoke-static {v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v9, p10

    .local v9, "$dirty":I
    and-int/lit8 v10, v15, 0x6

    if-nez v10, :cond_1

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    const/4 v10, 0x4

    goto :goto_0

    :cond_0
    const/4 v10, 0x2

    :goto_0
    or-int/2addr v9, v10

    :cond_1
    and-int/lit8 v10, v15, 0x30

    if-nez v10, :cond_3

    invoke-interface {v8, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const/16 v10, 0x20

    goto :goto_1

    :cond_2
    const/16 v10, 0x10

    :goto_1
    or-int/2addr v9, v10

    :cond_3
    and-int/lit16 v10, v15, 0x180

    if-nez v10, :cond_5

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0x100

    goto :goto_2

    :cond_4
    const/16 v10, 0x80

    :goto_2
    or-int/2addr v9, v10

    :cond_5
    and-int/lit16 v10, v15, 0xc00

    if-nez v10, :cond_7

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v10

    if-eqz v10, :cond_6

    const/16 v10, 0x800

    goto :goto_3

    :cond_6
    const/16 v10, 0x400

    :goto_3
    or-int/2addr v9, v10

    :cond_7
    and-int/lit16 v10, v15, 0x6000

    if-nez v10, :cond_9

    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    const/16 v10, 0x4000

    goto :goto_4

    :cond_8
    const/16 v10, 0x2000

    :goto_4
    or-int/2addr v9, v10

    :cond_9
    const/high16 v10, 0x30000

    and-int/2addr v10, v15

    if-nez v10, :cond_b

    invoke-interface {v8, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    const/high16 v10, 0x20000

    goto :goto_5

    :cond_a
    const/high16 v10, 0x10000

    :goto_5
    or-int/2addr v9, v10

    :cond_b
    const/high16 v10, 0x180000

    and-int/2addr v10, v15

    if-nez v10, :cond_d

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    const/high16 v10, 0x100000

    goto :goto_6

    :cond_c
    const/high16 v10, 0x80000

    :goto_6
    or-int/2addr v9, v10

    :cond_d
    const/high16 v10, 0xc00000

    and-int/2addr v10, v15

    if-nez v10, :cond_f

    invoke-interface {v8, v14}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_e

    const/high16 v10, 0x800000

    goto :goto_7

    :cond_e
    const/high16 v10, 0x400000

    :goto_7
    or-int/2addr v9, v10

    :cond_f
    move/from16 v10, p11

    and-int/lit16 v13, v10, 0x100

    const/high16 v16, 0x6000000

    if-eqz v13, :cond_10

    or-int v9, v9, v16

    move-object/from16 v12, p8

    goto :goto_9

    :cond_10
    and-int v16, v15, v16

    if-nez v16, :cond_12

    move-object/from16 v12, p8

    invoke-interface {v8, v12}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_11

    const/high16 v16, 0x4000000

    goto :goto_8

    :cond_11
    const/high16 v16, 0x2000000

    :goto_8
    or-int v9, v9, v16

    goto :goto_9

    :cond_12
    move-object/from16 v12, p8

    :goto_9
    const v16, 0x2492493

    and-int v11, v9, v16

    const v7, 0x2492492

    if-ne v11, v7, :cond_14

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v7

    if-nez v7, :cond_13

    goto :goto_a

    .line 46
    :cond_13
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v39, v8

    move/from16 v26, v9

    move-object v9, v12

    goto/16 :goto_1a

    .line 57
    :cond_14
    :goto_a
    if-eqz v13, :cond_15

    .line 56
    sget-object v7, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v7, Landroidx/compose/ui/Modifier;

    .end local p8    # "modifier":Landroidx/compose/ui/Modifier;
    .local v7, "modifier":Landroidx/compose/ui/Modifier;
    goto :goto_b

    .line 57
    .end local v7    # "modifier":Landroidx/compose/ui/Modifier;
    .restart local p8    # "modifier":Landroidx/compose/ui/Modifier;
    :cond_15
    move-object v7, v12

    .line 56
    .end local p8    # "modifier":Landroidx/compose/ui/Modifier;
    .restart local v7    # "modifier":Landroidx/compose/ui/Modifier;
    :goto_b
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v11

    if-eqz v11, :cond_16

    const/4 v11, -0x1

    const-string v12, "com.dpan.kickmultiviewer.ui.components.AddressBar (AddressBar.kt:56)"

    const v13, -0x7104a195

    invoke-static {v13, v9, v11, v12}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 58
    :cond_16
    const v11, -0x42626b87

    const-string v12, "CC(remember):AddressBar.kt#9igjgp"

    invoke-static {v8, v11, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v11, 0x0

    .local v11, "invalid\\1":Z
    move-object v13, v8

    .local v13, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 117
    .local v16, "$i$f$cache\\1\\58":I
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .local v0, "it\\1":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 118
    .local v18, "$i$a$-let-ComposerKt$cache$1\\2\\117\\1":I
    sget-object v19, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-ne v0, v3, :cond_17

    .line 119
    const/4 v3, 0x0

    .line 58
    .local v3, "$i$a$-cache-AddressBarKt$AddressBar$lastSeen$2\\3\\119\\0":I
    move-object/from16 p8, v0

    .end local v0    # "it\\1":Ljava/lang/Object;
    .local p8, "it\\1":Ljava/lang/Object;
    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    move/from16 v19, v3

    const/4 v3, 0x2

    .end local v3    # "$i$a$-cache-AddressBarKt$AddressBar$lastSeen$2\\3\\119\\0":I
    .local v19, "$i$a$-cache-AddressBarKt$AddressBar$lastSeen$2\\3\\119\\0":I
    invoke-static {v0, v4, v3, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    .line 119
    .end local v19    # "$i$a$-cache-AddressBarKt$AddressBar$lastSeen$2\\3\\119\\0":I
    nop

    .line 120
    .local v0, "value\\2":Ljava/lang/Object;
    invoke-interface {v13, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 121
    nop

    .end local v0    # "value\\2":Ljava/lang/Object;
    goto :goto_c

    .line 122
    .end local p8    # "it\\1":Ljava/lang/Object;
    .local v0, "it\\1":Ljava/lang/Object;
    :cond_17
    move-object/from16 p8, v0

    .line 118
    .end local v0    # "it\\1":Ljava/lang/Object;
    .restart local p8    # "it\\1":Ljava/lang/Object;
    :goto_c
    nop

    .line 117
    .end local v18    # "$i$a$-let-ComposerKt$cache$1\\2\\117\\1":I
    .end local p8    # "it\\1":Ljava/lang/Object;
    nop

    .line 58
    .end local v11    # "invalid\\1":Z
    .end local v13    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v16    # "$i$f$cache\\1\\58":I
    check-cast v0, Landroidx/compose/runtime/MutableState;

    .local v0, "lastSeen$delegate":Landroidx/compose/runtime/MutableState;
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 59
    const v3, -0x426263b5

    invoke-static {v8, v3, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v3, 0x0

    .local v3, "invalid\\4":Z
    move-object v11, v8

    .local v11, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    const/4 v13, 0x0

    .line 123
    .local v13, "$i$f$cache\\4\\59":I
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    .local v4, "it\\4":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 124
    .local v16, "$i$a$-let-ComposerKt$cache$1\\5\\123\\4":I
    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v19, v3

    .end local v3    # "invalid\\4":Z
    .local v19, "invalid\\4":Z
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v4, v3, :cond_18

    .line 125
    const/4 v3, 0x0

    .line 59
    .local v3, "$i$a$-cache-AddressBarKt$AddressBar$text$2\\6\\125\\0":I
    move/from16 v18, v3

    move-object/from16 v20, v4

    const/4 v3, 0x2

    const/4 v4, 0x0

    .end local v3    # "$i$a$-cache-AddressBarKt$AddressBar$text$2\\6\\125\\0":I
    .end local v4    # "it\\4":Ljava/lang/Object;
    .local v18, "$i$a$-cache-AddressBarKt$AddressBar$text$2\\6\\125\\0":I
    .local v20, "it\\4":Ljava/lang/Object;
    invoke-static {v1, v4, v3, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v18

    .line 125
    .end local v18    # "$i$a$-cache-AddressBarKt$AddressBar$text$2\\6\\125\\0":I
    move-object/from16 v3, v18

    .line 126
    .local v3, "value\\5":Ljava/lang/Object;
    invoke-interface {v11, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 127
    nop

    .end local v3    # "value\\5":Ljava/lang/Object;
    goto :goto_d

    .line 128
    .end local v20    # "it\\4":Ljava/lang/Object;
    .restart local v4    # "it\\4":Ljava/lang/Object;
    :cond_18
    move-object/from16 v20, v4

    .end local v4    # "it\\4":Ljava/lang/Object;
    .restart local v20    # "it\\4":Ljava/lang/Object;
    move-object/from16 v3, v20

    .line 124
    :goto_d
    nop

    .line 123
    .end local v16    # "$i$a$-let-ComposerKt$cache$1\\5\\123\\4":I
    .end local v20    # "it\\4":Ljava/lang/Object;
    nop

    .line 59
    .end local v11    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .end local v13    # "$i$f$cache\\4\\59":I
    .end local v19    # "invalid\\4":Z
    check-cast v3, Landroidx/compose/runtime/MutableState;

    .local v3, "text$delegate":Landroidx/compose/runtime/MutableState;
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 60
    invoke-static {v0}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$1(Landroidx/compose/runtime/MutableState;)Lkotlin/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-static {v0}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$1(Landroidx/compose/runtime/MutableState;)Lkotlin/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a

    .line 61
    :cond_19
    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$2(Landroidx/compose/runtime/MutableState;Lkotlin/Pair;)V

    .line 62
    invoke-static {v3, v1}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 66
    :cond_1a
    nop

    .line 67
    const/4 v4, 0x0

    const/4 v11, 0x1

    move-object/from16 v16, v0

    const/4 v13, 0x0

    .end local v0    # "lastSeen$delegate":Landroidx/compose/runtime/MutableState;
    .local v16, "lastSeen$delegate":Landroidx/compose/runtime/MutableState;
    invoke-static {v7, v4, v11, v13}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 68
    const/16 v11, 0xc

    .local v11, "$this$dp\\7":I
    const/16 v19, 0x0

    .line 129
    .local v19, "$i$f$getDp\\7\\68":I
    int-to-float v4, v11

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 68
    .end local v11    # "$this$dp\\7":I
    .end local v19    # "$i$f$getDp\\7\\68":I
    const/4 v1, 0x2

    const/4 v11, 0x0

    invoke-static {v0, v4, v11, v1, v13}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 69
    const/16 v1, 0x2c

    .local v1, "$this$dp\\8":I
    const/4 v4, 0x0

    .line 130
    .local v4, "$i$f$getDp\\8\\69":I
    int-to-float v11, v1

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 69
    .end local v1    # "$this$dp\\8":I
    .end local v4    # "$i$f$getDp\\8\\69":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 70
    const/16 v1, 0xc

    .local v1, "$this$dp\\9":I
    const/4 v4, 0x0

    .line 131
    .local v4, "$i$f$getDp\\9\\70":I
    int-to-float v11, v1

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 70
    .end local v1    # "$this$dp\\9":I
    .end local v4    # "$i$f$getDp\\9\\70":I
    invoke-static {v1}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v0, v1}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v21

    .line 71
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk800()J

    move-result-wide v22

    const/16 v25, 0x2

    const/16 v26, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v26}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 72
    const/4 v1, 0x1

    .local v1, "$this$dp\\10":I
    const/4 v4, 0x0

    .line 132
    .local v4, "$i$f$getDp\\10\\72":I
    int-to-float v11, v1

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 72
    .end local v1    # "$this$dp\\10":I
    .end local v4    # "$i$f$getDp\\10\\72":I
    sget-object v4, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v21

    const/16 v27, 0xe

    const/16 v28, 0x0

    const v23, 0x3d75c28f    # 0.06f

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object v4, v7

    .end local v7    # "modifier":Landroidx/compose/ui/Modifier;
    .local v4, "modifier":Landroidx/compose/ui/Modifier;
    invoke-static/range {v21 .. v28}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v6

    const/16 v11, 0xc

    .local v11, "$this$dp\\11":I
    const/4 v13, 0x0

    .line 132
    .local v13, "$i$f$getDp\\11\\72":I
    int-to-float v2, v11

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 72
    .end local v11    # "$this$dp\\11":I
    .end local v13    # "$i$f$getDp\\11\\72":I
    invoke-static {v2}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v0, v1, v6, v7, v2}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 73
    const/16 v1, 0xa

    .local v1, "$this$dp\\12":I
    const/4 v2, 0x0

    .line 133
    .local v2, "$i$f$getDp\\12\\73":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 73
    .end local v1    # "$this$dp\\12":I
    .end local v2    # "$i$f$getDp\\12\\73":I
    const/4 v2, 0x2

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-static {v0, v1, v11, v2, v13}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 74
    sget-object v1, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v1

    .line 65
    nop

    .local v0, "modifier\\13":Landroidx/compose/ui/Modifier;
    .local v1, "verticalAlignment\\13":Landroidx/compose/ui/Alignment$Vertical;
    const/16 v2, 0x180

    move/from16 v17, v2

    .local v17, "$changed\\13":I
    move-object v6, v8

    .local v6, "$composer\\13":Landroidx/compose/runtime/Composer;
    const/16 v19, 0x0

    .line 134
    .local v19, "$i$f$Row\\13\\65":I
    const v7, 0x2952b718

    const-string v11, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo"

    invoke-static {v6, v7, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 135
    sget-object v7, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v7}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v7

    .line 139
    .local v7, "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v11, v17, 0x3

    and-int/lit8 v11, v11, 0xe

    shr-int/lit8 v13, v17, 0x3

    and-int/lit8 v13, v13, 0x70

    or-int/2addr v11, v13

    invoke-static {v7, v1, v6, v11}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v11

    .local v11, "measurePolicy\\13":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v13, v17, 0x3

    and-int/lit8 v13, v13, 0x70

    .line 140
    move/from16 v21, v13

    .local v21, "$changed\\14":I
    const/16 v22, 0x0

    .line 141
    .local v22, "$i$f$Layout\\14\\140":I
    const v13, -0x4ee9b9da

    const-string v2, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v6, v13, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 142
    const/4 v13, 0x0

    invoke-static {v6, v13}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v25

    .line 143
    .local v25, "compositeKeyHash\\14":I
    move/from16 v26, v9

    .end local v9    # "$dirty":I
    .local v26, "$dirty":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v9

    .line 144
    .local v9, "localMap\\14":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v6, v0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v10

    .line 146
    .local v10, "materialized\\14":Landroidx/compose/ui/Modifier;
    sget-object v27, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v27 .. v27}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v27

    shl-int/lit8 v13, v21, 0x6

    and-int/lit16 v13, v13, 0x380

    move-object/from16 v29, v0

    .end local v0    # "modifier\\13":Landroidx/compose/ui/Modifier;
    .local v29, "modifier\\13":Landroidx/compose/ui/Modifier;
    const/4 v0, 0x6

    or-int/2addr v13, v0

    .line 145
    move/from16 v30, v13

    .local v30, "$changed\\15":I
    move-object/from16 v13, v27

    .local v13, "factory\\15":Lkotlin/jvm/functions/Function0;
    const/16 v27, 0x0

    .line 147
    .local v27, "$i$f$ReusableComposeNode\\15\\145":I
    move/from16 v31, v0

    const v0, -0x2942ffcf

    move-object/from16 v32, v1

    .end local v1    # "verticalAlignment\\13":Landroidx/compose/ui/Alignment$Vertical;
    .local v32, "verticalAlignment\\13":Landroidx/compose/ui/Alignment$Vertical;
    const-string v1, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v6, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 148
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_1b

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 149
    :cond_1b
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 150
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 151
    invoke-interface {v6, v13}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_e

    .line 153
    :cond_1c
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 155
    :goto_e
    invoke-static {v6}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v0

    .local v0, "$this$Layout_u24lambda_u240\\16":Landroidx/compose/runtime/Composer;
    const/16 v34, 0x0

    .line 156
    .local v34, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\16\\155\\14":I
    sget-object v35, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v36, v4

    .end local v4    # "modifier":Landroidx/compose/ui/Modifier;
    .local v36, "modifier":Landroidx/compose/ui/Modifier;
    invoke-virtual/range {v35 .. v35}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v0, v11, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 157
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v0, v9, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 159
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    .local v4, "block\\17":Lkotlin/jvm/functions/Function2;
    const/16 v35, 0x0

    .line 160
    .local v35, "$i$f$set-impl\\17\\159":I
    move-object/from16 v37, v0

    .local v37, "$this$set_impl_u24lambda_u240\\17":Landroidx/compose/runtime/Composer;
    const/16 v38, 0x0

    .line 161
    .local v38, "$i$a$-with-Updater$set$1\\18\\160\\17":I
    invoke-interface/range {v37 .. v37}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v39

    if-nez v39, :cond_1e

    move-object/from16 v39, v6

    .end local v6    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .local v39, "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-interface/range {v37 .. v37}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v40, v7

    .end local v7    # "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v40, "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1d

    goto :goto_f

    :cond_1d
    move-object/from16 v7, v37

    goto :goto_10

    .end local v39    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .end local v40    # "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .restart local v6    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .restart local v7    # "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    :cond_1e
    move-object/from16 v39, v6

    move-object/from16 v40, v7

    .line 162
    .end local v6    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .end local v7    # "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .restart local v39    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .restart local v40    # "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    :goto_f
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object/from16 v7, v37

    .end local v37    # "$this$set_impl_u24lambda_u240\\17":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240\\17":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 163
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6, v4}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 165
    :goto_10
    nop

    .line 160
    .end local v7    # "$this$set_impl_u24lambda_u240\\17":Landroidx/compose/runtime/Composer;
    .end local v38    # "$i$a$-with-Updater$set$1\\18\\160\\17":I
    nop

    .line 165
    nop

    .line 166
    .end local v4    # "block\\17":Lkotlin/jvm/functions/Function2;
    .end local v35    # "$i$f$set-impl\\17\\159":I
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v0, v10, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 167
    nop

    .line 155
    .end local v0    # "$this$Layout_u24lambda_u240\\16":Landroidx/compose/runtime/Composer;
    .end local v34    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\16\\155\\14":I
    nop

    .line 168
    shr-int/lit8 v0, v30, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\19":I
    move-object/from16 v4, v39

    .local v4, "$composer\\19":Landroidx/compose/runtime/Composer;
    const/16 v34, 0x0

    .line 169
    .local v34, "$i$a$-Layout-RowKt$Row$1\\19\\168\\13":I
    const v6, -0x184f2606

    const-string v7, "C101@5126L9:Row.kt#2w3rfo"

    invoke-static {v4, v6, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v6, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v7, v17, 0x6

    and-int/lit8 v7, v7, 0x70

    or-int/lit8 v35, v7, 0x6

    .local v35, "$changed\\20":I
    check-cast v6, Landroidx/compose/foundation/layout/RowScope;

    .local v6, "$this$AddressBar_u24lambda_u2411\\20":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v41, v6

    .end local v6    # "$this$AddressBar_u24lambda_u2411\\20":Landroidx/compose/foundation/layout/RowScope;
    .local v41, "$this$AddressBar_u24lambda_u2411\\20":Landroidx/compose/foundation/layout/RowScope;
    move-object v6, v4

    .local v6, "$composer\\20":Landroidx/compose/runtime/Composer;
    const/16 v37, 0x0

    .line 76
    .local v37, "$i$a$-Row-AddressBarKt$AddressBar$1\\20\\169\\0":I
    const v7, 0x5e4a163c

    move/from16 v38, v0

    .end local v0    # "$changed\\19":I
    .local v38, "$changed\\19":I
    const-string v0, "C75@3048L11,75@2972L138,76@3119L28,77@3156L806,92@3971L28,93@4008L78,94@4095L235,100@4339L73:AddressBar.kt#f7o7xb"

    invoke-static {v6, v7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v0}, Landroidx/compose/material/icons/outlined/PublicKt;->getPublic(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v42

    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v7, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v6, v7}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v45

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v7, 0x10

    .local v7, "$this$dp\\21":I
    const/16 v43, 0x0

    .line 170
    .local v43, "$i$f$getDp\\21\\76":I
    move-object/from16 v50, v4

    .end local v4    # "$composer\\19":Landroidx/compose/runtime/Composer;
    .local v50, "$composer\\19":Landroidx/compose/runtime/Composer;
    int-to-float v4, v7

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 76
    .end local v7    # "$this$dp\\21":I
    .end local v43    # "$i$f$getDp\\21\\76":I
    invoke-static {v0, v4}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v44

    const/16 v48, 0x1b0

    const/16 v49, 0x0

    const/16 v43, 0x0

    move-object/from16 v47, v6

    .end local v6    # "$composer\\20":Landroidx/compose/runtime/Composer;
    .local v47, "$composer\\20":Landroidx/compose/runtime/Composer;
    invoke-static/range {v42 .. v49}, Landroidx/compose/material3/IconKt;->Icon-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    .line 77
    move-object/from16 v4, v47

    .end local v47    # "$composer\\20":Landroidx/compose/runtime/Composer;
    .local v4, "$composer\\20":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v6, 0x8

    .local v6, "$this$dp\\22":I
    const/4 v7, 0x0

    .line 171
    .local v7, "$i$f$getDp\\22\\77":I
    move/from16 v42, v7

    .end local v7    # "$i$f$getDp\\22\\77":I
    .local v42, "$i$f$getDp\\22\\77":I
    int-to-float v7, v6

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 77
    .end local v6    # "$this$dp\\22":I
    .end local v42    # "$i$f$getDp\\22\\77":I
    invoke-static {v0, v6}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    move/from16 v6, v31

    invoke-static {v0, v4, v6}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 78
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v42, v0

    check-cast v42, Landroidx/compose/ui/Modifier;

    const/16 v45, 0x2

    const/16 v46, 0x0

    const/high16 v43, 0x3f800000    # 1.0f

    const/16 v44, 0x0

    invoke-static/range {v41 .. v46}, Landroidx/compose/foundation/layout/RowScope;->weight$default(Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .local v0, "modifier\\23":Landroidx/compose/ui/Modifier;
    const/4 v6, 0x0

    .local v6, "$changed\\23":I
    move-object v7, v4

    .local v7, "$composer\\23":Landroidx/compose/runtime/Composer;
    const/16 v42, 0x0

    .line 172
    .local v42, "$i$f$Box\\23\\78":I
    move/from16 v43, v6

    .end local v6    # "$changed\\23":I
    .local v43, "$changed\\23":I
    const v6, 0x2bb5b5d7

    move-object/from16 v44, v8

    .end local v8    # "$composer":Landroidx/compose/runtime/Composer;
    .local v44, "$composer":Landroidx/compose/runtime/Composer;
    const-string v8, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo"

    invoke-static {v7, v6, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 173
    sget-object v6, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object v6

    .line 174
    .local v6, "contentAlignment\\23":Landroidx/compose/ui/Alignment;
    const/4 v8, 0x0

    .line 177
    .local v8, "propagateMinConstraints\\23":Z
    move-object/from16 v45, v9

    .end local v9    # "localMap\\14":Landroidx/compose/runtime/CompositionLocalMap;
    .local v45, "localMap\\14":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v6, v8}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    .local v9, "measurePolicy\\23":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v46, v43, 0x3

    and-int/lit8 v46, v46, 0x70

    .line 178
    nop

    .local v46, "$changed\\24":I
    const/16 v47, 0x0

    .line 179
    .local v47, "$i$f$Layout\\24\\178":I
    move-object/from16 v48, v6

    const v6, -0x4ee9b9da

    .end local v6    # "contentAlignment\\23":Landroidx/compose/ui/Alignment;
    .local v48, "contentAlignment\\23":Landroidx/compose/ui/Alignment;
    invoke-static {v7, v6, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 180
    const/4 v2, 0x0

    invoke-static {v7, v2}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v6

    .line 181
    .local v6, "compositeKeyHash\\24":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v2

    .line 182
    .local v2, "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v24, v6

    .end local v6    # "compositeKeyHash\\24":I
    .local v24, "compositeKeyHash\\24":I
    invoke-static {v7, v0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    .line 184
    .local v6, "materialized\\24":Landroidx/compose/ui/Modifier;
    sget-object v49, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v49 .. v49}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v49

    move-object/from16 v51, v0

    .end local v0    # "modifier\\23":Landroidx/compose/ui/Modifier;
    .local v51, "modifier\\23":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v0, v46, 0x6

    and-int/lit16 v0, v0, 0x380

    const/16 v31, 0x6

    or-int/lit8 v0, v0, 0x6

    .line 183
    nop

    .local v0, "$changed\\25":I
    move-object/from16 v52, v49

    .local v52, "factory\\25":Lkotlin/jvm/functions/Function0;
    const/16 v49, 0x0

    .line 185
    .local v49, "$i$f$ReusableComposeNode\\25\\183":I
    move/from16 v53, v0

    const v0, -0x2942ffcf

    .end local v0    # "$changed\\25":I
    .local v53, "$changed\\25":I
    invoke-static {v7, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 186
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_1f

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 187
    :cond_1f
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 188
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 189
    move-object/from16 v0, v52

    .end local v52    # "factory\\25":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\25":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_11

    .line 191
    .end local v0    # "factory\\25":Lkotlin/jvm/functions/Function0;
    .restart local v52    # "factory\\25":Lkotlin/jvm/functions/Function0;
    :cond_20
    move-object/from16 v0, v52

    .end local v52    # "factory\\25":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\25":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 193
    :goto_11
    invoke-static {v7}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v1

    .local v1, "$this$Layout_u24lambda_u240\\26":Landroidx/compose/runtime/Composer;
    const/16 v33, 0x0

    .line 194
    .local v33, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\26\\193\\24":I
    sget-object v52, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v54, v0

    .end local v0    # "factory\\25":Lkotlin/jvm/functions/Function0;
    .local v54, "factory\\25":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v52 .. v52}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v9, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 195
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 197
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .local v0, "block\\27":Lkotlin/jvm/functions/Function2;
    const/16 v52, 0x0

    .line 198
    .local v52, "$i$f$set-impl\\27\\197":I
    move-object/from16 v55, v1

    .local v55, "$this$set_impl_u24lambda_u240\\27":Landroidx/compose/runtime/Composer;
    const/16 v56, 0x0

    .line 199
    .local v56, "$i$a$-with-Updater$set$1\\28\\198\\27":I
    invoke-interface/range {v55 .. v55}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v57

    if-nez v57, :cond_22

    move-object/from16 v57, v2

    .end local v2    # "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    .local v57, "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v55 .. v55}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v58, v7

    .end local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .local v58, "$composer\\23":Landroidx/compose/runtime/Composer;
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    goto :goto_12

    :cond_21
    move-object/from16 v7, v55

    goto :goto_13

    .end local v57    # "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v58    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .restart local v2    # "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    :cond_22
    move-object/from16 v57, v2

    move-object/from16 v58, v7

    .line 200
    .end local v2    # "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v7    # "$composer\\23":Landroidx/compose/runtime/Composer;
    .restart local v57    # "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v58    # "$composer\\23":Landroidx/compose/runtime/Composer;
    :goto_12
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v7, v55

    .end local v55    # "$this$set_impl_u24lambda_u240\\27":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240\\27":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 201
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 203
    :goto_13
    nop

    .line 198
    .end local v7    # "$this$set_impl_u24lambda_u240\\27":Landroidx/compose/runtime/Composer;
    .end local v56    # "$i$a$-with-Updater$set$1\\28\\198\\27":I
    nop

    .line 203
    nop

    .line 204
    .end local v0    # "block\\27":Lkotlin/jvm/functions/Function2;
    .end local v52    # "$i$f$set-impl\\27\\197":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v6, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 205
    nop

    .line 193
    .end local v1    # "$this$Layout_u24lambda_u240\\26":Landroidx/compose/runtime/Composer;
    .end local v33    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\26\\193\\24":I
    nop

    .line 206
    shr-int/lit8 v0, v53, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\29":I
    move-object/from16 v1, v58

    .local v1, "$composer\\29":Landroidx/compose/runtime/Composer;
    const/4 v2, 0x0

    .line 207
    .local v2, "$i$a$-Layout-BoxKt$Box$1\\29\\206\\23":I
    const v7, -0x7ff519f7    # -1.000876E-39f

    move/from16 v33, v0

    .end local v0    # "$changed\\29":I
    .local v33, "$changed\\29":I
    const-string v0, "C73@3429L9:Box.kt#2w3rfo"

    invoke-static {v1, v7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    shr-int/lit8 v7, v43, 0x6

    and-int/lit8 v7, v7, 0x70

    const/16 v31, 0x6

    or-int/lit8 v7, v7, 0x6

    .local v7, "$changed\\30":I
    check-cast v0, Landroidx/compose/foundation/layout/BoxScope;

    .local v0, "$this$AddressBar_u24lambda_u2411_u24lambda_u2410\\30":Landroidx/compose/foundation/layout/BoxScope;
    move-object/from16 v75, v1

    .local v75, "$composer\\30":Landroidx/compose/runtime/Composer;
    const/16 v52, 0x0

    .line 79
    .local v52, "$i$a$-Box-AddressBarKt$AddressBar$1$1\\30\\207\\20":I
    move-object/from16 v55, v0

    .end local v0    # "$this$AddressBar_u24lambda_u2411_u24lambda_u2410\\30":Landroidx/compose/foundation/layout/BoxScope;
    .local v55, "$this$AddressBar_u24lambda_u2411_u24lambda_u2410\\30":Landroidx/compose/foundation/layout/BoxScope;
    const v0, 0x3ea54b8

    move-object/from16 v56, v1

    .end local v1    # "$composer\\29":Landroidx/compose/runtime/Composer;
    .local v56, "$composer\\29":Landroidx/compose/runtime/Composer;
    const-string v1, "C82@3376L10,82@3425L11,85@3672L18,80@3284L13,78@3206L552:AddressBar.kt#f7o7xb"

    move/from16 v84, v2

    move-object/from16 v2, v75

    .end local v75    # "$composer\\30":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\30":Landroidx/compose/runtime/Composer;
    .local v84, "$i$a$-Layout-BoxKt$Box$1\\29\\206\\23":I
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 80
    invoke-static {v3}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v59

    .line 83
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v2, v1}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getBodyMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v85

    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v2, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnBackground-0d7_KjU()J

    move-result-wide v86

    const v115, 0xfffffe

    const/16 v116, 0x0

    const-wide/16 v88, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const/16 v92, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    const-wide/16 v95, 0x0

    const/16 v97, 0x0

    const/16 v98, 0x0

    const/16 v99, 0x0

    const-wide/16 v100, 0x0

    const/16 v102, 0x0

    const/16 v103, 0x0

    const/16 v104, 0x0

    const/16 v105, 0x0

    const/16 v106, 0x0

    const-wide/16 v107, 0x0

    const/16 v109, 0x0

    const/16 v110, 0x0

    const/16 v111, 0x0

    const/16 v112, 0x0

    const/16 v113, 0x0

    const/16 v114, 0x0

    invoke-static/range {v85 .. v116}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v64

    .line 84
    new-instance v0, Landroidx/compose/ui/graphics/SolidColor;

    move-object v1, v6

    move/from16 v85, v7

    .end local v6    # "materialized\\24":Landroidx/compose/ui/Modifier;
    .end local v7    # "$changed\\30":I
    .local v1, "materialized\\24":Landroidx/compose/ui/Modifier;
    .local v85, "$changed\\30":I
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v6

    move-object/from16 v86, v1

    const/4 v1, 0x0

    .end local v1    # "materialized\\24":Landroidx/compose/ui/Modifier;
    .local v86, "materialized\\24":Landroidx/compose/ui/Modifier;
    invoke-direct {v0, v6, v7, v1}, Landroidx/compose/ui/graphics/SolidColor;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 85
    new-instance v65, Landroidx/compose/foundation/text/KeyboardOptions;

    sget-object v1, Landroidx/compose/ui/text/input/KeyboardType;->Companion:Landroidx/compose/ui/text/input/KeyboardType$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/text/input/KeyboardType$Companion;->getUri-PjHm6EE()I

    move-result v68

    sget-object v1, Landroidx/compose/ui/text/input/ImeAction;->Companion:Landroidx/compose/ui/text/input/ImeAction$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/text/input/ImeAction$Companion;->getGo-eUduSuo()I

    move-result v69

    const/16 v73, 0x73

    const/16 v74, 0x0

    const/16 v66, 0x0

    const/16 v67, 0x0

    const/16 v70, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    invoke-direct/range {v65 .. v74}, Landroidx/compose/foundation/text/KeyboardOptions;-><init>(ILjava/lang/Boolean;IILandroidx/compose/ui/text/input/PlatformImeOptions;Ljava/lang/Boolean;Landroidx/compose/ui/text/intl/LocaleList;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 86
    const v1, -0x4a3207ed

    invoke-static {v2, v1, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v1, 0xe000

    and-int v1, v26, v1

    const/16 v6, 0x4000

    if-ne v1, v6, :cond_23

    const/16 v28, 0x1

    goto :goto_14

    :cond_23
    const/16 v28, 0x0

    .local v28, "invalid\\31":Z
    :goto_14
    move-object v1, v2

    .local v1, "$this$cache\\31":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 208
    .local v6, "$i$f$cache\\31\\86":I
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\31":Ljava/lang/Object;
    const/16 v60, 0x0

    .line 209
    .local v60, "$i$a$-let-ComposerKt$cache$1\\32\\208\\31":I
    if-nez v28, :cond_25

    sget-object v61, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 p9, v0

    invoke-virtual/range {v61 .. v61}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v7, v0, :cond_24

    goto :goto_15

    .line 213
    :cond_24
    move-object v0, v7

    goto :goto_16

    .line 209
    :cond_25
    move-object/from16 p9, v0

    .line 210
    :goto_15
    const/4 v0, 0x0

    .line 86
    .local v0, "$i$a$-cache-AddressBarKt$AddressBar$1$1$1\\33\\210\\30":I
    move/from16 v61, v0

    .end local v0    # "$i$a$-cache-AddressBarKt$AddressBar$1$1$1\\33\\210\\30":I
    .local v61, "$i$a$-cache-AddressBarKt$AddressBar$1$1$1\\33\\210\\30":I
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda2;

    invoke-direct {v0, v5, v3}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;)V

    .line 210
    .end local v61    # "$i$a$-cache-AddressBarKt$AddressBar$1$1$1\\33\\210\\30":I
    nop

    .line 211
    .local v0, "value\\32":Ljava/lang/Object;
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 212
    nop

    .line 209
    .end local v0    # "value\\32":Ljava/lang/Object;
    :goto_16
    nop

    .line 208
    .end local v7    # "it\\31":Ljava/lang/Object;
    .end local v60    # "$i$a$-let-ComposerKt$cache$1\\32\\208\\31":I
    nop

    .line 86
    .end local v1    # "$this$cache\\31":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\31\\86":I
    .end local v28    # "invalid\\31":Z
    move-object/from16 v68, v0

    check-cast v68, Lkotlin/jvm/functions/Function1;

    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    new-instance v66, Landroidx/compose/foundation/text/KeyboardActions;

    const/16 v67, 0x0

    const/16 v69, 0x0

    const/16 v70, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    const/16 v73, 0x3d

    const/16 v74, 0x0

    invoke-direct/range {v66 .. v74}, Landroidx/compose/foundation/text/KeyboardActions;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 87
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v0, v6, v1, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v61

    .line 80
    nop

    .line 81
    const v0, -0x4a323872

    invoke-static {v2, v0, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v0, 0x0

    .local v0, "invalid\\34":Z
    move-object v1, v2

    .local v1, "$this$cache\\34":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 214
    .local v6, "$i$f$cache\\34\\81":I
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\34":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 215
    .local v12, "$i$a$-let-ComposerKt$cache$1\\35\\214\\34":I
    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 p8, v0

    .end local v0    # "invalid\\34":Z
    .local p8, "invalid\\34":Z
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v7, v0, :cond_26

    .line 216
    const/4 v0, 0x0

    .line 81
    .local v0, "$i$a$-cache-AddressBarKt$AddressBar$1$1$2\\36\\216\\30":I
    move/from16 v18, v0

    .end local v0    # "$i$a$-cache-AddressBarKt$AddressBar$1$1$2\\36\\216\\30":I
    .local v18, "$i$a$-cache-AddressBarKt$AddressBar$1$1$2\\36\\216\\30":I
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda3;

    invoke-direct {v0, v3}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 216
    .end local v18    # "$i$a$-cache-AddressBarKt$AddressBar$1$1$2\\36\\216\\30":I
    nop

    .line 217
    .local v0, "value\\35":Ljava/lang/Object;
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 218
    nop

    .end local v0    # "value\\35":Ljava/lang/Object;
    goto :goto_17

    .line 219
    :cond_26
    move-object v0, v7

    .line 215
    :goto_17
    nop

    .line 214
    .end local v7    # "it\\34":Ljava/lang/Object;
    .end local v12    # "$i$a$-let-ComposerKt$cache$1\\35\\214\\34":I
    nop

    .line 81
    .end local v1    # "$this$cache\\34":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\34\\81":I
    .end local p8    # "invalid\\34":Z
    move-object/from16 v60, v0

    check-cast v60, Lkotlin/jvm/functions/Function1;

    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 87
    nop

    .line 83
    nop

    .line 85
    nop

    .line 86
    nop

    .line 82
    nop

    .line 84
    move-object/from16 v73, p9

    check-cast v73, Landroidx/compose/ui/graphics/Brush;

    .line 79
    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v67, 0x1

    const/16 v68, 0x0

    const/16 v69, 0x0

    const/16 v70, 0x0

    const/16 v71, 0x0

    const/16 v72, 0x0

    const/16 v74, 0x0

    const v76, 0x61801b0

    const/16 v77, 0x6000

    const v78, 0xbe18

    move-object/from16 v75, v2

    .end local v2    # "$composer\\30":Landroidx/compose/runtime/Composer;
    .restart local v75    # "$composer\\30":Landroidx/compose/runtime/Composer;
    invoke-static/range {v59 .. v78}, Landroidx/compose/foundation/text/BasicTextFieldKt;->BasicTextField(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZIILandroidx/compose/ui/text/input/VisualTransformation;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    .line 89
    .end local v75    # "$composer\\30":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\30":Landroidx/compose/runtime/Composer;
    invoke-static {v3}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_27

    const v0, 0x3f2e8c0

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "89@3864L10,89@3909L11,89@3809L129"

    invoke-static {v2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 90
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v2, v1}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getBodyMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v79

    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v2, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v61

    const/16 v82, 0x0

    const v83, 0xfffa

    const-string v59, "https://kick.com/channel"

    const/16 v60, 0x0

    const-wide/16 v63, 0x0

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v67, 0x0

    const-wide/16 v68, 0x0

    const/16 v70, 0x0

    const/16 v71, 0x0

    const-wide/16 v72, 0x0

    const/16 v74, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    const/16 v81, 0x6

    move-object/from16 v80, v2

    .end local v2    # "$composer\\30":Landroidx/compose/runtime/Composer;
    .local v80, "$composer\\30":Landroidx/compose/runtime/Composer;
    invoke-static/range {v59 .. v83}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 89
    .end local v80    # "$composer\\30":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\30":Landroidx/compose/runtime/Composer;
    goto :goto_18

    :cond_27
    const v0, 0x3b96f41

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    :goto_18
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 79
    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 92
    nop

    .line 207
    .end local v2    # "$composer\\30":Landroidx/compose/runtime/Composer;
    .end local v52    # "$i$a$-Box-AddressBarKt$AddressBar$1$1\\30\\207\\20":I
    .end local v55    # "$this$AddressBar_u24lambda_u2411_u24lambda_u2410\\30":Landroidx/compose/foundation/layout/BoxScope;
    .end local v85    # "$changed\\30":I
    invoke-static/range {v56 .. v56}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 206
    .end local v33    # "$changed\\29":I
    .end local v56    # "$composer\\29":Landroidx/compose/runtime/Composer;
    .end local v84    # "$i$a$-Layout-BoxKt$Box$1\\29\\206\\23":I
    nop

    .line 220
    invoke-interface/range {v58 .. v58}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 185
    invoke-static/range {v58 .. v58}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 221
    nop

    .line 179
    .end local v49    # "$i$f$ReusableComposeNode\\25\\183":I
    .end local v53    # "$changed\\25":I
    .end local v54    # "factory\\25":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v58 .. v58}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 222
    nop

    .line 172
    .end local v24    # "compositeKeyHash\\24":I
    .end local v46    # "$changed\\24":I
    .end local v47    # "$i$f$Layout\\24\\178":I
    .end local v57    # "localMap\\24":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v86    # "materialized\\24":Landroidx/compose/ui/Modifier;
    invoke-static/range {v58 .. v58}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 223
    nop

    .line 93
    .end local v8    # "propagateMinConstraints\\23":Z
    .end local v9    # "measurePolicy\\23":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v42    # "$i$f$Box\\23\\78":I
    .end local v43    # "$changed\\23":I
    .end local v48    # "contentAlignment\\23":Landroidx/compose/ui/Alignment;
    .end local v51    # "modifier\\23":Landroidx/compose/ui/Modifier;
    .end local v58    # "$composer\\23":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0x8

    .local v1, "$this$dp\\37":I
    const/4 v2, 0x0

    .line 224
    .local v2, "$i$f$getDp\\37\\93":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 93
    .end local v1    # "$this$dp\\37":I
    .end local v2    # "$i$f$getDp\\37\\93":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/4 v6, 0x6

    invoke-static {v0, v4, v6}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 94
    sget-object v0, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v0}, Landroidx/compose/material/icons/outlined/RefreshKt;->getRefresh(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v6

    shr-int/lit8 v0, v26, 0xc

    and-int/lit8 v0, v0, 0x70

    const/16 v1, 0x180

    or-int/lit16 v12, v0, 0x180

    move-object v0, v13

    .end local v13    # "factory\\15":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\15":Lkotlin/jvm/functions/Function0;
    const/16 v13, 0x8

    const-string v8, "Refresh"

    move-object v1, v10

    .end local v10    # "materialized\\14":Landroidx/compose/ui/Modifier;
    .local v1, "materialized\\14":Landroidx/compose/ui/Modifier;
    const-wide/16 v9, 0x0

    move-object/from16 v7, p5

    move-object v2, v1

    move-object v1, v11

    move-object v11, v4

    move-object v4, v0

    move-object/from16 v0, v39

    move-object/from16 v39, v44

    .end local v44    # "$composer":Landroidx/compose/runtime/Composer;
    .local v0, "$composer\\13":Landroidx/compose/runtime/Composer;
    .local v1, "measurePolicy\\13":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v2, "materialized\\14":Landroidx/compose/ui/Modifier;
    .local v4, "factory\\15":Lkotlin/jvm/functions/Function0;
    .local v11, "$composer\\20":Landroidx/compose/runtime/Composer;
    .local v39, "$composer":Landroidx/compose/runtime/Composer;
    invoke-static/range {v6 .. v13}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->ToolbarIconBtn-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 96
    sget-object v6, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v6}, Landroidx/compose/material/icons/outlined/ShieldKt;->getShield(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v6

    .line 97
    nop

    .line 98
    nop

    .line 99
    if-eqz p2, :cond_28

    if-eqz p3, :cond_28

    const v7, -0x7091a5b0

    invoke-interface {v11, v7}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v7

    goto :goto_19

    :cond_28
    const v7, -0x7091a089

    invoke-interface {v11, v7}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v7, "98@4291L11"

    invoke-static {v11, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v7, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v8, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v7, v11, v8}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v7

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_19
    move-wide v9, v7

    shr-int/lit8 v7, v26, 0xf

    and-int/lit8 v7, v7, 0x70

    const/16 v8, 0x180

    or-int/lit16 v12, v7, 0x180

    .line 95
    move/from16 v23, v8

    const-string v8, "Proxy"

    const/4 v13, 0x0

    move-object/from16 v7, p6

    move-object/from16 p8, v0

    move/from16 v0, v23

    .end local v0    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .local p8, "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-static/range {v6 .. v13}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->ToolbarIconBtn-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 101
    sget-object v6, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v6}, Landroidx/compose/material/icons/outlined/MoreVertKt;->getMoreVert(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v6

    shr-int/lit8 v7, v26, 0x12

    and-int/lit8 v7, v7, 0x70

    or-int/lit16 v12, v7, 0x180

    const/16 v13, 0x8

    const-string v8, "Menu"

    const-wide/16 v9, 0x0

    move-object v7, v14

    invoke-static/range {v6 .. v13}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->ToolbarIconBtn-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    .line 76
    invoke-static {v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 102
    nop

    .line 169
    .end local v11    # "$composer\\20":Landroidx/compose/runtime/Composer;
    .end local v35    # "$changed\\20":I
    .end local v37    # "$i$a$-Row-AddressBarKt$AddressBar$1\\20\\169\\0":I
    .end local v41    # "$this$AddressBar_u24lambda_u2411\\20":Landroidx/compose/foundation/layout/RowScope;
    invoke-static/range {v50 .. v50}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 168
    .end local v34    # "$i$a$-Layout-RowKt$Row$1\\19\\168\\13":I
    .end local v38    # "$changed\\19":I
    .end local v50    # "$composer\\19":Landroidx/compose/runtime/Composer;
    nop

    .line 225
    invoke-interface/range {p8 .. p8}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 147
    invoke-static/range {p8 .. p8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 226
    nop

    .line 141
    .end local v4    # "factory\\15":Lkotlin/jvm/functions/Function0;
    .end local v27    # "$i$f$ReusableComposeNode\\15\\145":I
    .end local v30    # "$changed\\15":I
    invoke-static/range {p8 .. p8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 227
    nop

    .line 134
    .end local v2    # "materialized\\14":Landroidx/compose/ui/Modifier;
    .end local v21    # "$changed\\14":I
    .end local v22    # "$i$f$Layout\\14\\140":I
    .end local v25    # "compositeKeyHash\\14":I
    .end local v45    # "localMap\\14":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {p8 .. p8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 228
    nop

    .end local v1    # "measurePolicy\\13":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v17    # "$changed\\13":I
    .end local v19    # "$i$f$Row\\13\\65":I
    .end local v29    # "modifier\\13":Landroidx/compose/ui/Modifier;
    .end local v32    # "verticalAlignment\\13":Landroidx/compose/ui/Alignment$Vertical;
    .end local v40    # "horizontalArrangement\\13":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local p8    # "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 103
    .end local v3    # "text$delegate":Landroidx/compose/runtime/MutableState;
    .end local v16    # "lastSeen$delegate":Landroidx/compose/runtime/MutableState;
    :cond_29
    move-object/from16 v9, v36

    .end local v36    # "modifier":Landroidx/compose/ui/Modifier;
    .local v9, "modifier":Landroidx/compose/ui/Modifier;
    :goto_1a
    invoke-interface/range {v39 .. v39}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v12

    if-eqz v12, :cond_2a

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda4;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v11, p11

    move v10, v15

    invoke-direct/range {v0 .. v11}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;II)V

    invoke-interface {v12, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_2a
    return-void
.end method

.method private static final AddressBar$lambda$1(Landroidx/compose/runtime/MutableState;)Lkotlin/Pair;
    .locals 4
    .param p0, "$lastSeen$delegate"    # Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 58
    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "this_\\1":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v3, 0x0

    .line 230
    .local v3, "$i$f$getValue\\1\\58":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v1    # "this_\\1":Ljava/lang/Object;
    .end local v2    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v3    # "$i$f$getValue\\1\\58":I
    check-cast v0, Lkotlin/Pair;

    .line 58
    return-object v0
.end method

.method static final AddressBar$lambda$11$lambda$10$lambda$7$lambda$6(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/text/KeyboardActionScope;)Lkotlin/Unit;
    .locals 1
    .param p0, "$onSubmit"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$text$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p2, "$this$KeyboardActions"    # Landroidx/compose/foundation/text/KeyboardActionScope;

    const-string v0, "$this$KeyboardActions"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    invoke-static {p1}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final AddressBar$lambda$11$lambda$10$lambda$9$lambda$8(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .param p0, "$text$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p1, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-static {p0, p1}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final AddressBar$lambda$12(Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 13

    or-int/lit8 v0, p9, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v11

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v12, p10

    move-object/from16 v10, p11

    invoke-static/range {v1 .. v12}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->AddressBar(Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final AddressBar$lambda$2(Landroidx/compose/runtime/MutableState;Lkotlin/Pair;)V
    .locals 5
    .param p0, "$lastSeen$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p1, "<set-?>"    # Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 58
    const/4 v0, 0x0

    .local v0, "this_\\1":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    move-object v2, p1

    .local v2, "value\\1":Ljava/lang/Object;
    move-object v3, p0

    .local v3, "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    const/4 v4, 0x0

    .line 231
    .local v4, "$i$f$setValue\\1\\58":I
    invoke-interface {v3, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 232
    nop

    .line 58
    .end local v0    # "this_\\1":Ljava/lang/Object;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "value\\1":Ljava/lang/Object;
    .end local v3    # "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    .end local v4    # "$i$f$setValue\\1\\58":I
    return-void
.end method

.method private static final AddressBar$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;
    .locals 4
    .param p0, "$text$delegate"    # Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 59
    move-object v0, p0

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "this_\\1":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v3, 0x0

    .line 233
    .local v3, "$i$f$getValue\\1\\59":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v1    # "this_\\1":Ljava/lang/Object;
    .end local v2    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v3    # "$i$f$getValue\\1\\59":I
    check-cast v0, Ljava/lang/String;

    .line 59
    return-object v0
.end method

.method private static final AddressBar$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    .locals 5
    .param p0, "$text$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p1, "<set-?>"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 59
    const/4 v0, 0x0

    .local v0, "this_\\1":Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    move-object v2, p1

    .local v2, "value\\1":Ljava/lang/Object;
    move-object v3, p0

    .local v3, "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    const/4 v4, 0x0

    .line 234
    .local v4, "$i$f$setValue\\1\\59":I
    invoke-interface {v3, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 235
    nop

    .line 59
    .end local v0    # "this_\\1":Ljava/lang/Object;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "value\\1":Ljava/lang/Object;
    .end local v3    # "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    .end local v4    # "$i$f$setValue\\1\\59":I
    return-void
.end method

.method private static final ToolbarIconBtn-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V
    .locals 16
    .param p0, "icon"    # Landroidx/compose/ui/graphics/vector/ImageVector;
    .param p1, "onClick"    # Lkotlin/jvm/functions/Function0;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "tint"    # J
    .param p5, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p6, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/vector/ImageVector;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/String;",
            "J",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    .line 111
    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move/from16 v6, p6

    const v0, 0x158742d8

    move-object/from16 v2, p5

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v13

    .end local p5    # "$composer":Landroidx/compose/runtime/Composer;
    .local v13, "$composer":Landroidx/compose/runtime/Composer;
    const-string v2, "C(ToolbarIconBtn)P(!1,2!,3:c#ui.graphics.Color)111@4691L100,111@4628L163:AddressBar.kt#f7o7xb"

    invoke-static {v13, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v2, p6

    .local v2, "$dirty":I
    and-int/lit8 v4, v6, 0x6

    if-nez v4, :cond_1

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v2, v4

    :cond_1
    and-int/lit8 v4, v6, 0x30

    if-nez v4, :cond_3

    move-object/from16 v7, p1

    invoke-interface {v13, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_1

    :cond_2
    const/16 v4, 0x10

    :goto_1
    or-int/2addr v2, v4

    goto :goto_2

    :cond_3
    move-object/from16 v7, p1

    :goto_2
    and-int/lit16 v4, v6, 0x180

    if-nez v4, :cond_5

    invoke-interface {v13, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v2, v4

    :cond_5
    and-int/lit16 v4, v6, 0xc00

    if-nez v4, :cond_8

    and-int/lit8 v4, p7, 0x8

    if-nez v4, :cond_6

    move-wide/from16 v4, p3

    invoke-interface {v13, v4, v5}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v8

    if-eqz v8, :cond_7

    const/16 v8, 0x800

    goto :goto_4

    :cond_6
    move-wide/from16 v4, p3

    :cond_7
    const/16 v8, 0x400

    :goto_4
    or-int/2addr v2, v8

    goto :goto_5

    :cond_8
    move-wide/from16 v4, p3

    :goto_5
    and-int/lit16 v8, v2, 0x493

    const/16 v9, 0x492

    if-ne v8, v9, :cond_a

    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v8

    if-nez v8, :cond_9

    goto :goto_6

    .line 105
    :cond_9
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move v8, v2

    goto/16 :goto_9

    .line 111
    :cond_a
    :goto_6
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v8, "109@4597L11"

    invoke-static {v13, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v8, v6, 0x1

    if-eqz v8, :cond_c

    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v8

    if-eqz v8, :cond_b

    goto :goto_7

    .line 105
    :cond_b
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v8, p7, 0x8

    if-eqz v8, :cond_d

    and-int/lit16 v2, v2, -0x1c01

    goto :goto_8

    .line 111
    :cond_c
    :goto_7
    and-int/lit8 v8, p7, 0x8

    if-eqz v8, :cond_d

    .line 110
    sget-object v8, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v9, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v8, v13, v9}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v4

    .end local p3    # "tint":J
    .local v4, "tint":J
    and-int/lit16 v2, v2, -0x1c01

    .line 105
    :cond_d
    :goto_8
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v8

    if-eqz v8, :cond_e

    const/4 v8, -0x1

    const-string v9, "com.dpan.kickmultiviewer.ui.components.ToolbarIconBtn (AddressBar.kt:110)"

    invoke-static {v0, v2, v8, v9}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 112
    :cond_e
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v8, 0x1c

    .local v8, "$this$dp\\1":I
    const/4 v9, 0x0

    .line 229
    .local v9, "$i$f$getDp\\1\\112":I
    int-to-float v10, v8

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 112
    .end local v8    # "$this$dp\\1":I
    .end local v9    # "$i$f$getDp\\1\\112":I
    invoke-static {v0, v8}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v8

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1, v3, v4, v5}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;J)V

    const/16 v9, 0x36

    const v10, -0x15807225

    const/4 v11, 0x1

    invoke-static {v10, v11, v0, v13, v9}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/functions/Function2;

    shr-int/lit8 v0, v2, 0x3

    and-int/lit8 v0, v0, 0xe

    const v9, 0x30030

    or-int v14, v0, v9

    const/16 v15, 0x1c

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v7 .. v15}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 115
    :cond_f
    move v8, v2

    .end local v2    # "$dirty":I
    .local v8, "$dirty":I
    :goto_9
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v9

    if-eqz v9, :cond_10

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda1;

    move-object/from16 v2, p1

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JII)V

    invoke-interface {v9, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_10
    return-void
.end method

.method static final ToolbarIconBtn_ww6aTOc$lambda$13(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;JLandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 10
    .param p0, "$icon"    # Landroidx/compose/ui/graphics/vector/ImageVector;
    .param p1, "$label"    # Ljava/lang/String;
    .param p2, "$tint"    # J
    .param p4, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p5, "$changed"    # I

    const-string v0, "C112@4701L84:AddressBar.kt#f7o7xb"

    invoke-static {p4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p5, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v2, p0

    move-object v3, p1

    move-wide v5, p2

    move-object v7, p4

    goto :goto_1

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "com.dpan.kickmultiviewer.ui.components.ToolbarIconBtn.<anonymous> (AddressBar.kt:112)"

    const v2, -0x15807225

    invoke-static {v2, p5, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 113
    :cond_2
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0x12

    .local v1, "$this$dp\\1":I
    const/4 v2, 0x0

    .line 236
    .local v2, "$i$f$getDp\\1\\113":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 113
    .end local v1    # "$this$dp\\1":I
    .end local v2    # "$i$f$getDp\\1\\113":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/16 v8, 0x180

    const/4 v9, 0x0

    move-object v2, p0

    move-object v3, p1

    move-wide v5, p2

    move-object v7, p4

    .end local p0    # "$icon":Landroidx/compose/ui/graphics/vector/ImageVector;
    .end local p1    # "$label":Ljava/lang/String;
    .end local p2    # "$tint":J
    .end local p4    # "$composer":Landroidx/compose/runtime/Composer;
    .local v2, "$icon":Landroidx/compose/ui/graphics/vector/ImageVector;
    .local v3, "$label":Ljava/lang/String;
    .local v5, "$tint":J
    .local v7, "$composer":Landroidx/compose/runtime/Composer;
    invoke-static/range {v2 .. v9}, Landroidx/compose/material3/IconKt;->Icon-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 114
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final ToolbarIconBtn_ww6aTOc$lambda$14(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 9

    or-int/lit8 v0, p5, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move v8, p6

    move-object/from16 v6, p7

    invoke-static/range {v1 .. v8}, Lcom/dpan/kickmultiviewer/ui/components/AddressBarKt;->ToolbarIconBtn-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
