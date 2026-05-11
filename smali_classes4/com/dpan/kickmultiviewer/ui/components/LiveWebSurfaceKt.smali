.class public final Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt;
.super Ljava/lang/Object;
.source "LiveWebSurface.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiveWebSurface.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiveWebSurface.kt\ncom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope\n*L\n1#1,90:1\n1225#2,6:91\n1225#2,6:97\n1225#2,6:103\n1225#2,6:109\n1225#2,6:115\n1225#2,6:121\n1225#2,6:127\n1225#2,6:133\n64#3,5:139\n64#3,5:144\n*S KotlinDebug\n*F\n+ 1 LiveWebSurface.kt\ncom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt\n*L\n24#1:91,6\n26#1:97,6\n32#1:103,6\n39#1:109,6\n63#1:115,6\n65#1:121,6\n71#1:127,6\n78#1:133,6\n33#1:139,5\n72#1:144,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u001a\'\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u0007\u00a2\u0006\u0002\u0010\u0007\u001a)\u0010\u0008\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u0007\u00a2\u0006\u0002\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "LiveWebSurface",
        "",
        "slug",
        "",
        "accountId",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V",
        "LoginWebSurface",
        "initialUrl",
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
.method public static final LiveWebSurface(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
    .locals 20
    .param p0, "slug"    # Ljava/lang/String;
    .param p1, "accountId"    # Ljava/lang/String;
    .param p2, "modifier"    # Landroidx/compose/ui/Modifier;
    .param p3, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p4, "$changed"    # I

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p4

    const-string v3, "slug"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "accountId"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    const v3, -0x3a28867e

    move-object/from16 v4, p3

    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v8

    .end local p3    # "$composer":Landroidx/compose/runtime/Composer;
    .local v8, "$composer":Landroidx/compose/runtime/Composer;
    const-string v4, "C(LiveWebSurface)P(2)23@804L32,25@856L164,31@1052L97,31@1026L123,38@1186L295,37@1155L362:LiveWebSurface.kt#f7o7xb"

    invoke-static {v8, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v4, p4

    .local v4, "$dirty":I
    and-int/lit8 v5, v0, 0x6

    const/4 v6, 0x4

    if-nez v5, :cond_1

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v4, v5

    :cond_1
    and-int/lit8 v5, v0, 0x30

    const/16 v7, 0x20

    if-nez v5, :cond_3

    invoke-interface {v8, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v7

    goto :goto_1

    :cond_2
    const/16 v5, 0x10

    :goto_1
    or-int/2addr v4, v5

    :cond_3
    and-int/lit8 v5, p5, 0x4

    if-eqz v5, :cond_4

    or-int/lit16 v4, v4, 0x180

    move-object/from16 v9, p2

    goto :goto_3

    :cond_4
    and-int/lit16 v9, v0, 0x180

    if-nez v9, :cond_6

    move-object/from16 v9, p2

    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    const/16 v10, 0x100

    goto :goto_2

    :cond_5
    const/16 v10, 0x80

    :goto_2
    or-int/2addr v4, v10

    goto :goto_3

    :cond_6
    move-object/from16 v9, p2

    :goto_3
    move v10, v4

    .end local v4    # "$dirty":I
    .local v10, "$dirty":I
    and-int/lit16 v4, v10, 0x93

    const/16 v11, 0x92

    if-ne v4, v11, :cond_8

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_4

    .line 18
    :cond_7
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v14, v8

    move-object v3, v9

    goto/16 :goto_e

    .line 23
    :cond_8
    :goto_4
    if-eqz v5, :cond_9

    .line 22
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    move-object v9, v4

    .end local p2    # "modifier":Landroidx/compose/ui/Modifier;
    .local v9, "modifier":Landroidx/compose/ui/Modifier;
    :cond_9
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_a

    const/4 v4, -0x1

    const-string v5, "com.dpan.kickmultiviewer.ui.components.LiveWebSurface (LiveWebSurface.kt:22)"

    invoke-static {v3, v10, v4, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 24
    :cond_a
    const v3, -0x5220cf1e

    const-string v11, "CC(remember):LiveWebSurface.kt#9igjgp"

    invoke-static {v8, v3, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v3, 0x0

    .local v3, "invalid\\1":Z
    move-object v4, v8

    .local v4, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 91
    .local v5, "$i$f$cache\\1\\24":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it\\1":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 92
    .local v13, "$i$a$-let-ComposerKt$cache$1\\2\\91\\1":I
    sget-object v14, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v14}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v14

    if-ne v12, v14, :cond_b

    .line 93
    const/4 v14, 0x0

    .line 24
    .local v14, "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$app$1\\3\\93\\0":I
    sget-object v15, Lcom/dpan/kickmultiviewer/KickViewerApp;->Companion:Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;

    invoke-virtual {v15}, Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;->get()Lcom/dpan/kickmultiviewer/KickViewerApp;

    move-result-object v14

    .line 93
    .end local v14    # "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$app$1\\3\\93\\0":I
    nop

    .line 94
    .local v14, "value\\2":Ljava/lang/Object;
    invoke-interface {v4, v14}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 95
    nop

    .end local v14    # "value\\2":Ljava/lang/Object;
    goto :goto_5

    .line 96
    :cond_b
    move-object v14, v12

    .line 92
    :goto_5
    nop

    .line 91
    .end local v12    # "it\\1":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1\\2\\91\\1":I
    nop

    .line 24
    .end local v3    # "invalid\\1":Z
    .end local v4    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\1\\24":I
    move-object v12, v14

    check-cast v12, Lcom/dpan/kickmultiviewer/KickViewerApp;

    .local v12, "app":Lcom/dpan/kickmultiviewer/KickViewerApp;
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 26
    const v3, -0x5220c81a

    invoke-static {v8, v3, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v3, v10, 0x70

    const/4 v13, 0x1

    if-ne v3, v7, :cond_c

    move v3, v13

    goto :goto_6

    :cond_c
    const/4 v3, 0x0

    :goto_6
    and-int/lit8 v4, v10, 0xe

    if-ne v4, v6, :cond_d

    move v4, v13

    goto :goto_7

    :cond_d
    const/4 v4, 0x0

    :goto_7
    or-int v15, v3, v4

    .local v15, "invalid\\4":Z
    move-object v3, v8

    .local v3, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 97
    .local v16, "$i$f$cache\\4\\26":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    .local v4, "it\\4":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 98
    .local v17, "$i$a$-let-ComposerKt$cache$1\\5\\97\\4":I
    if-nez v15, :cond_f

    sget-object v5, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v5}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v5

    if-ne v4, v5, :cond_e

    goto :goto_8

    .line 102
    :cond_e
    move-object v14, v3

    move-object/from16 v19, v4

    const/16 p2, 0x0

    goto :goto_9

    .line 99
    :cond_f
    :goto_8
    const/16 v18, 0x0

    .line 27
    .local v18, "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$session$1\\6\\99\\0":I
    invoke-virtual {v12}, Lcom/dpan/kickmultiviewer/KickViewerApp;->getEngine()Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;

    move-result-object v2

    const/4 v6, 0x6

    const/4 v7, 0x0

    move-object v5, v4

    .end local v4    # "it\\4":Ljava/lang/Object;
    .local v5, "it\\4":Ljava/lang/Object;
    const/4 v4, 0x0

    move-object/from16 v19, v5

    .end local v5    # "it\\4":Ljava/lang/Object;
    .local v19, "it\\4":Ljava/lang/Object;
    const/4 v5, 0x0

    move-object v14, v3

    const/16 p2, 0x0

    move-object/from16 v3, p1

    .end local v3    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .local v14, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    invoke-static/range {v2 .. v7}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->newSession$default(Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v2

    move-object v3, v2

    .local v3, "it\\7":Lorg/mozilla/geckoview/GeckoSession;
    const/4 v4, 0x0

    .line 28
    .local v4, "$i$a$-also-LiveWebSurfaceKt$LiveWebSurface$session$1$1\\7\\27\\6":I
    new-array v5, v13, [C

    const/16 v6, 0x2f

    aput-char v6, v5, p2

    invoke-static {v1, v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "https://player.kick.com/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 29
    nop

    .line 27
    .end local v3    # "it\\7":Lorg/mozilla/geckoview/GeckoSession;
    .end local v4    # "$i$a$-also-LiveWebSurfaceKt$LiveWebSurface$session$1$1\\7\\27\\6":I
    nop

    .line 29
    nop

    .line 99
    .end local v18    # "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$session$1\\6\\99\\0":I
    move-object v4, v2

    .line 100
    .local v4, "value\\5":Ljava/lang/Object;
    invoke-interface {v14, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 101
    nop

    .line 98
    .end local v4    # "value\\5":Ljava/lang/Object;
    :goto_9
    nop

    .line 97
    .end local v17    # "$i$a$-let-ComposerKt$cache$1\\5\\97\\4":I
    .end local v19    # "it\\4":Ljava/lang/Object;
    nop

    .line 26
    .end local v14    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .end local v15    # "invalid\\4":Z
    .end local v16    # "$i$f$cache\\4\\26":I
    move-object v2, v4

    check-cast v2, Lorg/mozilla/geckoview/GeckoSession;

    .local v2, "session":Lorg/mozilla/geckoview/GeckoSession;
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 32
    const v3, -0x5220afdd

    invoke-static {v8, v3, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v8, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    .local v3, "invalid\\8":Z
    move-object v4, v8

    .local v4, "$this$cache\\8":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 103
    .local v5, "$i$f$cache\\8\\32":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .local v6, "it\\8":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 104
    .local v7, "$i$a$-let-ComposerKt$cache$1\\9\\103\\8":I
    if-nez v3, :cond_11

    sget-object v13, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v13}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v13

    if-ne v6, v13, :cond_10

    goto :goto_a

    .line 108
    :cond_10
    move-object v14, v6

    goto :goto_b

    .line 105
    :cond_11
    :goto_a
    const/4 v13, 0x0

    .line 32
    .local v13, "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$1\\10\\105\\0":I
    new-instance v14, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda3;

    invoke-direct {v14, v2}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 105
    .end local v13    # "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$1\\10\\105\\0":I
    nop

    .line 106
    .local v14, "value\\9":Ljava/lang/Object;
    invoke-interface {v4, v14}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 107
    nop

    .line 104
    .end local v14    # "value\\9":Ljava/lang/Object;
    :goto_b
    nop

    .line 103
    .end local v6    # "it\\8":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-ComposerKt$cache$1\\9\\103\\8":I
    nop

    .line 32
    .end local v3    # "invalid\\8":Z
    .end local v4    # "$this$cache\\8":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\8\\32":I
    check-cast v14, Lkotlin/jvm/functions/Function1;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    move/from16 v3, p2

    invoke-static {v2, v14, v8, v3}, Landroidx/compose/runtime/EffectsKt;->DisposableEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 39
    const v3, -0x52209e57

    invoke-static {v8, v3, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v8, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    .local v3, "invalid\\11":Z
    move-object v4, v8

    .local v4, "$this$cache\\11":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 109
    .local v5, "$i$f$cache\\11\\39":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .local v6, "it\\11":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 110
    .local v7, "$i$a$-let-ComposerKt$cache$1\\12\\109\\11":I
    if-nez v3, :cond_13

    sget-object v11, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v11}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v11

    if-ne v6, v11, :cond_12

    goto :goto_c

    .line 114
    :cond_12
    move-object v13, v6

    goto :goto_d

    .line 111
    :cond_13
    :goto_c
    const/4 v11, 0x0

    .line 39
    .local v11, "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$2\\13\\111\\0":I
    new-instance v13, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda4;

    invoke-direct {v13, v2}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 111
    .end local v11    # "$i$a$-cache-LiveWebSurfaceKt$LiveWebSurface$2\\13\\111\\0":I
    nop

    .line 112
    .local v13, "value\\12":Ljava/lang/Object;
    invoke-interface {v4, v13}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 113
    nop

    .line 110
    .end local v13    # "value\\12":Ljava/lang/Object;
    :goto_d
    nop

    .line 109
    .end local v6    # "it\\11":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-ComposerKt$cache$1\\12\\109\\11":I
    nop

    .line 39
    .end local v3    # "invalid\\11":Z
    .end local v4    # "$this$cache\\11":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\11\\39":I
    move-object v4, v13

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 48
    shr-int/lit8 v3, v10, 0x3

    and-int/lit8 v3, v3, 0x70

    .line 38
    const/4 v6, 0x0

    move-object v5, v9

    .end local v9    # "modifier":Landroidx/compose/ui/Modifier;
    .local v5, "modifier":Landroidx/compose/ui/Modifier;
    const/4 v9, 0x4

    move-object v7, v8

    move v8, v3

    .end local v8    # "$composer":Landroidx/compose/runtime/Composer;
    .local v7, "$composer":Landroidx/compose/runtime/Composer;
    invoke-static/range {v4 .. v9}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    move-object v14, v7

    .end local v7    # "$composer":Landroidx/compose/runtime/Composer;
    .local v14, "$composer":Landroidx/compose/runtime/Composer;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 50
    .end local v2    # "session":Lorg/mozilla/geckoview/GeckoSession;
    .end local v12    # "app":Lcom/dpan/kickmultiviewer/KickViewerApp;
    :cond_14
    move-object v3, v5

    .end local v5    # "modifier":Landroidx/compose/ui/Modifier;
    .local v3, "modifier":Landroidx/compose/ui/Modifier;
    :goto_e
    invoke-interface {v14}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v6

    if-eqz v6, :cond_15

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda5;

    move-object/from16 v2, p1

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;II)V

    invoke-interface {v6, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_15
    return-void
.end method

.method static final LiveWebSurface$lambda$5$lambda$4(Lorg/mozilla/geckoview/GeckoSession;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
    .locals 3
    .param p0, "$session"    # Lorg/mozilla/geckoview/GeckoSession;
    .param p1, "$this$DisposableEffect"    # Landroidx/compose/runtime/DisposableEffectScope;

    const-string v0, "$this$DisposableEffect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    move-object v0, p1

    .local v0, "this_\\1":Landroidx/compose/runtime/DisposableEffectScope;
    const/4 v1, 0x0

    .line 139
    .local v1, "$i$f$onDispose\\1\\33":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$LiveWebSurface$lambda$5$lambda$4$$inlined$onDispose$1;

    invoke-direct {v2, p0}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$LiveWebSurface$lambda$5$lambda$4$$inlined$onDispose$1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    check-cast v2, Landroidx/compose/runtime/DisposableEffectResult;

    .line 143
    nop

    .line 35
    .end local v0    # "this_\\1":Landroidx/compose/runtime/DisposableEffectScope;
    .end local v1    # "$i$f$onDispose\\1\\33":I
    return-object v2
.end method

.method static final LiveWebSurface$lambda$8$lambda$7(Lorg/mozilla/geckoview/GeckoSession;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoView;
    .locals 5
    .param p0, "$session"    # Lorg/mozilla/geckoview/GeckoSession;
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "it\\1":Lorg/mozilla/geckoview/GeckoView;
    const/4 v2, 0x0

    .line 41
    .local v2, "$i$a$-also-LiveWebSurfaceKt$LiveWebSurface$2$1$1\\1\\40\\0":I
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    .line 42
    nop

    .line 43
    nop

    .line 41
    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 46
    nop

    .line 40
    .end local v1    # "it\\1":Lorg/mozilla/geckoview/GeckoView;
    .end local v2    # "$i$a$-also-LiveWebSurfaceKt$LiveWebSurface$2$1$1\\1\\40\\0":I
    nop

    .line 46
    return-object v0
.end method

.method static final LiveWebSurface$lambda$9(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 7

    or-int/lit8 v0, p3, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v5

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p4

    move-object v4, p5

    invoke-static/range {v1 .. v6}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt;->LiveWebSurface(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final LoginWebSurface(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
    .locals 20
    .param p0, "accountId"    # Ljava/lang/String;
    .param p1, "initialUrl"    # Ljava/lang/String;
    .param p2, "modifier"    # Landroidx/compose/ui/Modifier;
    .param p3, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p4, "$changed"    # I

    move-object/from16 v1, p0

    move/from16 v6, p4

    const-string v0, "accountId"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    const v0, 0x5a6db163

    move-object/from16 v2, p3

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v10

    .end local p3    # "$composer":Landroidx/compose/runtime/Composer;
    .local v10, "$composer":Landroidx/compose/runtime/Composer;
    const-string v2, "C(LoginWebSurface)62@1932L32,64@1984L120,70@2136L97,70@2110L123,77@2270L295,76@2239L362:LiveWebSurface.kt#f7o7xb"

    invoke-static {v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v2, p4

    .local v2, "$dirty":I
    and-int/lit8 v3, v6, 0x6

    const/4 v4, 0x4

    if-nez v3, :cond_1

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, p5, 0x2

    if-eqz v3, :cond_2

    or-int/lit8 v2, v2, 0x30

    move-object/from16 v5, p1

    goto :goto_2

    :cond_2
    and-int/lit8 v5, v6, 0x30

    if-nez v5, :cond_4

    move-object/from16 v5, p1

    invoke-interface {v10, v5}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const/16 v7, 0x20

    goto :goto_1

    :cond_3
    const/16 v7, 0x10

    :goto_1
    or-int/2addr v2, v7

    goto :goto_2

    :cond_4
    move-object/from16 v5, p1

    :goto_2
    and-int/lit8 v7, p5, 0x4

    if-eqz v7, :cond_5

    or-int/lit16 v2, v2, 0x180

    move-object/from16 v8, p2

    goto :goto_4

    :cond_5
    and-int/lit16 v8, v6, 0x180

    if-nez v8, :cond_7

    move-object/from16 v8, p2

    invoke-interface {v10, v8}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    const/16 v9, 0x100

    goto :goto_3

    :cond_6
    const/16 v9, 0x80

    :goto_3
    or-int/2addr v2, v9

    goto :goto_4

    :cond_7
    move-object/from16 v8, p2

    :goto_4
    move v13, v2

    .end local v2    # "$dirty":I
    .local v13, "$dirty":I
    and-int/lit16 v2, v13, 0x93

    const/16 v9, 0x92

    if-ne v2, v9, :cond_9

    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_5

    .line 57
    :cond_8
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v2, v5

    move-object v3, v8

    goto/16 :goto_f

    .line 62
    :cond_9
    :goto_5
    if-eqz v3, :cond_a

    .line 60
    const-string v2, "https://kick.com/login"

    move-object v14, v2

    .end local p1    # "initialUrl":Ljava/lang/String;
    .local v2, "initialUrl":Ljava/lang/String;
    goto :goto_6

    .line 62
    .end local v2    # "initialUrl":Ljava/lang/String;
    .restart local p1    # "initialUrl":Ljava/lang/String;
    :cond_a
    move-object v14, v5

    .line 60
    .end local p1    # "initialUrl":Ljava/lang/String;
    .local v14, "initialUrl":Ljava/lang/String;
    :goto_6
    if-eqz v7, :cond_b

    .line 61
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    move-object v8, v2

    .end local p2    # "modifier":Landroidx/compose/ui/Modifier;
    .local v8, "modifier":Landroidx/compose/ui/Modifier;
    :cond_b
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, -0x1

    const-string v3, "com.dpan.kickmultiviewer.ui.components.LoginWebSurface (LiveWebSurface.kt:61)"

    invoke-static {v0, v13, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 63
    :cond_c
    const v0, 0x75c6f8c3

    const-string v7, "CC(remember):LiveWebSurface.kt#9igjgp"

    invoke-static {v10, v0, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 v0, 0x0

    .local v0, "invalid\\1":Z
    move-object v2, v10

    .local v2, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 115
    .local v3, "$i$f$cache\\1\\63":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    .local v5, "it\\1":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 116
    .local v9, "$i$a$-let-ComposerKt$cache$1\\2\\115\\1":I
    sget-object v11, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v11}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v11

    if-ne v5, v11, :cond_d

    .line 117
    const/4 v11, 0x0

    .line 63
    .local v11, "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$app$1\\3\\117\\0":I
    sget-object v12, Lcom/dpan/kickmultiviewer/KickViewerApp;->Companion:Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;

    invoke-virtual {v12}, Lcom/dpan/kickmultiviewer/KickViewerApp$Companion;->get()Lcom/dpan/kickmultiviewer/KickViewerApp;

    move-result-object v11

    .line 117
    .end local v11    # "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$app$1\\3\\117\\0":I
    nop

    .line 118
    .local v11, "value\\2":Ljava/lang/Object;
    invoke-interface {v2, v11}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 119
    nop

    .end local v11    # "value\\2":Ljava/lang/Object;
    goto :goto_7

    .line 120
    :cond_d
    move-object v11, v5

    .line 116
    :goto_7
    nop

    .line 115
    .end local v5    # "it\\1":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-ComposerKt$cache$1\\2\\115\\1":I
    nop

    .line 63
    .end local v0    # "invalid\\1":Z
    .end local v2    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v3    # "$i$f$cache\\1\\63":I
    move-object v15, v11

    check-cast v15, Lcom/dpan/kickmultiviewer/KickViewerApp;

    .local v15, "app":Lcom/dpan/kickmultiviewer/KickViewerApp;
    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 65
    const v0, 0x75c6ff9b

    invoke-static {v10, v0, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v0, v13, 0xe

    const/4 v9, 0x0

    if-ne v0, v4, :cond_e

    const/4 v0, 0x1

    goto :goto_8

    :cond_e
    move v0, v9

    :goto_8
    move v11, v0

    .local v11, "invalid\\4":Z
    move-object v12, v10

    .local v12, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 121
    .local v16, "$i$f$cache\\4\\65":I
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .local v0, "it\\4":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 122
    .local v17, "$i$a$-let-ComposerKt$cache$1\\5\\121\\4":I
    if-nez v11, :cond_10

    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_f

    goto :goto_9

    .line 126
    :cond_f
    move-object/from16 v19, v0

    goto :goto_a

    .line 123
    :cond_10
    :goto_9
    const/16 v18, 0x0

    .line 66
    .local v18, "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$session$1\\6\\123\\0":I
    move-object v2, v0

    .end local v0    # "it\\4":Ljava/lang/Object;
    .local v2, "it\\4":Ljava/lang/Object;
    invoke-virtual {v15}, Lcom/dpan/kickmultiviewer/KickViewerApp;->getEngine()Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;

    move-result-object v0

    const/4 v4, 0x6

    const/4 v5, 0x0

    move-object v3, v2

    .end local v2    # "it\\4":Ljava/lang/Object;
    .local v3, "it\\4":Ljava/lang/Object;
    const/4 v2, 0x0

    move-object/from16 v19, v3

    .end local v3    # "it\\4":Ljava/lang/Object;
    .local v19, "it\\4":Ljava/lang/Object;
    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;->newSession$default(Lcom/dpan/kickmultiviewer/core/GeckoEngineProvider;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    move-object v1, v0

    .local v1, "it\\7":Lorg/mozilla/geckoview/GeckoSession;
    const/4 v2, 0x0

    .line 67
    .local v2, "$i$a$-also-LiveWebSurfaceKt$LoginWebSurface$session$1$1\\7\\66\\6":I
    invoke-virtual {v1, v14}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 68
    nop

    .line 66
    .end local v1    # "it\\7":Lorg/mozilla/geckoview/GeckoSession;
    .end local v2    # "$i$a$-also-LiveWebSurfaceKt$LoginWebSurface$session$1$1\\7\\66\\6":I
    nop

    .line 68
    nop

    .line 123
    .end local v18    # "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$session$1\\6\\123\\0":I
    nop

    .line 124
    .local v0, "value\\5":Ljava/lang/Object;
    invoke-interface {v12, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 125
    nop

    .line 122
    .end local v0    # "value\\5":Ljava/lang/Object;
    :goto_a
    nop

    .line 121
    .end local v17    # "$i$a$-let-ComposerKt$cache$1\\5\\121\\4":I
    .end local v19    # "it\\4":Ljava/lang/Object;
    nop

    .line 65
    .end local v11    # "invalid\\4":Z
    .end local v12    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .end local v16    # "$i$f$cache\\4\\65":I
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .local v0, "session":Lorg/mozilla/geckoview/GeckoSession;
    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 71
    const v1, 0x75c71284

    invoke-static {v10, v1, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v10, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    .local v1, "invalid\\8":Z
    move-object v2, v10

    .local v2, "$this$cache\\8":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 127
    .local v3, "$i$f$cache\\8\\71":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    .local v4, "it\\8":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 128
    .local v5, "$i$a$-let-ComposerKt$cache$1\\9\\127\\8":I
    if-nez v1, :cond_12

    sget-object v11, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v11}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v11

    if-ne v4, v11, :cond_11

    goto :goto_b

    .line 132
    :cond_11
    move-object v12, v4

    goto :goto_c

    .line 129
    :cond_12
    :goto_b
    const/4 v11, 0x0

    .line 71
    .local v11, "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$1\\10\\129\\0":I
    new-instance v12, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda0;

    invoke-direct {v12, v0}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 129
    .end local v11    # "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$1\\10\\129\\0":I
    nop

    .line 130
    .local v12, "value\\9":Ljava/lang/Object;
    invoke-interface {v2, v12}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 131
    nop

    .line 128
    .end local v12    # "value\\9":Ljava/lang/Object;
    :goto_c
    nop

    .line 127
    .end local v4    # "it\\8":Ljava/lang/Object;
    .end local v5    # "$i$a$-let-ComposerKt$cache$1\\9\\127\\8":I
    nop

    .line 71
    .end local v1    # "invalid\\8":Z
    .end local v2    # "$this$cache\\8":Landroidx/compose/runtime/Composer;
    .end local v3    # "$i$f$cache\\8\\71":I
    check-cast v12, Lkotlin/jvm/functions/Function1;

    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v0, v12, v10, v9}, Landroidx/compose/runtime/EffectsKt;->DisposableEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 78
    const v1, 0x75c7240a

    invoke-static {v10, v1, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v10, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    .local v1, "invalid\\11":Z
    move-object v2, v10

    .local v2, "$this$cache\\11":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 133
    .local v3, "$i$f$cache\\11\\78":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    .local v4, "it\\11":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 134
    .local v5, "$i$a$-let-ComposerKt$cache$1\\12\\133\\11":I
    if-nez v1, :cond_14

    sget-object v7, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v7}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v4, v7, :cond_13

    goto :goto_d

    .line 138
    :cond_13
    move-object v9, v4

    goto :goto_e

    .line 135
    :cond_14
    :goto_d
    const/4 v7, 0x0

    .line 78
    .local v7, "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$2\\13\\135\\0":I
    new-instance v9, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda1;

    invoke-direct {v9, v0}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 135
    .end local v7    # "$i$a$-cache-LiveWebSurfaceKt$LoginWebSurface$2\\13\\135\\0":I
    nop

    .line 136
    .local v9, "value\\12":Ljava/lang/Object;
    invoke-interface {v2, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 137
    nop

    .line 134
    .end local v9    # "value\\12":Ljava/lang/Object;
    :goto_e
    nop

    .line 133
    .end local v4    # "it\\11":Ljava/lang/Object;
    .end local v5    # "$i$a$-let-ComposerKt$cache$1\\12\\133\\11":I
    nop

    .line 78
    .end local v1    # "invalid\\11":Z
    .end local v2    # "$this$cache\\11":Landroidx/compose/runtime/Composer;
    .end local v3    # "$i$f$cache\\11\\78":I
    move-object v7, v9

    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 87
    shr-int/lit8 v1, v13, 0x3

    and-int/lit8 v11, v1, 0x70

    .line 77
    const/4 v9, 0x0

    const/4 v12, 0x4

    invoke-static/range {v7 .. v12}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 89
    .end local v0    # "session":Lorg/mozilla/geckoview/GeckoSession;
    .end local v15    # "app":Lcom/dpan/kickmultiviewer/KickViewerApp;
    :cond_15
    move-object v2, v14

    move-object v3, v8

    .end local v8    # "modifier":Landroidx/compose/ui/Modifier;
    .end local v14    # "initialUrl":Ljava/lang/String;
    .local v2, "initialUrl":Ljava/lang/String;
    .local v3, "modifier":Landroidx/compose/ui/Modifier;
    :goto_f
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v7

    if-eqz v7, :cond_16

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda2;

    move-object/from16 v1, p0

    move/from16 v5, p5

    move v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;II)V

    invoke-interface {v7, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_16
    return-void
.end method

.method static final LoginWebSurface$lambda$15$lambda$14(Lorg/mozilla/geckoview/GeckoSession;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
    .locals 3
    .param p0, "$session"    # Lorg/mozilla/geckoview/GeckoSession;
    .param p1, "$this$DisposableEffect"    # Landroidx/compose/runtime/DisposableEffectScope;

    const-string v0, "$this$DisposableEffect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    move-object v0, p1

    .local v0, "this_\\1":Landroidx/compose/runtime/DisposableEffectScope;
    const/4 v1, 0x0

    .line 144
    .local v1, "$i$f$onDispose\\1\\72":I
    new-instance v2, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$LoginWebSurface$lambda$15$lambda$14$$inlined$onDispose$1;

    invoke-direct {v2, p0}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt$LoginWebSurface$lambda$15$lambda$14$$inlined$onDispose$1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    check-cast v2, Landroidx/compose/runtime/DisposableEffectResult;

    .line 148
    nop

    .line 74
    .end local v0    # "this_\\1":Landroidx/compose/runtime/DisposableEffectScope;
    .end local v1    # "$i$f$onDispose\\1\\72":I
    return-object v2
.end method

.method static final LoginWebSurface$lambda$18$lambda$17(Lorg/mozilla/geckoview/GeckoSession;Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoView;
    .locals 5
    .param p0, "$session"    # Lorg/mozilla/geckoview/GeckoSession;
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "it\\1":Lorg/mozilla/geckoview/GeckoView;
    const/4 v2, 0x0

    .line 80
    .local v2, "$i$a$-also-LiveWebSurfaceKt$LoginWebSurface$2$1$1\\1\\79\\0":I
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    .line 81
    nop

    .line 82
    nop

    .line 80
    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 85
    nop

    .line 79
    .end local v1    # "it\\1":Lorg/mozilla/geckoview/GeckoView;
    .end local v2    # "$i$a$-also-LiveWebSurfaceKt$LoginWebSurface$2$1$1\\1\\79\\0":I
    nop

    .line 85
    return-object v0
.end method

.method static final LoginWebSurface$lambda$19(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 7

    or-int/lit8 v0, p3, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v5

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p4

    move-object v4, p5

    invoke-static/range {v1 .. v6}, Lcom/dpan/kickmultiviewer/ui/components/LiveWebSurfaceKt;->LoginWebSurface(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
