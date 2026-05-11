.class public final Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;
.super Ljava/lang/Object;
.source "TabBar.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTabBar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TabBar.kt\ncom/dpan/kickmultiviewer/ui/components/TabBarKt\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n+ 7 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 8 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 9 Box.kt\nandroidx/compose/foundation/layout/BoxKt\n*L\n1#1,128:1\n149#2:129\n149#2:179\n149#2:185\n149#2:186\n149#2:187\n149#2:194\n149#2:231\n149#2:232\n149#2:233\n149#2:234\n149#2:235\n149#2:236\n149#2:278\n149#2:287\n149#2:288\n149#2:289\n149#2:296\n149#2:333\n149#2:334\n99#3:130\n96#3,6:131\n102#3:165\n106#3:184\n99#3:195\n96#3,6:196\n102#3:230\n106#3:286\n99#3:297\n96#3,6:298\n102#3:332\n106#3:338\n79#4,6:137\n86#4,4:152\n90#4,2:162\n94#4:183\n79#4,6:202\n86#4,4:217\n90#4,2:227\n79#4,6:249\n86#4,4:264\n90#4,2:274\n94#4:281\n94#4:285\n79#4,6:304\n86#4,4:319\n90#4,2:329\n94#4:337\n368#5,9:143\n377#5:164\n378#5,2:181\n368#5,9:208\n377#5:229\n368#5,9:255\n377#5:276\n378#5,2:279\n378#5,2:283\n368#5,9:310\n377#5:331\n378#5,2:335\n4034#6,6:156\n4034#6,6:221\n4034#6,6:268\n4034#6,6:323\n1915#7:166\n1916#7:180\n1225#8,6:167\n1225#8,6:173\n1225#8,6:188\n1225#8,6:237\n1225#8,6:290\n71#9:243\n69#9,5:244\n74#9:277\n78#9:282\n*S KotlinDebug\n*F\n+ 1 TabBar.kt\ncom/dpan/kickmultiviewer/ui/components/TabBarKt\n*L\n52#1:129\n63#1:179\n80#1:185\n81#1:186\n83#1:187\n85#1:194\n89#1:231\n95#1:232\n96#1:233\n97#1:234\n100#1:235\n101#1:236\n106#1:278\n115#1:287\n116#1:288\n118#1:289\n120#1:296\n123#1:333\n124#1:334\n49#1:130\n49#1:131,6\n49#1:165\n49#1:184\n78#1:195\n78#1:196,6\n78#1:230\n78#1:286\n113#1:297\n113#1:298,6\n113#1:332\n113#1:338\n49#1:137,6\n49#1:152,4\n49#1:162,2\n49#1:183\n78#1:202,6\n78#1:217,4\n78#1:227,2\n98#1:249,6\n98#1:264,4\n98#1:274,2\n98#1:281\n78#1:285\n113#1:304,6\n113#1:319,4\n113#1:329,2\n113#1:337\n49#1:143,9\n49#1:164\n49#1:181,2\n78#1:208,9\n78#1:229\n98#1:255,9\n98#1:276\n98#1:279,2\n78#1:283,2\n113#1:310,9\n113#1:331\n113#1:335,2\n49#1:156,6\n78#1:221,6\n98#1:268,6\n113#1:323,6\n56#1:166\n56#1:180\n60#1:167,6\n61#1:173,6\n84#1:188,6\n103#1:237,6\n119#1:290,6\n98#1:243\n98#1:244,5\n98#1:277\n98#1:282\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u001ae\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u00082\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u00082\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\rH\u0007\u00a2\u0006\u0002\u0010\u000e\u001a9\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u00122\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000b2\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000bH\u0003\u00a2\u0006\u0002\u0010\u0013\u001a\u001b\u0010\u0014\u001a\u00020\u00012\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000bH\u0003\u00a2\u0006\u0002\u0010\u0015\u00a8\u0006\u0016"
    }
    d2 = {
        "TabBar",
        "",
        "accounts",
        "",
        "Lcom/dpan/kickmultiviewer/data/Account;",
        "activeId",
        "",
        "onSelect",
        "Lkotlin/Function1;",
        "onClose",
        "onAdd",
        "Lkotlin/Function0;",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "(Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V",
        "AccountTab",
        "acc",
        "active",
        "",
        "(Lcom/dpan/kickmultiviewer/data/Account;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V",
        "AddTabButton",
        "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V",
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
.method private static final AccountTab(Lcom/dpan/kickmultiviewer/data/Account;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
    .locals 99
    .param p0, "acc"    # Lcom/dpan/kickmultiviewer/data/Account;
    .param p1, "active"    # Z
    .param p2, "onSelect"    # Lkotlin/jvm/functions/Function0;
    .param p3, "onClose"    # Lkotlin/jvm/functions/Function0;
    .param p4, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p5, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)V"
        }
    .end annotation

    .line 75
    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    const v0, 0x9a0bd46

    move-object/from16 v1, p4

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v6

    .end local p4    # "$composer":Landroidx/compose/runtime/Composer;
    .local v6, "$composer":Landroidx/compose/runtime/Composer;
    const-string v1, "C(AccountTab)P(!2,3)83@2997L45,77@2769L1482:TabBar.kt#f7o7xb"

    invoke-static {v6, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v1, p5

    .local v1, "$dirty":I
    and-int/lit8 v7, v5, 0x6

    if-nez v7, :cond_1

    move-object/from16 v7, p0

    invoke-interface {v6, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v9, 0x4

    goto :goto_0

    :cond_0
    const/4 v9, 0x2

    :goto_0
    or-int/2addr v1, v9

    goto :goto_1

    :cond_1
    move-object/from16 v7, p0

    :goto_1
    and-int/lit8 v9, v5, 0x30

    if-nez v9, :cond_3

    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v9

    if-eqz v9, :cond_2

    const/16 v9, 0x20

    goto :goto_2

    :cond_2
    const/16 v9, 0x10

    :goto_2
    or-int/2addr v1, v9

    :cond_3
    and-int/lit16 v9, v5, 0x180

    if-nez v9, :cond_5

    invoke-interface {v6, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x100

    goto :goto_3

    :cond_4
    const/16 v9, 0x80

    :goto_3
    or-int/2addr v1, v9

    :cond_5
    and-int/lit16 v9, v5, 0xc00

    if-nez v9, :cond_7

    invoke-interface {v6, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    const/16 v9, 0x800

    goto :goto_4

    :cond_6
    const/16 v9, 0x400

    :goto_4
    or-int/2addr v1, v9

    :cond_7
    move v9, v1

    .end local v1    # "$dirty":I
    .local v9, "$dirty":I
    and-int/lit16 v1, v9, 0x493

    const/16 v12, 0x492

    if-ne v1, v12, :cond_9

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_5

    .line 69
    :cond_8
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v36, v6

    goto/16 :goto_17

    .line 75
    :cond_9
    :goto_5
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v1, -0x1

    const-string v12, "com.dpan.kickmultiviewer.ui.components.AccountTab (TabBar.kt:74)"

    invoke-static {v0, v9, v1, v12}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 76
    :cond_a
    if-eqz v2, :cond_b

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk800()J

    move-result-wide v0

    goto :goto_6

    :cond_b
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk700()J

    move-result-wide v12

    const/16 v18, 0xe

    const/16 v19, 0x0

    const v14, 0x3f59999a    # 0.85f

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v19}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    :goto_6
    move-wide v13, v0

    .line 77
    .local v13, "bg":J
    if-eqz v2, :cond_c

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v15

    const/16 v21, 0xe

    const/16 v22, 0x0

    const/high16 v17, 0x3f000000    # 0.5f

    goto :goto_7

    :cond_c
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v15

    const/16 v21, 0xe

    const/16 v22, 0x0

    const v17, 0x3d75c28f    # 0.06f

    :goto_7
    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v15 .. v22}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    .line 79
    .local v0, "border":J
    sget-object v12, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v12, Landroidx/compose/ui/Modifier;

    .line 80
    const/16 v15, 0x28

    .local v15, "$this$dp\\1":I
    const/16 v16, 0x0

    .line 185
    .local v16, "$i$f$getDp\\1\\80":I
    int-to-float v11, v15

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 80
    .end local v15    # "$this$dp\\1":I
    .end local v16    # "$i$f$getDp\\1\\80":I
    invoke-static {v12, v11}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v11

    .line 81
    const/16 v12, 0xc

    .local v12, "$this$dp\\2":I
    const/4 v15, 0x0

    .line 186
    .local v15, "$i$f$getDp\\2\\81":I
    int-to-float v8, v12

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 81
    .end local v12    # "$this$dp\\2":I
    .end local v15    # "$i$f$getDp\\2\\81":I
    invoke-static {v8}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v8

    check-cast v8, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v11, v8}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v12

    .line 82
    const/16 v16, 0x2

    const/16 v17, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 83
    const/4 v11, 0x1

    .local v11, "$this$dp\\3":I
    const/4 v12, 0x0

    .line 187
    .local v12, "$i$f$getDp\\3\\83":I
    int-to-float v15, v11

    invoke-static {v15}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 83
    .end local v11    # "$this$dp\\3":I
    .end local v12    # "$i$f$getDp\\3\\83":I
    const/16 v12, 0xc

    .local v12, "$this$dp\\4":I
    const/4 v15, 0x0

    .line 187
    .local v15, "$i$f$getDp\\4\\83":I
    int-to-float v10, v12

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v10

    .line 83
    .end local v12    # "$this$dp\\4":I
    .end local v15    # "$i$f$getDp\\4\\83":I
    invoke-static {v10}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v10

    check-cast v10, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v8, v11, v0, v1, v10}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 84
    invoke-virtual {v7}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v10

    const v11, 0x2466c513

    const-string v12, "CC(remember):TabBar.kt#9igjgp"

    invoke-static {v6, v11, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit16 v11, v9, 0x380

    const/16 v15, 0x100

    if-ne v11, v15, :cond_d

    const/4 v11, 0x1

    goto :goto_8

    :cond_d
    const/4 v11, 0x0

    .local v11, "invalid\\5":Z
    :goto_8
    move-object v15, v6

    .local v15, "$this$cache\\5":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 188
    .local v16, "$i$f$cache\\5\\84":I
    move-wide/from16 v20, v0

    .end local v0    # "border":J
    .local v20, "border":J
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .local v0, "it\\5":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 189
    .local v1, "$i$a$-let-ComposerKt$cache$1\\6\\188\\5":I
    move/from16 v22, v1

    .end local v1    # "$i$a$-let-ComposerKt$cache$1\\6\\188\\5":I
    .local v22, "$i$a$-let-ComposerKt$cache$1\\6\\188\\5":I
    if-nez v11, :cond_f

    sget-object v23, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v23 .. v23}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_e

    goto :goto_9

    .line 193
    :cond_e
    move-object/from16 v23, v0

    goto :goto_a

    .line 190
    :cond_f
    :goto_9
    const/4 v1, 0x0

    .line 84
    .local v1, "$i$a$-cache-TabBarKt$AccountTab$1\\7\\190\\0":I
    move-object/from16 v23, v0

    .end local v0    # "it\\5":Ljava/lang/Object;
    .local v23, "it\\5":Ljava/lang/Object;
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$AccountTab$1$1;

    move/from16 v25, v1

    const/4 v1, 0x0

    .end local v1    # "$i$a$-cache-TabBarKt$AccountTab$1\\7\\190\\0":I
    .local v25, "$i$a$-cache-TabBarKt$AccountTab$1\\7\\190\\0":I
    invoke-direct {v0, v3, v1}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$AccountTab$1$1;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    .line 190
    .end local v25    # "$i$a$-cache-TabBarKt$AccountTab$1\\7\\190\\0":I
    nop

    .line 191
    .local v0, "value\\6":Ljava/lang/Object;
    invoke-interface {v15, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 192
    nop

    .line 189
    .end local v0    # "value\\6":Ljava/lang/Object;
    :goto_a
    nop

    .line 188
    .end local v22    # "$i$a$-let-ComposerKt$cache$1\\6\\188\\5":I
    .end local v23    # "it\\5":Ljava/lang/Object;
    nop

    .line 84
    .end local v11    # "invalid\\5":Z
    .end local v15    # "$this$cache\\5":Landroidx/compose/runtime/Composer;
    .end local v16    # "$i$f$cache\\5\\84":I
    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v8, v10, v0}, Landroidx/compose/ui/input/pointer/SuspendingPointerInputFilterKt;->pointerInput(Landroidx/compose/ui/Modifier;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 85
    const/16 v1, 0x8

    .local v1, "$this$dp\\8":I
    const/4 v8, 0x0

    .line 194
    .local v8, "$i$f$getDp\\8\\85":I
    int-to-float v10, v1

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 85
    .end local v1    # "$this$dp\\8":I
    .end local v8    # "$i$f$getDp\\8\\85":I
    const/4 v8, 0x6

    .local v8, "$this$dp\\9":I
    const/4 v10, 0x0

    .line 194
    .local v10, "$i$f$getDp\\9\\85":I
    int-to-float v11, v8

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 85
    .end local v8    # "$this$dp\\9":I
    .end local v10    # "$i$f$getDp\\9\\85":I
    invoke-static {v0, v1, v8}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 86
    sget-object v1, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v1

    .line 78
    const/16 v8, 0x180

    .local v8, "$changed\\10":I
    move-object v10, v6

    .local v0, "modifier\\10":Landroidx/compose/ui/Modifier;
    .local v1, "verticalAlignment\\10":Landroidx/compose/ui/Alignment$Vertical;
    .local v10, "$composer\\10":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 195
    .local v11, "$i$f$Row\\10\\78":I
    const v15, 0x2952b718

    const-string v2, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo"

    invoke-static {v10, v15, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 196
    sget-object v2, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v2}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v2

    .line 200
    .local v2, "horizontalArrangement\\10":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v15, v8, 0x3

    and-int/lit8 v15, v15, 0xe

    shr-int/lit8 v16, v8, 0x3

    and-int/lit8 v16, v16, 0x70

    or-int v15, v15, v16

    invoke-static {v2, v1, v10, v15}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v15

    .local v15, "measurePolicy\\10":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v16, v8, 0x3

    and-int/lit8 v16, v16, 0x70

    .line 201
    nop

    .local v16, "$changed\\11":I
    const/16 v22, 0x0

    .line 202
    .local v22, "$i$f$Layout\\11\\201":I
    move-object/from16 v23, v1

    .end local v1    # "verticalAlignment\\10":Landroidx/compose/ui/Alignment$Vertical;
    .local v23, "verticalAlignment\\10":Landroidx/compose/ui/Alignment$Vertical;
    const v1, -0x4ee9b9da

    move-object/from16 v25, v2

    .end local v2    # "horizontalArrangement\\10":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v25, "horizontalArrangement\\10":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    const-string v2, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v10, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 203
    const/4 v1, 0x0

    invoke-static {v10, v1}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v27

    .line 204
    .local v27, "compositeKeyHash\\11":I
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v1

    .line 205
    .local v1, "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v10, v0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 207
    .local v3, "materialized\\11":Landroidx/compose/ui/Modifier;
    sget-object v28, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v28 .. v28}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v28

    move-object/from16 v29, v0

    .end local v0    # "modifier\\10":Landroidx/compose/ui/Modifier;
    .local v29, "modifier\\10":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v0, v16, 0x6

    and-int/lit16 v0, v0, 0x380

    move/from16 v30, v0

    const/4 v0, 0x6

    or-int/lit8 v30, v30, 0x6

    .line 206
    nop

    .local v30, "$changed\\12":I
    move-object/from16 v31, v28

    .local v31, "factory\\12":Lkotlin/jvm/functions/Function0;
    const/16 v28, 0x0

    .line 208
    .local v28, "$i$f$ReusableComposeNode\\12\\206":I
    move/from16 v32, v0

    const v0, -0x2942ffcf

    const-string v5, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v10, v0, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 209
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_10

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 210
    :cond_10
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 211
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 212
    move-object/from16 v0, v31

    .end local v31    # "factory\\12":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\12":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_b

    .line 214
    .end local v0    # "factory\\12":Lkotlin/jvm/functions/Function0;
    .restart local v31    # "factory\\12":Lkotlin/jvm/functions/Function0;
    :cond_11
    move-object/from16 v0, v31

    .end local v31    # "factory\\12":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\12":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 216
    :goto_b
    move-object/from16 v31, v0

    .end local v0    # "factory\\12":Lkotlin/jvm/functions/Function0;
    .restart local v31    # "factory\\12":Lkotlin/jvm/functions/Function0;
    invoke-static {v10}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v0

    .local v0, "$this$Layout_u24lambda_u240\\13":Landroidx/compose/runtime/Composer;
    const/16 v34, 0x0

    .line 217
    .local v34, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\13\\216\\11":I
    sget-object v35, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v36, v6

    .end local v6    # "$composer":Landroidx/compose/runtime/Composer;
    .local v36, "$composer":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v35 .. v35}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v0, v15, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 218
    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v0, v1, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 220
    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    .local v6, "block\\14":Lkotlin/jvm/functions/Function2;
    const/16 v35, 0x0

    .line 221
    .local v35, "$i$f$set-impl\\14\\220":I
    move-object/from16 v37, v0

    .local v37, "$this$set_impl_u24lambda_u240\\14":Landroidx/compose/runtime/Composer;
    const/16 v38, 0x0

    .line 222
    .local v38, "$i$a$-with-Updater$set$1\\15\\221\\14":I
    invoke-interface/range {v37 .. v37}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v39

    if-nez v39, :cond_13

    move-object/from16 v39, v1

    .end local v1    # "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    .local v39, "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v37 .. v37}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_c

    :cond_12
    move-object/from16 v7, v37

    goto :goto_d

    .end local v39    # "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v1    # "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_13
    move-object/from16 v39, v1

    .line 223
    .end local v1    # "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v39    # "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_c
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v7, v37

    .end local v37    # "$this$set_impl_u24lambda_u240\\14":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240\\14":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 224
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, v6}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 226
    :goto_d
    nop

    .line 221
    .end local v7    # "$this$set_impl_u24lambda_u240\\14":Landroidx/compose/runtime/Composer;
    .end local v38    # "$i$a$-with-Updater$set$1\\15\\221\\14":I
    nop

    .line 226
    nop

    .line 227
    .end local v6    # "block\\14":Lkotlin/jvm/functions/Function2;
    .end local v35    # "$i$f$set-impl\\14\\220":I
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v0, v3, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 228
    nop

    .line 216
    .end local v0    # "$this$Layout_u24lambda_u240\\13":Landroidx/compose/runtime/Composer;
    .end local v34    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\13\\216\\11":I
    nop

    .line 229
    shr-int/lit8 v0, v30, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\16":I
    move-object v1, v10

    .local v1, "$composer\\16":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 230
    .local v6, "$i$a$-Layout-RowKt$Row$1\\16\\229\\10":I
    const v7, -0x184f2606

    move/from16 v34, v0

    .end local v0    # "$changed\\16":I
    .local v34, "$changed\\16":I
    const-string v0, "C101@5126L9:Row.kt#2w3rfo"

    invoke-static {v1, v7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v7, v8, 0x6

    and-int/lit8 v7, v7, 0x70

    or-int/lit8 v7, v7, 0x6

    .local v7, "$changed\\17":I
    check-cast v0, Landroidx/compose/foundation/layout/RowScope;

    .local v0, "$this$AccountTab_u24lambda_u2410\\17":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v44, v1

    .local v44, "$composer\\17":Landroidx/compose/runtime/Composer;
    const/16 v35, 0x0

    .line 88
    .local v35, "$i$a$-Row-TabBarKt$AccountTab$2\\17\\230\\0":I
    move-object/from16 v37, v0

    .end local v0    # "$this$AccountTab_u24lambda_u2410\\17":Landroidx/compose/foundation/layout/RowScope;
    .local v37, "$this$AccountTab_u24lambda_u2410\\17":Landroidx/compose/foundation/layout/RowScope;
    const v0, -0x454d8957

    move-object/from16 v38, v1

    .end local v1    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .local v38, "$composer\\16":Landroidx/compose/runtime/Composer;
    const-string v1, "C87@3173L76,88@3258L28,91@3357L10,89@3295L277,94@3581L28,95@3618L97,96@3724L28,102@3974L44,97@3761L484:TabBar.kt#f7o7xb"

    move-object/from16 v65, v3

    move-object/from16 v3, v44

    .end local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .local v3, "$composer\\17":Landroidx/compose/runtime/Composer;
    .local v65, "materialized\\11":Landroidx/compose/ui/Modifier;
    invoke-static {v3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/Account;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v40

    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/Account;->getAvatarColor-0d7_KjU()J

    move-result-wide v41

    const/16 v45, 0x180

    const/16 v46, 0x0

    const/16 v43, 0x18

    .end local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    invoke-static/range {v40 .. v46}, Lcom/dpan/kickmultiviewer/ui/components/CommonKt;->BadgeAvatar-3IgeMak(Ljava/lang/String;JILandroidx/compose/runtime/Composer;II)V

    .line 89
    .end local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0x8

    .local v1, "$this$dp\\18":I
    const/16 v18, 0x0

    .line 231
    .local v18, "$i$f$getDp\\18\\89":I
    move/from16 v66, v6

    .end local v6    # "$i$a$-Layout-RowKt$Row$1\\16\\229\\10":I
    .local v66, "$i$a$-Layout-RowKt$Row$1\\16\\229\\10":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 89
    .end local v1    # "$this$dp\\18":I
    .end local v18    # "$i$f$getDp\\18\\89":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    move/from16 v1, v32

    invoke-static {v0, v3, v1}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 91
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/Account;->getName()Ljava/lang/String;

    move-result-object v40

    .line 92
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v3, v1}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getTitleSmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v67

    sget-object v0, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    if-eqz p1, :cond_14

    invoke-virtual {v0}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v0

    goto :goto_e

    :cond_14
    invoke-virtual {v0}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getMedium()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v0

    :goto_e
    move-object/from16 v72, v0

    const v97, 0xfffffb

    const/16 v98, 0x0

    const-wide/16 v68, 0x0

    const-wide/16 v70, 0x0

    const/16 v73, 0x0

    const/16 v74, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const-wide/16 v77, 0x0

    const/16 v79, 0x0

    const/16 v80, 0x0

    const/16 v81, 0x0

    const-wide/16 v82, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    const/16 v86, 0x0

    const/16 v87, 0x0

    const/16 v88, 0x0

    const-wide/16 v89, 0x0

    const/16 v91, 0x0

    const/16 v92, 0x0

    const/16 v93, 0x0

    const/16 v94, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    invoke-static/range {v67 .. v98}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v60

    .line 93
    if-eqz p1, :cond_15

    const v0, -0x4c8ebdaa

    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "92@3496L11"

    invoke-static {v3, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v3, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnBackground-0d7_KjU()J

    move-result-wide v0

    goto :goto_f

    :cond_15
    const v0, -0x4c8eb82d

    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "92@3540L11"

    invoke-static {v3, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v3, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    :goto_f
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-wide/from16 v42, v0

    .line 91
    nop

    .line 93
    nop

    .line 92
    nop

    .line 90
    const/16 v41, 0x0

    const-wide/16 v44, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const-wide/16 v49, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const-wide/16 v53, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const v64, 0xfffa

    move-object/from16 v61, v3

    .end local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .local v61, "$composer\\17":Landroidx/compose/runtime/Composer;
    invoke-static/range {v40 .. v64}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 95
    .end local v61    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x6

    .local v1, "$this$dp\\19":I
    const/4 v6, 0x0

    .line 232
    .local v6, "$i$f$getDp\\19\\95":I
    move/from16 v18, v6

    .end local v6    # "$i$f$getDp\\19\\95":I
    .local v18, "$i$f$getDp\\19\\95":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 95
    .end local v1    # "$this$dp\\19":I
    .end local v18    # "$i$f$getDp\\19\\95":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v0, v3, v1}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 96
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/Account;->getOnline()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getKickGreen()J

    move-result-wide v0

    goto :goto_10

    :cond_16
    const-wide v0, 0xff555e74L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    :goto_10
    move-wide/from16 v41, v0

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x6

    .local v1, "$this$dp\\20":I
    const/4 v6, 0x0

    .line 233
    .local v6, "$i$f$getDp\\20\\96":I
    move-object/from16 v44, v3

    .end local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 96
    .end local v1    # "$this$dp\\20":I
    .end local v6    # "$i$f$getDp\\20\\96":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v40

    move-object/from16 v3, v44

    .end local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    const/16 v44, 0x6

    const/16 v45, 0x0

    move-object/from16 v43, v3

    .end local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .local v43, "$composer\\17":Landroidx/compose/runtime/Composer;
    invoke-static/range {v40 .. v45}, Lcom/dpan/kickmultiviewer/ui/components/CommonKt;->LiveDot-iJQMabo(Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    .line 97
    .end local v43    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x6

    .local v1, "$this$dp\\21":I
    const/4 v6, 0x0

    .line 234
    .local v6, "$i$f$getDp\\21\\97":I
    move/from16 v18, v6

    .end local v6    # "$i$f$getDp\\21\\97":I
    .local v18, "$i$f$getDp\\21\\97":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 97
    .end local v1    # "$this$dp\\21":I
    .end local v18    # "$i$f$getDp\\21\\97":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v0, v3, v1}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 99
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    .line 100
    const/16 v1, 0x12

    .local v1, "$this$dp\\22":I
    const/4 v6, 0x0

    .line 235
    .local v6, "$i$f$getDp\\22\\100":I
    move/from16 v18, v6

    .end local v6    # "$i$f$getDp\\22\\100":I
    .local v18, "$i$f$getDp\\22\\100":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 100
    .end local v1    # "$this$dp\\22":I
    .end local v18    # "$i$f$getDp\\22\\100":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 101
    const/4 v1, 0x6

    .local v1, "$this$dp\\23":I
    const/4 v6, 0x0

    .line 236
    .local v6, "$i$f$getDp\\23\\101":I
    move/from16 v18, v6

    .end local v6    # "$i$f$getDp\\23\\101":I
    .local v18, "$i$f$getDp\\23\\101":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 101
    .end local v1    # "$this$dp\\23":I
    .end local v18    # "$i$f$getDp\\23\\101":I
    invoke-static {v1}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v0, v1}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v40

    .line 102
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v41

    const/16 v47, 0xe

    const/16 v48, 0x0

    const v43, 0x3d75c28f    # 0.06f

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    invoke-static/range {v41 .. v48}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v41

    const/16 v44, 0x2

    const/16 v45, 0x0

    const/16 v43, 0x0

    invoke-static/range {v40 .. v45}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 103
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v1

    const v6, -0x4c8e834a

    invoke-static {v3, v6, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit16 v6, v9, 0x1c00

    const/16 v12, 0x800

    if-ne v6, v12, :cond_17

    const/16 v17, 0x1

    goto :goto_11

    :cond_17
    const/16 v17, 0x0

    .local v17, "invalid\\24":Z
    :goto_11
    move-object v6, v3

    .local v6, "$this$cache\\24":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 237
    .local v12, "$i$f$cache\\24\\103":I
    move-object/from16 v44, v3

    .end local v3    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .restart local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    .local v3, "it\\24":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 238
    .local v18, "$i$a$-let-ComposerKt$cache$1\\25\\237\\24":I
    if-nez v17, :cond_19

    sget-object v40, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 p4, v7

    .end local v7    # "$changed\\17":I
    .local p4, "$changed\\17":I
    invoke-virtual/range {v40 .. v40}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v3, v7, :cond_18

    goto :goto_12

    .line 242
    :cond_18
    move-object/from16 v40, v3

    goto :goto_13

    .line 238
    .end local p4    # "$changed\\17":I
    .restart local v7    # "$changed\\17":I
    :cond_19
    move/from16 p4, v7

    .line 239
    .end local v7    # "$changed\\17":I
    .restart local p4    # "$changed\\17":I
    :goto_12
    const/4 v7, 0x0

    .line 103
    .local v7, "$i$a$-cache-TabBarKt$AccountTab$2$1\\26\\239\\17":I
    move-object/from16 v40, v3

    .end local v3    # "it\\24":Ljava/lang/Object;
    .local v40, "it\\24":Ljava/lang/Object;
    new-instance v3, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$AccountTab$2$1$1;

    move/from16 v41, v7

    const/4 v7, 0x0

    .end local v7    # "$i$a$-cache-TabBarKt$AccountTab$2$1\\26\\239\\17":I
    .local v41, "$i$a$-cache-TabBarKt$AccountTab$2$1\\26\\239\\17":I
    invoke-direct {v3, v4, v7}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$AccountTab$2$1$1;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    .line 239
    .end local v41    # "$i$a$-cache-TabBarKt$AccountTab$2$1\\26\\239\\17":I
    nop

    .line 240
    .local v3, "value\\25":Ljava/lang/Object;
    invoke-interface {v6, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 241
    nop

    .line 238
    .end local v3    # "value\\25":Ljava/lang/Object;
    :goto_13
    nop

    .line 237
    .end local v18    # "$i$a$-let-ComposerKt$cache$1\\25\\237\\24":I
    .end local v40    # "it\\24":Ljava/lang/Object;
    nop

    .line 103
    .end local v6    # "$this$cache\\24":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\24\\103":I
    .end local v17    # "invalid\\24":Z
    check-cast v3, Lkotlin/jvm/functions/Function2;

    invoke-static/range {v44 .. v44}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v0, v1, v3}, Landroidx/compose/ui/input/pointer/SuspendingPointerInputFilterKt;->pointerInput(Landroidx/compose/ui/Modifier;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 104
    sget-object v1, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/Alignment$Companion;->getCenter()Landroidx/compose/ui/Alignment;

    move-result-object v1

    .line 98
    nop

    .local v0, "modifier\\27":Landroidx/compose/ui/Modifier;
    move-object/from16 v3, v44

    .local v3, "$composer\\27":Landroidx/compose/runtime/Composer;
    const/16 v6, 0x30

    .local v1, "contentAlignment\\27":Landroidx/compose/ui/Alignment;
    .local v6, "$changed\\27":I
    const/4 v7, 0x0

    .line 243
    .local v7, "$i$f$Box\\27\\98":I
    const v12, 0x2bb5b5d7

    const-string v4, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo"

    invoke-static {v3, v12, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 244
    const/4 v4, 0x0

    .line 247
    .local v4, "propagateMinConstraints\\27":Z
    invoke-static {v1, v4}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v12

    .local v12, "measurePolicy\\27":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v17, v6, 0x3

    and-int/lit8 v17, v17, 0x70

    .line 248
    nop

    .local v17, "$changed\\28":I
    const/16 v18, 0x0

    .line 249
    .local v18, "$i$f$Layout\\28\\248":I
    move-object/from16 v24, v1

    const v1, -0x4ee9b9da

    .end local v1    # "contentAlignment\\27":Landroidx/compose/ui/Alignment;
    .local v24, "contentAlignment\\27":Landroidx/compose/ui/Alignment;
    invoke-static {v3, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 250
    const/4 v1, 0x0

    invoke-static {v3, v1}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v1

    .line 251
    .local v1, "compositeKeyHash\\28":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v2

    .line 252
    .local v2, "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v19, v1

    .end local v1    # "compositeKeyHash\\28":I
    .local v19, "compositeKeyHash\\28":I
    invoke-static {v3, v0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 254
    .local v1, "materialized\\28":Landroidx/compose/ui/Modifier;
    sget-object v26, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v26 .. v26}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v26

    move-object/from16 v40, v0

    .end local v0    # "modifier\\27":Landroidx/compose/ui/Modifier;
    .local v40, "modifier\\27":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v0, v17, 0x6

    and-int/lit16 v0, v0, 0x380

    const/16 v32, 0x6

    or-int/lit8 v0, v0, 0x6

    .line 253
    nop

    .local v0, "$changed\\29":I
    move-object/from16 v41, v26

    .local v41, "factory\\29":Lkotlin/jvm/functions/Function0;
    const/16 v26, 0x0

    .line 255
    .local v26, "$i$f$ReusableComposeNode\\29\\253":I
    move/from16 v42, v0

    const v0, -0x2942ffcf

    .end local v0    # "$changed\\29":I
    .local v42, "$changed\\29":I
    invoke-static {v3, v0, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 256
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_1a

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 257
    :cond_1a
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 258
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 259
    move-object/from16 v0, v41

    .end local v41    # "factory\\29":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\29":Lkotlin/jvm/functions/Function0;
    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_14

    .line 261
    .end local v0    # "factory\\29":Lkotlin/jvm/functions/Function0;
    .restart local v41    # "factory\\29":Lkotlin/jvm/functions/Function0;
    :cond_1b
    move-object/from16 v0, v41

    .end local v41    # "factory\\29":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\29":Lkotlin/jvm/functions/Function0;
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 263
    :goto_14
    invoke-static {v3}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .local v5, "$this$Layout_u24lambda_u240\\30":Landroidx/compose/runtime/Composer;
    const/16 v33, 0x0

    .line 264
    .local v33, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\30\\263\\28":I
    sget-object v41, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v43, v0

    .end local v0    # "factory\\29":Lkotlin/jvm/functions/Function0;
    .local v43, "factory\\29":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v41 .. v41}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v12, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 265
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v2, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 267
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .local v0, "block\\31":Lkotlin/jvm/functions/Function2;
    const/16 v41, 0x0

    .line 268
    .local v41, "$i$f$set-impl\\31\\267":I
    move-object/from16 v45, v5

    .local v45, "$this$set_impl_u24lambda_u240\\31":Landroidx/compose/runtime/Composer;
    const/16 v46, 0x0

    .line 269
    .local v46, "$i$a$-with-Updater$set$1\\32\\268\\31":I
    invoke-interface/range {v45 .. v45}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v47

    if-nez v47, :cond_1d

    move-object/from16 v47, v2

    .end local v2    # "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    .local v47, "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v45 .. v45}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v48, v3

    .end local v3    # "$composer\\27":Landroidx/compose/runtime/Composer;
    .local v48, "$composer\\27":Landroidx/compose/runtime/Composer;
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_15

    :cond_1c
    move-object/from16 v3, v45

    goto :goto_16

    .end local v47    # "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v48    # "$composer\\27":Landroidx/compose/runtime/Composer;
    .restart local v2    # "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v3    # "$composer\\27":Landroidx/compose/runtime/Composer;
    :cond_1d
    move-object/from16 v47, v2

    move-object/from16 v48, v3

    .line 270
    .end local v2    # "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v3    # "$composer\\27":Landroidx/compose/runtime/Composer;
    .restart local v47    # "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v48    # "$composer\\27":Landroidx/compose/runtime/Composer;
    :goto_15
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v45

    .end local v45    # "$this$set_impl_u24lambda_u240\\31":Landroidx/compose/runtime/Composer;
    .local v3, "$this$set_impl_u24lambda_u240\\31":Landroidx/compose/runtime/Composer;
    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 271
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 273
    :goto_16
    nop

    .line 268
    .end local v3    # "$this$set_impl_u24lambda_u240\\31":Landroidx/compose/runtime/Composer;
    .end local v46    # "$i$a$-with-Updater$set$1\\32\\268\\31":I
    nop

    .line 273
    nop

    .line 274
    .end local v0    # "block\\31":Lkotlin/jvm/functions/Function2;
    .end local v41    # "$i$f$set-impl\\31\\267":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v1, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 275
    nop

    .line 263
    .end local v5    # "$this$Layout_u24lambda_u240\\30":Landroidx/compose/runtime/Composer;
    .end local v33    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\30\\263\\28":I
    nop

    .line 276
    shr-int/lit8 v0, v42, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\33":I
    move-object/from16 v2, v48

    .local v2, "$composer\\33":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 277
    .local v3, "$i$a$-Layout-BoxKt$Box$1\\33\\276\\27":I
    const v5, -0x7ff519f7    # -1.000876E-39f

    move/from16 v33, v0

    .end local v0    # "$changed\\33":I
    .local v33, "$changed\\33":I
    const-string v0, "C73@3429L9:Box.kt#2w3rfo"

    invoke-static {v2, v5, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    shr-int/lit8 v5, v6, 0x6

    and-int/lit8 v5, v5, 0x70

    const/16 v32, 0x6

    or-int/lit8 v5, v5, 0x6

    .local v5, "$changed\\34":I
    check-cast v0, Landroidx/compose/foundation/layout/BoxScope;

    .local v0, "$this$AccountTab_u24lambda_u2410_u24lambda_u249\\34":Landroidx/compose/foundation/layout/BoxScope;
    move-object/from16 v54, v2

    .local v54, "$composer\\34":Landroidx/compose/runtime/Composer;
    const/16 v32, 0x0

    .line 106
    .local v32, "$i$a$-Box-TabBarKt$AccountTab$2$2\\34\\277\\17":I
    move-object/from16 v41, v0

    .end local v0    # "$this$AccountTab_u24lambda_u2410_u24lambda_u249\\34":Landroidx/compose/foundation/layout/BoxScope;
    .local v41, "$this$AccountTab_u24lambda_u2410_u24lambda_u249\\34":Landroidx/compose/foundation/layout/BoxScope;
    const v0, 0x6a5e0f45

    move-object/from16 v45, v1

    .end local v1    # "materialized\\28":Landroidx/compose/ui/Modifier;
    .local v45, "materialized\\28":Landroidx/compose/ui/Modifier;
    const-string v1, "C105@4173L11,105@4093L142:TabBar.kt#f7o7xb"

    move-object/from16 v46, v2

    .end local v54    # "$composer\\34":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\34":Landroidx/compose/runtime/Composer;
    .local v46, "$composer\\33":Landroidx/compose/runtime/Composer;
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/material/icons/Icons$Filled;->INSTANCE:Landroidx/compose/material/icons/Icons$Filled;

    invoke-static {v0}, Landroidx/compose/material/icons/filled/CloseKt;->getClose(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v49

    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v0, v2, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v52

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0xc

    .local v1, "$this$dp\\35":I
    const/16 v50, 0x0

    .line 278
    .local v50, "$i$f$getDp\\35\\106":I
    nop

    .end local v2    # "$composer\\34":Landroidx/compose/runtime/Composer;
    .restart local v54    # "$composer\\34":Landroidx/compose/runtime/Composer;
    int-to-float v2, v1

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 106
    .end local v1    # "$this$dp\\35":I
    .end local v50    # "$i$f$getDp\\35\\106":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v51

    const/16 v55, 0x1b0

    const/16 v56, 0x0

    const-string v50, "Tutup tab"

    invoke-static/range {v49 .. v56}, Landroidx/compose/material3/IconKt;->Icon-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    invoke-static/range {v54 .. v54}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 107
    nop

    .line 277
    .end local v5    # "$changed\\34":I
    .end local v32    # "$i$a$-Box-TabBarKt$AccountTab$2$2\\34\\277\\17":I
    .end local v41    # "$this$AccountTab_u24lambda_u2410_u24lambda_u249\\34":Landroidx/compose/foundation/layout/BoxScope;
    .end local v54    # "$composer\\34":Landroidx/compose/runtime/Composer;
    invoke-static/range {v46 .. v46}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 276
    .end local v3    # "$i$a$-Layout-BoxKt$Box$1\\33\\276\\27":I
    .end local v33    # "$changed\\33":I
    .end local v46    # "$composer\\33":Landroidx/compose/runtime/Composer;
    nop

    .line 279
    invoke-interface/range {v48 .. v48}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 255
    invoke-static/range {v48 .. v48}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 280
    nop

    .line 249
    .end local v26    # "$i$f$ReusableComposeNode\\29\\253":I
    .end local v42    # "$changed\\29":I
    .end local v43    # "factory\\29":Lkotlin/jvm/functions/Function0;
    invoke-static/range {v48 .. v48}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 281
    nop

    .line 243
    .end local v17    # "$changed\\28":I
    .end local v18    # "$i$f$Layout\\28\\248":I
    .end local v19    # "compositeKeyHash\\28":I
    .end local v45    # "materialized\\28":Landroidx/compose/ui/Modifier;
    .end local v47    # "localMap\\28":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v48 .. v48}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 282
    nop

    .line 88
    .end local v4    # "propagateMinConstraints\\27":Z
    .end local v6    # "$changed\\27":I
    .end local v7    # "$i$f$Box\\27\\98":I
    .end local v12    # "measurePolicy\\27":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v24    # "contentAlignment\\27":Landroidx/compose/ui/Alignment;
    .end local v40    # "modifier\\27":Landroidx/compose/ui/Modifier;
    .end local v48    # "$composer\\27":Landroidx/compose/runtime/Composer;
    invoke-static/range {v44 .. v44}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 108
    nop

    .line 230
    .end local v35    # "$i$a$-Row-TabBarKt$AccountTab$2\\17\\230\\0":I
    .end local v37    # "$this$AccountTab_u24lambda_u2410\\17":Landroidx/compose/foundation/layout/RowScope;
    .end local v44    # "$composer\\17":Landroidx/compose/runtime/Composer;
    .end local p4    # "$changed\\17":I
    invoke-static/range {v38 .. v38}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 229
    .end local v34    # "$changed\\16":I
    .end local v38    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .end local v66    # "$i$a$-Layout-RowKt$Row$1\\16\\229\\10":I
    nop

    .line 283
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 208
    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 284
    nop

    .line 202
    .end local v28    # "$i$f$ReusableComposeNode\\12\\206":I
    .end local v30    # "$changed\\12":I
    .end local v31    # "factory\\12":Lkotlin/jvm/functions/Function0;
    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 285
    nop

    .line 195
    .end local v16    # "$changed\\11":I
    .end local v22    # "$i$f$Layout\\11\\201":I
    .end local v27    # "compositeKeyHash\\11":I
    .end local v39    # "localMap\\11":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v65    # "materialized\\11":Landroidx/compose/ui/Modifier;
    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 286
    nop

    .end local v8    # "$changed\\10":I
    .end local v10    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .end local v11    # "$i$f$Row\\10\\78":I
    .end local v15    # "measurePolicy\\10":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v23    # "verticalAlignment\\10":Landroidx/compose/ui/Alignment$Vertical;
    .end local v25    # "horizontalArrangement\\10":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v29    # "modifier\\10":Landroidx/compose/ui/Modifier;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 109
    .end local v13    # "bg":J
    .end local v20    # "border":J
    :cond_1e
    :goto_17
    invoke-interface/range {v36 .. v36}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v6

    if-eqz v6, :cond_1f

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda1;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda1;-><init>(Lcom/dpan/kickmultiviewer/data/Account;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;I)V

    invoke-interface {v6, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_1f
    return-void
.end method

.method static final AccountTab$lambda$11(Lcom/dpan/kickmultiviewer/data/Account;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 7

    or-int/lit8 v0, p4, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v6

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    invoke-static/range {v1 .. v6}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;->AccountTab(Lcom/dpan/kickmultiviewer/data/Account;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final AddTabButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
    .locals 54
    .param p0, "onAdd"    # Lkotlin/jvm/functions/Function0;
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)V"
        }
    .end annotation

    .line 112
    move-object/from16 v0, p0

    move/from16 v1, p2

    const v2, 0x79929491

    move-object/from16 v3, p1

    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v3

    .end local p1    # "$composer":Landroidx/compose/runtime/Composer;
    .local v3, "$composer":Landroidx/compose/runtime/Composer;
    const-string v4, "C(AddTabButton)118@4583L42,112@4317L717:TabBar.kt#f7o7xb"

    invoke-static {v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v4, p2

    .local v4, "$dirty":I
    and-int/lit8 v5, v1, 0x6

    const/4 v6, 0x4

    const/4 v7, 0x2

    if-nez v5, :cond_1

    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    or-int/2addr v4, v5

    :cond_1
    and-int/lit8 v5, v4, 0x3

    if-ne v5, v7, :cond_3

    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 111
    :cond_2
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v20, v3

    move/from16 v25, v4

    goto/16 :goto_8

    .line 112
    :cond_3
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, -0x1

    const-string v8, "com.dpan.kickmultiviewer.ui.components.AddTabButton (TabBar.kt:111)"

    invoke-static {v2, v4, v5, v8}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 114
    :cond_4
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    .line 115
    const/16 v5, 0x28

    .local v5, "$this$dp\\1":I
    const/4 v8, 0x0

    .line 287
    .local v8, "$i$f$getDp\\1\\115":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 115
    .end local v5    # "$this$dp\\1":I
    .end local v8    # "$i$f$getDp\\1\\115":I
    invoke-static {v2, v5}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 116
    const/16 v5, 0xc

    .local v5, "$this$dp\\2":I
    const/4 v8, 0x0

    .line 288
    .local v8, "$i$f$getDp\\2\\116":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 116
    .end local v5    # "$this$dp\\2":I
    .end local v8    # "$i$f$getDp\\2\\116":I
    invoke-static {v5}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v5}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 117
    sget-object v2, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v9

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU$default(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 118
    const/4 v5, 0x1

    .local v5, "$this$dp\\3":I
    const/4 v8, 0x0

    .line 289
    .local v8, "$i$f$getDp\\3\\118":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 118
    .end local v5    # "$this$dp\\3":I
    .end local v8    # "$i$f$getDp\\3\\118":I
    sget-object v8, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v9

    const/16 v15, 0xe

    const/16 v16, 0x0

    const v11, 0x3da3d70a    # 0.08f

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v16}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v8

    const/16 v10, 0xc

    .local v10, "$this$dp\\4":I
    const/4 v11, 0x0

    .line 289
    .local v11, "$i$f$getDp\\4\\118":I
    int-to-float v12, v10

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v10

    .line 118
    .end local v10    # "$this$dp\\4":I
    .end local v11    # "$i$f$getDp\\4\\118":I
    invoke-static {v10}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v10

    check-cast v10, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v5, v8, v9, v10}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 119
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const v8, 0x5f3fdd7b

    const-string v9, "CC(remember):TabBar.kt#9igjgp"

    invoke-static {v3, v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v8, v4, 0xe

    const/4 v9, 0x0

    if-ne v8, v6, :cond_5

    const/4 v6, 0x1

    goto :goto_2

    :cond_5
    move v6, v9

    .local v6, "invalid\\5":Z
    :goto_2
    move-object v8, v3

    .local v8, "$this$cache\\5":Landroidx/compose/runtime/Composer;
    const/4 v10, 0x0

    .line 290
    .local v10, "$i$f$cache\\5\\119":I
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v11

    .local v11, "it\\5":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 291
    .local v12, "$i$a$-let-ComposerKt$cache$1\\6\\290\\5":I
    const/4 v13, 0x0

    if-nez v6, :cond_7

    sget-object v14, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v14}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v14

    if-ne v11, v14, :cond_6

    goto :goto_3

    .line 295
    :cond_6
    move-object v15, v11

    goto :goto_4

    .line 292
    :cond_7
    :goto_3
    const/4 v14, 0x0

    .line 119
    .local v14, "$i$a$-cache-TabBarKt$AddTabButton$1\\7\\292\\0":I
    new-instance v15, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$AddTabButton$1$1;

    invoke-direct {v15, v0, v13}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$AddTabButton$1$1;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast v15, Lkotlin/jvm/functions/Function2;

    .line 292
    .end local v14    # "$i$a$-cache-TabBarKt$AddTabButton$1\\7\\292\\0":I
    nop

    .line 293
    .local v15, "value\\6":Ljava/lang/Object;
    invoke-interface {v8, v15}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 294
    nop

    .line 291
    .end local v15    # "value\\6":Ljava/lang/Object;
    :goto_4
    nop

    .line 290
    .end local v11    # "it\\5":Ljava/lang/Object;
    .end local v12    # "$i$a$-let-ComposerKt$cache$1\\6\\290\\5":I
    nop

    .line 119
    .end local v6    # "invalid\\5":Z
    .end local v8    # "$this$cache\\5":Landroidx/compose/runtime/Composer;
    .end local v10    # "$i$f$cache\\5\\119":I
    check-cast v15, Lkotlin/jvm/functions/Function2;

    invoke-static {v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v2, v5, v15}, Landroidx/compose/ui/input/pointer/SuspendingPointerInputFilterKt;->pointerInput(Landroidx/compose/ui/Modifier;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 120
    const/16 v5, 0xc

    .local v5, "$this$dp\\8":I
    const/4 v6, 0x0

    .line 296
    .local v6, "$i$f$getDp\\8\\120":I
    int-to-float v8, v5

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 120
    .end local v5    # "$this$dp\\8":I
    .end local v6    # "$i$f$getDp\\8\\120":I
    const/4 v6, 0x0

    invoke-static {v2, v5, v6, v7, v13}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 121
    sget-object v5, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v5

    .line 113
    nop

    .local v2, "modifier\\9":Landroidx/compose/ui/Modifier;
    .local v5, "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    const/16 v6, 0x180

    .local v6, "$changed\\9":I
    move-object v7, v3

    .local v7, "$composer\\9":Landroidx/compose/runtime/Composer;
    const/4 v8, 0x0

    .line 297
    .local v8, "$i$f$Row\\9\\113":I
    const v10, 0x2952b718

    const-string v11, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo"

    invoke-static {v7, v10, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 298
    sget-object v10, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v10}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v10

    .line 302
    .local v10, "horizontalArrangement\\9":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v11, v6, 0x3

    and-int/lit8 v11, v11, 0xe

    shr-int/lit8 v12, v6, 0x3

    and-int/lit8 v12, v12, 0x70

    or-int/2addr v11, v12

    invoke-static {v10, v5, v7, v11}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v11

    .local v11, "measurePolicy\\9":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v12, v6, 0x3

    and-int/lit8 v12, v12, 0x70

    .line 303
    nop

    .local v12, "$changed\\10":I
    const/4 v13, 0x0

    .line 304
    .local v13, "$i$f$Layout\\10\\303":I
    const v14, -0x4ee9b9da

    const-string v15, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v7, v14, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 305
    invoke-static {v7, v9}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v9

    .line 306
    .local v9, "compositeKeyHash\\10":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v14

    .line 307
    .local v14, "localMap\\10":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v7, v2}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    .line 309
    .local v15, "materialized\\10":Landroidx/compose/ui/Modifier;
    sget-object v16, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v16

    move-object/from16 p1, v2

    .end local v2    # "modifier\\9":Landroidx/compose/ui/Modifier;
    .local p1, "modifier\\9":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v2, v12, 0x6

    and-int/lit16 v2, v2, 0x380

    move/from16 v17, v2

    const/4 v2, 0x6

    or-int/lit8 v17, v17, 0x6

    .line 308
    move-object/from16 v18, v16

    .local v17, "$changed\\11":I
    .local v18, "factory\\11":Lkotlin/jvm/functions/Function0;
    const/16 v16, 0x0

    .line 310
    .local v16, "$i$f$ReusableComposeNode\\11\\308":I
    move/from16 v19, v2

    const v2, -0x2942ffcf

    move-object/from16 v20, v3

    .end local v3    # "$composer":Landroidx/compose/runtime/Composer;
    .local v20, "$composer":Landroidx/compose/runtime/Composer;
    const-string v3, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v7, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 311
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 312
    :cond_8
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 313
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 314
    move-object/from16 v2, v18

    .end local v18    # "factory\\11":Lkotlin/jvm/functions/Function0;
    .local v2, "factory\\11":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7, v2}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_5

    .line 316
    .end local v2    # "factory\\11":Lkotlin/jvm/functions/Function0;
    .restart local v18    # "factory\\11":Lkotlin/jvm/functions/Function0;
    :cond_9
    move-object/from16 v2, v18

    .end local v18    # "factory\\11":Lkotlin/jvm/functions/Function0;
    .restart local v2    # "factory\\11":Lkotlin/jvm/functions/Function0;
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 318
    :goto_5
    invoke-static {v7}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v3

    .local v3, "$this$Layout_u24lambda_u240\\12":Landroidx/compose/runtime/Composer;
    const/16 v18, 0x0

    .line 319
    .local v18, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\12\\318\\10":I
    sget-object v21, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v22, v2

    .end local v2    # "factory\\11":Lkotlin/jvm/functions/Function0;
    .local v22, "factory\\11":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v21 .. v21}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v3, v11, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 320
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v3, v14, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 322
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    .local v2, "block\\13":Lkotlin/jvm/functions/Function2;
    const/16 v21, 0x0

    .line 323
    .local v21, "$i$f$set-impl\\13\\322":I
    move-object/from16 v23, v3

    .local v23, "$this$set_impl_u24lambda_u240\\13":Landroidx/compose/runtime/Composer;
    const/16 v24, 0x0

    .line 324
    .local v24, "$i$a$-with-Updater$set$1\\14\\323\\13":I
    invoke-interface/range {v23 .. v23}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v25

    if-nez v25, :cond_b

    move/from16 v25, v4

    .end local v4    # "$dirty":I
    .local v25, "$dirty":I
    invoke-interface/range {v23 .. v23}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v26, v5

    .end local v5    # "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    .local v26, "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_6

    :cond_a
    move-object/from16 v5, v23

    goto :goto_7

    .end local v25    # "$dirty":I
    .end local v26    # "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    .restart local v4    # "$dirty":I
    .restart local v5    # "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    :cond_b
    move/from16 v25, v4

    move-object/from16 v26, v5

    .line 325
    .end local v4    # "$dirty":I
    .end local v5    # "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    .restart local v25    # "$dirty":I
    .restart local v26    # "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    :goto_6
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v5, v23

    .end local v23    # "$this$set_impl_u24lambda_u240\\13":Landroidx/compose/runtime/Composer;
    .local v5, "$this$set_impl_u24lambda_u240\\13":Landroidx/compose/runtime/Composer;
    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 326
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 328
    :goto_7
    nop

    .line 323
    .end local v5    # "$this$set_impl_u24lambda_u240\\13":Landroidx/compose/runtime/Composer;
    .end local v24    # "$i$a$-with-Updater$set$1\\14\\323\\13":I
    nop

    .line 328
    nop

    .line 329
    .end local v2    # "block\\13":Lkotlin/jvm/functions/Function2;
    .end local v21    # "$i$f$set-impl\\13\\322":I
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v3, v15, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 330
    nop

    .line 318
    .end local v3    # "$this$Layout_u24lambda_u240\\12":Landroidx/compose/runtime/Composer;
    .end local v18    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\12\\318\\10":I
    nop

    .line 331
    shr-int/lit8 v2, v17, 0x6

    and-int/lit8 v2, v2, 0xe

    .local v2, "$changed\\15":I
    move-object v3, v7

    .local v3, "$composer\\15":Landroidx/compose/runtime/Composer;
    const/4 v4, 0x0

    .line 332
    .local v4, "$i$a$-Layout-RowKt$Row$1\\15\\331\\9":I
    const v5, -0x184f2606

    move/from16 v18, v2

    .end local v2    # "$changed\\15":I
    .local v18, "$changed\\15":I
    const-string v2, "C101@5126L9:Row.kt#2w3rfo"

    invoke-static {v3, v5, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v5, v6, 0x6

    and-int/lit8 v5, v5, 0x70

    or-int/lit8 v5, v5, 0x6

    .local v5, "$changed\\16":I
    check-cast v2, Landroidx/compose/foundation/layout/RowScope;

    .local v2, "$this$AddTabButton_u24lambda_u2413\\16":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v32, v3

    .local v32, "$composer\\16":Landroidx/compose/runtime/Composer;
    const/16 v21, 0x0

    .line 123
    .local v21, "$i$a$-Row-TabBarKt$AddTabButton$2\\16\\332\\0":I
    move-object/from16 v23, v2

    .end local v2    # "$this$AddTabButton_u24lambda_u2413\\16":Landroidx/compose/foundation/layout/RowScope;
    .local v23, "$this$AddTabButton_u24lambda_u2413\\16":Landroidx/compose/foundation/layout/RowScope;
    const v2, -0x69127372

    move-object/from16 v24, v3

    .end local v3    # "$composer\\15":Landroidx/compose/runtime/Composer;
    .local v24, "$composer\\15":Landroidx/compose/runtime/Composer;
    const-string v3, "C122@4820L11,122@4740L135,123@4884L28,124@4960L10,124@5006L11,124@4921L107:TabBar.kt#f7o7xb"

    move/from16 v52, v4

    move-object/from16 v4, v32

    .end local v32    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .local v4, "$composer\\16":Landroidx/compose/runtime/Composer;
    .local v52, "$i$a$-Layout-RowKt$Row$1\\15\\331\\9":I
    invoke-static {v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v2, Landroidx/compose/material/icons/Icons$Filled;->INSTANCE:Landroidx/compose/material/icons/Icons$Filled;

    invoke-static {v2}, Landroidx/compose/material/icons/filled/AddKt;->getAdd(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v27

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v30

    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/16 v3, 0x10

    .local v3, "$this$dp\\17":I
    const/16 v28, 0x0

    .line 333
    .local v28, "$i$f$getDp\\17\\123":I
    nop

    .end local v4    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .restart local v32    # "$composer\\16":Landroidx/compose/runtime/Composer;
    int-to-float v4, v3

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 123
    .end local v3    # "$this$dp\\17":I
    .end local v28    # "$i$f$getDp\\17\\123":I
    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v29

    const/16 v33, 0x1b0

    const/16 v34, 0x0

    const-string v28, "Tambah akun"

    invoke-static/range {v27 .. v34}, Landroidx/compose/material3/IconKt;->Icon-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    .line 124
    move-object/from16 v4, v32

    .end local v32    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .restart local v4    # "$composer\\16":Landroidx/compose/runtime/Composer;
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v3, 0x4

    .local v3, "$this$dp\\18":I
    const/16 v27, 0x0

    .line 334
    .local v27, "$i$f$getDp\\18\\124":I
    move/from16 v53, v5

    .end local v5    # "$changed\\16":I
    .local v53, "$changed\\16":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 124
    .end local v3    # "$this$dp\\18":I
    .end local v27    # "$i$f$getDp\\18\\124":I
    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    move/from16 v3, v19

    invoke-static {v2, v4, v3}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 125
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getLabelMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v47

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v4, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v29

    const/16 v50, 0x0

    const v51, 0xfffa

    const-string v27, "Tab baru"

    const/16 v28, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v49, 0x6

    move-object/from16 v48, v4

    .end local v4    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .local v48, "$composer\\16":Landroidx/compose/runtime/Composer;
    invoke-static/range {v27 .. v51}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 123
    move-object/from16 v32, v48

    .end local v48    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .restart local v32    # "$composer\\16":Landroidx/compose/runtime/Composer;
    invoke-static/range {v32 .. v32}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 126
    nop

    .line 332
    .end local v21    # "$i$a$-Row-TabBarKt$AddTabButton$2\\16\\332\\0":I
    .end local v23    # "$this$AddTabButton_u24lambda_u2413\\16":Landroidx/compose/foundation/layout/RowScope;
    .end local v32    # "$composer\\16":Landroidx/compose/runtime/Composer;
    .end local v53    # "$changed\\16":I
    invoke-static/range {v24 .. v24}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 331
    .end local v18    # "$changed\\15":I
    .end local v24    # "$composer\\15":Landroidx/compose/runtime/Composer;
    .end local v52    # "$i$a$-Layout-RowKt$Row$1\\15\\331\\9":I
    nop

    .line 335
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 310
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 336
    nop

    .line 304
    .end local v16    # "$i$f$ReusableComposeNode\\11\\308":I
    .end local v17    # "$changed\\11":I
    .end local v22    # "factory\\11":Lkotlin/jvm/functions/Function0;
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 337
    nop

    .line 297
    .end local v9    # "compositeKeyHash\\10":I
    .end local v12    # "$changed\\10":I
    .end local v13    # "$i$f$Layout\\10\\303":I
    .end local v14    # "localMap\\10":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v15    # "materialized\\10":Landroidx/compose/ui/Modifier;
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 338
    nop

    .end local v6    # "$changed\\9":I
    .end local v7    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .end local v8    # "$i$f$Row\\9\\113":I
    .end local v10    # "horizontalArrangement\\9":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v11    # "measurePolicy\\9":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v26    # "verticalAlignment\\9":Landroidx/compose/ui/Alignment$Vertical;
    .end local p1    # "modifier\\9":Landroidx/compose/ui/Modifier;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 127
    :cond_c
    :goto_8
    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v2

    if-eqz v2, :cond_d

    new-instance v3, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;I)V

    invoke-interface {v2, v3}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_d
    return-void
.end method

.method static final AddTabButton$lambda$14(Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 1

    or-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v0

    invoke-static {p0, p2, v0}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;->AddTabButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final TabBar(Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
    .locals 46
    .param p0, "accounts"    # Ljava/util/List;
    .param p1, "activeId"    # Ljava/lang/String;
    .param p2, "onSelect"    # Lkotlin/jvm/functions/Function1;
    .param p3, "onClose"    # Lkotlin/jvm/functions/Function1;
    .param p4, "onAdd"    # Lkotlin/jvm/functions/Function0;
    .param p5, "modifier"    # Landroidx/compose/ui/Modifier;
    .param p6, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p7, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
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

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v7, p7

    const-string v0, "accounts"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSelect"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClose"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onAdd"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    const v0, 0x7b65849b

    move-object/from16 v6, p6

    invoke-interface {v6, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v9

    .end local p6    # "$composer":Landroidx/compose/runtime/Composer;
    .local v9, "$composer":Landroidx/compose/runtime/Composer;
    const-string v6, "C(TabBar)P(!2,5,4,3)52@2060L21,48@1928L544:TabBar.kt#f7o7xb"

    invoke-static {v9, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v6, p7

    .local v6, "$dirty":I
    and-int/lit8 v8, v7, 0x6

    const/4 v10, 0x2

    if-nez v8, :cond_1

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v8, 0x4

    goto :goto_0

    :cond_0
    move v8, v10

    :goto_0
    or-int/2addr v6, v8

    :cond_1
    and-int/lit8 v8, v7, 0x30

    if-nez v8, :cond_3

    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_1

    :cond_2
    const/16 v8, 0x10

    :goto_1
    or-int/2addr v6, v8

    :cond_3
    and-int/lit16 v8, v7, 0x180

    if-nez v8, :cond_5

    invoke-interface {v9, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_2

    :cond_4
    const/16 v8, 0x80

    :goto_2
    or-int/2addr v6, v8

    :cond_5
    and-int/lit16 v8, v7, 0xc00

    if-nez v8, :cond_7

    invoke-interface {v9, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x800

    goto :goto_3

    :cond_6
    const/16 v8, 0x400

    :goto_3
    or-int/2addr v6, v8

    :cond_7
    and-int/lit16 v8, v7, 0x6000

    if-nez v8, :cond_9

    invoke-interface {v9, v5}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    const/16 v8, 0x4000

    goto :goto_4

    :cond_8
    const/16 v8, 0x2000

    :goto_4
    or-int/2addr v6, v8

    :cond_9
    and-int/lit8 v8, p8, 0x20

    const/high16 v13, 0x30000

    if-eqz v8, :cond_a

    or-int/2addr v6, v13

    move-object/from16 v13, p5

    goto :goto_6

    :cond_a
    and-int/2addr v13, v7

    if-nez v13, :cond_c

    move-object/from16 v13, p5

    invoke-interface {v9, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_b

    const/high16 v14, 0x20000

    goto :goto_5

    :cond_b
    const/high16 v14, 0x10000

    :goto_5
    or-int/2addr v6, v14

    goto :goto_6

    :cond_c
    move-object/from16 v13, p5

    :goto_6
    move v14, v6

    .end local v6    # "$dirty":I
    .local v14, "$dirty":I
    const v6, 0x12493

    and-int/2addr v6, v14

    const v15, 0x12492

    if-ne v6, v15, :cond_e

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v6

    if-nez v6, :cond_d

    goto :goto_7

    .line 40
    :cond_d
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v6, v13

    goto/16 :goto_12

    .line 48
    :cond_e
    :goto_7
    if-eqz v8, :cond_f

    .line 47
    sget-object v6, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v6, Landroidx/compose/ui/Modifier;

    move-object v13, v6

    .end local p5    # "modifier":Landroidx/compose/ui/Modifier;
    .local v13, "modifier":Landroidx/compose/ui/Modifier;
    :cond_f
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v6

    if-eqz v6, :cond_10

    const/4 v6, -0x1

    const-string v8, "com.dpan.kickmultiviewer.ui.components.TabBar (TabBar.kt:47)"

    invoke-static {v0, v14, v6, v8}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 50
    :cond_10
    nop

    .line 51
    const/4 v0, 0x0

    const/4 v6, 0x1

    const/4 v8, 0x0

    invoke-static {v13, v0, v6, v8}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    .line 52
    const/16 v12, 0xc

    .local v12, "$this$dp\\1":I
    const/16 v16, 0x0

    .line 129
    .local v16, "$i$f$getDp\\1\\52":I
    int-to-float v11, v12

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 52
    .end local v12    # "$this$dp\\1":I
    .end local v16    # "$i$f$getDp\\1\\52":I
    invoke-static {v15, v11, v0, v10, v8}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v18

    .line 53
    const/4 v0, 0x0

    invoke-static {v0, v9, v0, v6}, Landroidx/compose/foundation/ScrollKt;->rememberScrollState(ILandroidx/compose/runtime/Composer;II)Landroidx/compose/foundation/ScrollState;

    move-result-object v19

    const/16 v23, 0xe

    const/16 v24, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v18 .. v24}, Landroidx/compose/foundation/ScrollKt;->horizontalScroll$default(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollState;ZLandroidx/compose/foundation/gestures/FlingBehavior;ZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 54
    sget-object v10, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v10}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v10

    .line 49
    const/16 v11, 0x180

    .local v10, "verticalAlignment\\2":Landroidx/compose/ui/Alignment$Vertical;
    .local v11, "$changed\\2":I
    move-object v12, v9

    .local v8, "modifier\\2":Landroidx/compose/ui/Modifier;
    .local v12, "$composer\\2":Landroidx/compose/runtime/Composer;
    const/4 v15, 0x0

    .line 130
    .local v15, "$i$f$Row\\2\\49":I
    const v6, 0x2952b718

    const-string v0, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo"

    invoke-static {v12, v6, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 131
    sget-object v0, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v0}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v0

    .line 135
    .local v0, "horizontalArrangement\\2":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v6, v11, 0x3

    and-int/lit8 v6, v6, 0xe

    shr-int/lit8 v18, v11, 0x3

    and-int/lit8 v18, v18, 0x70

    or-int v6, v6, v18

    invoke-static {v0, v10, v12, v6}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v6

    .local v6, "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v18, v11, 0x3

    and-int/lit8 v18, v18, 0x70

    .line 136
    nop

    .local v18, "$changed\\3":I
    const/16 v19, 0x0

    .line 137
    .local v19, "$i$f$Layout\\3\\136":I
    move-object/from16 v20, v0

    .end local v0    # "horizontalArrangement\\2":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v20, "horizontalArrangement\\2":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    const v0, -0x4ee9b9da

    const-string v1, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh"

    invoke-static {v12, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 138
    const/4 v0, 0x0

    invoke-static {v12, v0}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v1

    .line 139
    .local v1, "compositeKeyHash\\3":I
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v0

    .line 140
    .local v0, "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v21, v1

    .end local v1    # "compositeKeyHash\\3":I
    .local v21, "compositeKeyHash\\3":I
    invoke-static {v12, v8}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 142
    .local v1, "materialized\\3":Landroidx/compose/ui/Modifier;
    sget-object v22, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v22 .. v22}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v22

    shl-int/lit8 v7, v18, 0x6

    and-int/lit16 v7, v7, 0x380

    move/from16 v23, v7

    const/4 v7, 0x6

    or-int/lit8 v23, v23, 0x6

    .line 141
    nop

    .local v23, "$changed\\4":I
    move-object/from16 v24, v22

    .local v24, "factory\\4":Lkotlin/jvm/functions/Function0;
    const/16 v22, 0x0

    .line 143
    .local v22, "$i$f$ReusableComposeNode\\4\\141":I
    move/from16 v25, v7

    const v7, -0x2942ffcf

    move-object/from16 v26, v8

    .end local v8    # "modifier\\2":Landroidx/compose/ui/Modifier;
    .local v26, "modifier\\2":Landroidx/compose/ui/Modifier;
    const-string v8, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp"

    invoke-static {v12, v7, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 144
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v7

    instance-of v7, v7, Landroidx/compose/runtime/Applier;

    if-nez v7, :cond_11

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 145
    :cond_11
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 146
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v7

    if-eqz v7, :cond_12

    .line 147
    move-object/from16 v7, v24

    .end local v24    # "factory\\4":Lkotlin/jvm/functions/Function0;
    .local v7, "factory\\4":Lkotlin/jvm/functions/Function0;
    invoke-interface {v12, v7}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_8

    .line 149
    .end local v7    # "factory\\4":Lkotlin/jvm/functions/Function0;
    .restart local v24    # "factory\\4":Lkotlin/jvm/functions/Function0;
    :cond_12
    move-object/from16 v7, v24

    .end local v24    # "factory\\4":Lkotlin/jvm/functions/Function0;
    .restart local v7    # "factory\\4":Lkotlin/jvm/functions/Function0;
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 151
    :goto_8
    invoke-static {v12}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v8

    .local v8, "$this$Layout_u24lambda_u240\\5":Landroidx/compose/runtime/Composer;
    const/16 v24, 0x0

    .line 152
    .local v24, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\5\\151\\3":I
    sget-object v27, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v28, v7

    .end local v7    # "factory\\4":Lkotlin/jvm/functions/Function0;
    .local v28, "factory\\4":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v27 .. v27}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v8, v6, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 153
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v8, v0, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 155
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    .local v7, "block\\6":Lkotlin/jvm/functions/Function2;
    const/16 v27, 0x0

    .line 156
    .local v27, "$i$f$set-impl\\6\\155":I
    move-object/from16 v29, v8

    .local v29, "$this$set_impl_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    const/16 v30, 0x0

    .line 157
    .local v30, "$i$a$-with-Updater$set$1\\7\\156\\6":I
    invoke-interface/range {v29 .. v29}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v31

    if-nez v31, :cond_14

    move-object/from16 v31, v0

    .end local v0    # "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    .local v31, "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v29 .. v29}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v32, v6

    .end local v6    # "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v32, "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_9

    :cond_13
    move-object/from16 v6, v29

    goto :goto_a

    .end local v31    # "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v32    # "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v0    # "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v6    # "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_14
    move-object/from16 v31, v0

    move-object/from16 v32, v6

    .line 158
    .end local v0    # "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v6    # "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v31    # "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v32    # "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_9
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v6, v29

    .end local v29    # "$this$set_impl_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    .local v6, "$this$set_impl_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    invoke-interface {v6, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 159
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0, v7}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 161
    :goto_a
    nop

    .line 156
    .end local v6    # "$this$set_impl_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    .end local v30    # "$i$a$-with-Updater$set$1\\7\\156\\6":I
    nop

    .line 161
    nop

    .line 162
    .end local v7    # "block\\6":Lkotlin/jvm/functions/Function2;
    .end local v27    # "$i$f$set-impl\\6\\155":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v8, v1, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 163
    nop

    .line 151
    .end local v8    # "$this$Layout_u24lambda_u240\\5":Landroidx/compose/runtime/Composer;
    .end local v24    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\5\\151\\3":I
    nop

    .line 164
    shr-int/lit8 v0, v23, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\8":I
    move-object v6, v12

    .local v6, "$composer\\8":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 165
    .local v7, "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    const v8, -0x184f2606

    move/from16 v24, v0

    .end local v0    # "$changed\\8":I
    .local v24, "$changed\\8":I
    const-string v0, "C101@5126L9:Row.kt#2w3rfo"

    invoke-static {v6, v8, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v8, v11, 0x6

    and-int/lit8 v8, v8, 0x70

    or-int/lit8 v8, v8, 0x6

    .local v8, "$changed\\9":I
    check-cast v0, Landroidx/compose/foundation/layout/RowScope;

    .local v0, "$this$TabBar_u24lambda_u245\\9":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v37, v6

    .local v37, "$composer\\9":Landroidx/compose/runtime/Composer;
    const/16 v27, 0x0

    .line 56
    .local v27, "$i$a$-Row-TabBarKt$TabBar$1\\9\\165\\0":I
    move-object/from16 v29, v0

    .end local v0    # "$this$TabBar_u24lambda_u245\\9":Landroidx/compose/foundation/layout/RowScope;
    .local v29, "$this$TabBar_u24lambda_u245\\9":Landroidx/compose/foundation/layout/RowScope;
    const v0, -0x7d48a4ca

    move-object/from16 v30, v1

    .end local v1    # "materialized\\3":Landroidx/compose/ui/Modifier;
    .local v30, "materialized\\3":Landroidx/compose/ui/Modifier;
    const-string v1, "C64@2447L19:TabBar.kt#f7o7xb"

    move-object/from16 v39, v6

    .end local v37    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .local v6, "$composer\\9":Landroidx/compose/runtime/Composer;
    .local v39, "$composer\\8":Landroidx/compose/runtime/Composer;
    invoke-static {v6, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v0, -0x3dd90c98

    invoke-interface {v6, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "*59@2305L20,60@2353L19,56@2194L193,62@2400L28"

    invoke-static {v6, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object/from16 v0, p0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach\\10":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 166
    .local v1, "$i$f$forEach\\10\\56":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v40

    :goto_b
    invoke-interface/range {v40 .. v40}, Ljava/util/Iterator;->hasNext()Z

    move-result v33

    if-eqz v33, :cond_1b

    invoke-interface/range {v40 .. v40}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v41

    move-object/from16 v42, v0

    .end local v0    # "$this$forEach\\10":Ljava/lang/Iterable;
    .local v41, "element\\10":Ljava/lang/Object;
    .local v42, "$this$forEach\\10":Ljava/lang/Iterable;
    move-object/from16 v0, v41

    check-cast v0, Lcom/dpan/kickmultiviewer/data/Account;

    .local v0, "acc\\11":Lcom/dpan/kickmultiviewer/data/Account;
    const/16 v43, 0x0

    .line 58
    .local v43, "$i$a$-forEach-TabBarKt$TabBar$1$1\\11\\166\\9":I
    nop

    .line 59
    move/from16 v44, v1

    .end local v1    # "$i$f$forEach\\10\\56":I
    .local v44, "$i$f$forEach\\10\\56":I
    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v34

    .line 60
    const v1, 0x318c7175

    const-string v2, "CC(remember):TabBar.kt#9igjgp"

    invoke-static {v6, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit16 v1, v14, 0x380

    move/from16 v45, v7

    const/16 v7, 0x100

    .end local v7    # "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    .local v45, "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    if-ne v1, v7, :cond_15

    const/4 v1, 0x1

    goto :goto_c

    :cond_15
    const/4 v1, 0x0

    :goto_c
    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v17

    or-int v1, v1, v17

    .local v1, "invalid\\12":Z
    move-object/from16 v17, v6

    .local v17, "$this$cache\\12":Landroidx/compose/runtime/Composer;
    const/16 v33, 0x0

    .line 167
    .local v33, "$i$f$cache\\12\\60":I
    invoke-interface/range {v17 .. v17}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\12":Ljava/lang/Object;
    const/16 v35, 0x0

    .line 168
    .local v35, "$i$a$-let-ComposerKt$cache$1\\13\\167\\12":I
    if-nez v1, :cond_17

    sget-object v36, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v37, v1

    .end local v1    # "invalid\\12":Z
    .local v37, "invalid\\12":Z
    invoke-virtual/range {v36 .. v36}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v7, v1, :cond_16

    goto :goto_d

    .line 172
    :cond_16
    move-object v1, v7

    move-object/from16 v3, v17

    goto :goto_e

    .line 168
    .end local v37    # "invalid\\12":Z
    .restart local v1    # "invalid\\12":Z
    :cond_17
    move/from16 v37, v1

    .line 169
    .end local v1    # "invalid\\12":Z
    .restart local v37    # "invalid\\12":Z
    :goto_d
    const/4 v1, 0x0

    .line 60
    .local v1, "$i$a$-cache-TabBarKt$TabBar$1$1$1\\14\\169\\11":I
    move/from16 v36, v1

    .end local v1    # "$i$a$-cache-TabBarKt$TabBar$1$1$1\\14\\169\\11":I
    .local v36, "$i$a$-cache-TabBarKt$TabBar$1$1$1\\14\\169\\11":I
    new-instance v1, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda2;

    invoke-direct {v1, v3, v0}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/data/Account;)V

    .line 169
    .end local v36    # "$i$a$-cache-TabBarKt$TabBar$1$1$1\\14\\169\\11":I
    nop

    .line 170
    .local v1, "value\\13":Ljava/lang/Object;
    move-object/from16 v3, v17

    .end local v17    # "$this$cache\\12":Landroidx/compose/runtime/Composer;
    .local v3, "$this$cache\\12":Landroidx/compose/runtime/Composer;
    invoke-interface {v3, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 171
    nop

    .line 168
    .end local v1    # "value\\13":Ljava/lang/Object;
    :goto_e
    nop

    .line 167
    .end local v7    # "it\\12":Ljava/lang/Object;
    .end local v35    # "$i$a$-let-ComposerKt$cache$1\\13\\167\\12":I
    nop

    .line 60
    .end local v3    # "$this$cache\\12":Landroidx/compose/runtime/Composer;
    .end local v33    # "$i$f$cache\\12\\60":I
    .end local v37    # "invalid\\12":Z
    move-object/from16 v35, v1

    check-cast v35, Lkotlin/jvm/functions/Function0;

    invoke-static {v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 61
    const v1, 0x318c7774

    invoke-static {v6, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit16 v1, v14, 0x1c00

    const/16 v2, 0x800

    if-ne v1, v2, :cond_18

    const/4 v1, 0x1

    goto :goto_f

    :cond_18
    const/4 v1, 0x0

    :goto_f
    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    .local v1, "invalid\\15":Z
    move-object v3, v6

    .local v3, "$this$cache\\15":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 173
    .local v7, "$i$f$cache\\15\\61":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .local v2, "it\\15":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 174
    .local v17, "$i$a$-let-ComposerKt$cache$1\\16\\173\\15":I
    if-nez v1, :cond_1a

    sget-object v33, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v36, v1

    .end local v1    # "invalid\\15":Z
    .local v36, "invalid\\15":Z
    invoke-virtual/range {v33 .. v33}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v2, v1, :cond_19

    goto :goto_10

    .line 178
    :cond_19
    move-object v1, v2

    goto :goto_11

    .line 174
    .end local v36    # "invalid\\15":Z
    .restart local v1    # "invalid\\15":Z
    :cond_1a
    move/from16 v36, v1

    .line 175
    .end local v1    # "invalid\\15":Z
    .restart local v36    # "invalid\\15":Z
    :goto_10
    const/4 v1, 0x0

    .line 61
    .local v1, "$i$a$-cache-TabBarKt$TabBar$1$1$2\\17\\175\\11":I
    move/from16 v33, v1

    .end local v1    # "$i$a$-cache-TabBarKt$TabBar$1$1$2\\17\\175\\11":I
    .local v33, "$i$a$-cache-TabBarKt$TabBar$1$1$2\\17\\175\\11":I
    new-instance v1, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda3;

    invoke-direct {v1, v4, v0}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/data/Account;)V

    .line 175
    .end local v33    # "$i$a$-cache-TabBarKt$TabBar$1$1$2\\17\\175\\11":I
    nop

    .line 176
    .local v1, "value\\16":Ljava/lang/Object;
    invoke-interface {v3, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 177
    nop

    .line 174
    .end local v1    # "value\\16":Ljava/lang/Object;
    :goto_11
    nop

    .line 173
    .end local v2    # "it\\15":Ljava/lang/Object;
    .end local v17    # "$i$a$-let-ComposerKt$cache$1\\16\\173\\15":I
    nop

    .line 61
    .end local v3    # "$this$cache\\15":Landroidx/compose/runtime/Composer;
    .end local v7    # "$i$f$cache\\15\\61":I
    .end local v36    # "invalid\\15":Z
    move-object/from16 v36, v1

    check-cast v36, Lkotlin/jvm/functions/Function0;

    invoke-static {v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 57
    const/16 v38, 0x0

    move-object/from16 v33, v0

    move-object/from16 v37, v6

    .end local v0    # "acc\\11":Lcom/dpan/kickmultiviewer/data/Account;
    .end local v6    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .local v33, "acc\\11":Lcom/dpan/kickmultiviewer/data/Account;
    .local v37, "$composer\\9":Landroidx/compose/runtime/Composer;
    invoke-static/range {v33 .. v38}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;->AccountTab(Lcom/dpan/kickmultiviewer/data/Account;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    .line 63
    move-object/from16 v3, v37

    .end local v37    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .local v3, "$composer\\9":Landroidx/compose/runtime/Composer;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/16 v1, 0x8

    .local v1, "$this$dp\\18":I
    const/4 v2, 0x0

    .line 179
    .local v2, "$i$f$getDp\\18\\63":I
    int-to-float v6, v1

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 63
    .end local v1    # "$this$dp\\18":I
    .end local v2    # "$i$f$getDp\\18\\63":I
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    move/from16 v1, v25

    invoke-static {v0, v3, v1}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 64
    nop

    .line 166
    .end local v33    # "acc\\11":Lcom/dpan/kickmultiviewer/data/Account;
    .end local v43    # "$i$a$-forEach-TabBarKt$TabBar$1$1\\11\\166\\9":I
    move-object/from16 v2, p1

    move-object v6, v3

    move-object/from16 v0, v42

    move/from16 v1, v44

    move/from16 v7, v45

    move-object/from16 v3, p2

    .end local v41    # "element\\10":Ljava/lang/Object;
    goto/16 :goto_b

    .line 180
    .end local v3    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .end local v42    # "$this$forEach\\10":Ljava/lang/Iterable;
    .end local v44    # "$i$f$forEach\\10\\56":I
    .end local v45    # "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    .local v0, "$this$forEach\\10":Ljava/lang/Iterable;
    .local v1, "$i$f$forEach\\10\\56":I
    .restart local v6    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .local v7, "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    :cond_1b
    move-object/from16 v42, v0

    move/from16 v44, v1

    move-object v3, v6

    move/from16 v45, v7

    .end local v0    # "$this$forEach\\10":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach\\10\\56":I
    .end local v6    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .end local v7    # "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    .restart local v3    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .restart local v45    # "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 65
    shr-int/lit8 v0, v14, 0xc

    and-int/lit8 v0, v0, 0xe

    invoke-static {v5, v3, v0}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;->AddTabButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    .line 56
    invoke-static {v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 66
    nop

    .line 165
    .end local v3    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .end local v8    # "$changed\\9":I
    .end local v27    # "$i$a$-Row-TabBarKt$TabBar$1\\9\\165\\0":I
    .end local v29    # "$this$TabBar_u24lambda_u245\\9":Landroidx/compose/foundation/layout/RowScope;
    invoke-static/range {v39 .. v39}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 164
    .end local v24    # "$changed\\8":I
    .end local v39    # "$composer\\8":Landroidx/compose/runtime/Composer;
    .end local v45    # "$i$a$-Layout-RowKt$Row$1\\8\\164\\2":I
    nop

    .line 181
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 143
    invoke-static {v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 182
    nop

    .line 137
    .end local v22    # "$i$f$ReusableComposeNode\\4\\141":I
    .end local v23    # "$changed\\4":I
    .end local v28    # "factory\\4":Lkotlin/jvm/functions/Function0;
    invoke-static {v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 183
    nop

    .line 130
    .end local v18    # "$changed\\3":I
    .end local v19    # "$i$f$Layout\\3\\136":I
    .end local v21    # "compositeKeyHash\\3":I
    .end local v30    # "materialized\\3":Landroidx/compose/ui/Modifier;
    .end local v31    # "localMap\\3":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 184
    nop

    .end local v10    # "verticalAlignment\\2":Landroidx/compose/ui/Alignment$Vertical;
    .end local v11    # "$changed\\2":I
    .end local v12    # "$composer\\2":Landroidx/compose/runtime/Composer;
    .end local v15    # "$i$f$Row\\2\\49":I
    .end local v20    # "horizontalArrangement\\2":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v26    # "modifier\\2":Landroidx/compose/ui/Modifier;
    .end local v32    # "measurePolicy\\2":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 67
    :cond_1c
    move-object v6, v13

    .end local v13    # "modifier":Landroidx/compose/ui/Modifier;
    .local v6, "modifier":Landroidx/compose/ui/Modifier;
    :goto_12
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v10

    if-eqz v10, :cond_1d

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda4;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt$$ExternalSyntheticLambda4;-><init>(Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;II)V

    invoke-interface {v10, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_1d
    return-void
.end method

.method static final TabBar$lambda$5$lambda$4$lambda$1$lambda$0(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/data/Account;)Lkotlin/Unit;
    .locals 1
    .param p0, "$onSelect"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$acc"    # Lcom/dpan/kickmultiviewer/data/Account;

    .line 60
    invoke-virtual {p1}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final TabBar$lambda$5$lambda$4$lambda$3$lambda$2(Lkotlin/jvm/functions/Function1;Lcom/dpan/kickmultiviewer/data/Account;)Lkotlin/Unit;
    .locals 1
    .param p0, "$onClose"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$acc"    # Lcom/dpan/kickmultiviewer/data/Account;

    .line 61
    invoke-virtual {p1}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final TabBar$lambda$6(Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 10

    or-int/lit8 v0, p6, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move/from16 v9, p7

    move-object/from16 v7, p8

    invoke-static/range {v1 .. v9}, Lcom/dpan/kickmultiviewer/ui/components/TabBarKt;->TabBar(Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
