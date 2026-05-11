.class public final Lcoil/compose/SingletonAsyncImagePainterKt;
.super Ljava/lang/Object;
.source "SingletonAsyncImagePainter.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001aa\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0014\u0008\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000cH\u0007\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008\r\u0010\u000e\u001a\u009f\u0001\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00102\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00102\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00102\u0016\u0008\u0002\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00052\u0016\u0008\u0002\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00052\u0016\u0008\u0002\u0010\u0017\u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000cH\u0007\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008\u0019\u0010\u001a\u0082\u0002\u000b\n\u0005\u0008\u00a1\u001e0\u0001\n\u0002\u0008\u0019\u00a8\u0006\u001b"
    }
    d2 = {
        "rememberAsyncImagePainter",
        "Lcoil/compose/AsyncImagePainter;",
        "model",
        "",
        "transform",
        "Lkotlin/Function1;",
        "Lcoil/compose/AsyncImagePainter$State;",
        "onState",
        "",
        "contentScale",
        "Landroidx/compose/ui/layout/ContentScale;",
        "filterQuality",
        "Landroidx/compose/ui/graphics/FilterQuality;",
        "rememberAsyncImagePainter-19ie5dc",
        "(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/ContentScale;ILandroidx/compose/runtime/Composer;II)Lcoil/compose/AsyncImagePainter;",
        "placeholder",
        "Landroidx/compose/ui/graphics/painter/Painter;",
        "error",
        "fallback",
        "onLoading",
        "Lcoil/compose/AsyncImagePainter$State$Loading;",
        "onSuccess",
        "Lcoil/compose/AsyncImagePainter$State$Success;",
        "onError",
        "Lcoil/compose/AsyncImagePainter$State$Error;",
        "rememberAsyncImagePainter-MqR-F_0",
        "(Ljava/lang/Object;Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/painter/Painter;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/ContentScale;ILandroidx/compose/runtime/Composer;II)Lcoil/compose/AsyncImagePainter;",
        "coil-compose-singleton_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final rememberAsyncImagePainter-19ie5dc(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/ContentScale;ILandroidx/compose/runtime/Composer;II)Lcoil/compose/AsyncImagePainter;
    .locals 10
    .param p0, "model"    # Ljava/lang/Object;
    .param p1, "transform"    # Lkotlin/jvm/functions/Function1;
    .param p2, "onState"    # Lkotlin/jvm/functions/Function1;
    .param p3, "contentScale"    # Landroidx/compose/ui/layout/ContentScale;
    .param p4, "filterQuality"    # I
    .param p5, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p6, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcoil/compose/AsyncImagePainter$State;",
            "+",
            "Lcoil/compose/AsyncImagePainter$State;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcoil/compose/AsyncImagePainter$State;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/layout/ContentScale;",
            "I",
            "Landroidx/compose/runtime/Composer;",
            "II)",
            "Lcoil/compose/AsyncImagePainter;"
        }
    .end annotation

    move/from16 v9, p6

    const v0, -0x591033e3

    invoke-interface {p5, v0}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v1, "C(rememberAsyncImagePainter)P(2,4,3!,1:c#ui.graphics.FilterQuality)"

    invoke-static {p5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, p7, 0x2

    if-eqz v1, :cond_0

    .line 94
    sget-object v1, Lcoil/compose/AsyncImagePainter;->Companion:Lcoil/compose/AsyncImagePainter$Companion;

    invoke-virtual {v1}, Lcoil/compose/AsyncImagePainter$Companion;->getDefaultTransform()Lkotlin/jvm/functions/Function1;

    move-result-object v1

    move-object v2, v1

    .end local p1    # "transform":Lkotlin/jvm/functions/Function1;
    .local v1, "transform":Lkotlin/jvm/functions/Function1;
    goto :goto_0

    .line 0
    .end local v1    # "transform":Lkotlin/jvm/functions/Function1;
    .restart local p1    # "transform":Lkotlin/jvm/functions/Function1;
    :cond_0
    move-object v2, p1

    .line 94
    .end local p1    # "transform":Lkotlin/jvm/functions/Function1;
    .local v2, "transform":Lkotlin/jvm/functions/Function1;
    :goto_0
    and-int/lit8 v1, p7, 0x4

    if-eqz v1, :cond_1

    .line 95
    const/4 v1, 0x0

    move-object v3, v1

    .end local p2    # "onState":Lkotlin/jvm/functions/Function1;
    .local v1, "onState":Lkotlin/jvm/functions/Function1;
    goto :goto_1

    .line 94
    .end local v1    # "onState":Lkotlin/jvm/functions/Function1;
    .restart local p2    # "onState":Lkotlin/jvm/functions/Function1;
    :cond_1
    move-object v3, p2

    .line 95
    .end local p2    # "onState":Lkotlin/jvm/functions/Function1;
    .local v3, "onState":Lkotlin/jvm/functions/Function1;
    :goto_1
    and-int/lit8 v1, p7, 0x8

    if-eqz v1, :cond_2

    .line 96
    sget-object v1, Landroidx/compose/ui/layout/ContentScale;->Companion:Landroidx/compose/ui/layout/ContentScale$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/layout/ContentScale$Companion;->getFit()Landroidx/compose/ui/layout/ContentScale;

    move-result-object v1

    move-object v4, v1

    .end local p3    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    .local v1, "contentScale":Landroidx/compose/ui/layout/ContentScale;
    goto :goto_2

    .line 95
    .end local v1    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    .restart local p3    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    :cond_2
    move-object v4, p3

    .line 96
    .end local p3    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    .local v4, "contentScale":Landroidx/compose/ui/layout/ContentScale;
    :goto_2
    and-int/lit8 v1, p7, 0x10

    if-eqz v1, :cond_3

    .line 97
    sget-object v1, Landroidx/compose/ui/graphics/drawscope/DrawScope;->Companion:Landroidx/compose/ui/graphics/drawscope/DrawScope$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope$Companion;->getDefaultFilterQuality-f-v9h1I()I

    move-result v1

    move v5, v1

    .end local p4    # "filterQuality":I
    .local v1, "filterQuality":I
    goto :goto_3

    .line 96
    .end local v1    # "filterQuality":I
    .restart local p4    # "filterQuality":I
    :cond_3
    move v5, p4

    .line 97
    .end local p4    # "filterQuality":I
    .local v5, "filterQuality":I
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 98
    const/4 v1, -0x1

    const-string v7, "coil.compose.rememberAsyncImagePainter (SingletonAsyncImagePainter.kt:97)"

    invoke-static {v0, v9, v1, v7}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 99
    :cond_4
    nop

    .line 100
    invoke-static {}, Lcoil/compose/LocalImageLoaderKt;->getLocalImageLoader()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v0, p5, v1}, Lcoil/compose/ImageLoaderProvidableCompositionLocal;->getCurrent(Landroidx/compose/runtime/ProvidableCompositionLocal;Landroidx/compose/runtime/Composer;I)Lcoil/ImageLoader;

    move-result-object v1

    .line 101
    nop

    .line 102
    nop

    .line 103
    nop

    .line 104
    shl-int/lit8 v0, v9, 0x3

    and-int/lit16 v0, v0, 0x380

    or-int/lit8 v0, v0, 0x48

    shl-int/lit8 v7, v9, 0x3

    and-int/lit16 v7, v7, 0x1c00

    or-int/2addr v0, v7

    shl-int/lit8 v7, v9, 0x3

    const v8, 0xe000

    and-int/2addr v7, v8

    or-int/2addr v0, v7

    const/high16 v7, 0x70000

    shl-int/lit8 v8, v9, 0x3

    and-int/2addr v7, v8

    or-int/2addr v7, v0

    .line 98
    const/4 v8, 0x0

    move-object v0, p0

    move-object v6, p5

    invoke-static/range {v0 .. v8}, Lcoil/compose/AsyncImagePainterKt;->rememberAsyncImagePainter-5jETZwI(Ljava/lang/Object;Lcoil/ImageLoader;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/ContentScale;ILandroidx/compose/runtime/Composer;II)Lcoil/compose/AsyncImagePainter;

    move-result-object v1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_5
    invoke-interface {p5}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    return-object v1
.end method

.method public static final rememberAsyncImagePainter-MqR-F_0(Ljava/lang/Object;Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/painter/Painter;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/ContentScale;ILandroidx/compose/runtime/Composer;II)Lcoil/compose/AsyncImagePainter;
    .locals 14
    .param p0, "model"    # Ljava/lang/Object;
    .param p1, "placeholder"    # Landroidx/compose/ui/graphics/painter/Painter;
    .param p2, "error"    # Landroidx/compose/ui/graphics/painter/Painter;
    .param p3, "fallback"    # Landroidx/compose/ui/graphics/painter/Painter;
    .param p4, "onLoading"    # Lkotlin/jvm/functions/Function1;
    .param p5, "onSuccess"    # Lkotlin/jvm/functions/Function1;
    .param p6, "onError"    # Lkotlin/jvm/functions/Function1;
    .param p7, "contentScale"    # Landroidx/compose/ui/layout/ContentScale;
    .param p8, "filterQuality"    # I
    .param p9, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p10, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroidx/compose/ui/graphics/painter/Painter;",
            "Landroidx/compose/ui/graphics/painter/Painter;",
            "Landroidx/compose/ui/graphics/painter/Painter;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcoil/compose/AsyncImagePainter$State$Loading;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcoil/compose/AsyncImagePainter$State$Success;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcoil/compose/AsyncImagePainter$State$Error;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/layout/ContentScale;",
            "I",
            "Landroidx/compose/runtime/Composer;",
            "II)",
            "Lcoil/compose/AsyncImagePainter;"
        }
    .end annotation

    move-object/from16 v10, p9

    move/from16 v13, p10

    move/from16 v0, p11

    const v1, 0x1fd2fd13

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const-string v2, "C(rememberAsyncImagePainter)P(4,8,1,2,6,7,5!,3:c#ui.graphics.FilterQuality)"

    invoke-static {v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_0

    .line 47
    const/4 p1, 0x0

    move-object v2, p1

    goto :goto_0

    .line 0
    :cond_0
    move-object v2, p1

    .line 47
    .end local p1    # "placeholder":Landroidx/compose/ui/graphics/painter/Painter;
    .local v2, "placeholder":Landroidx/compose/ui/graphics/painter/Painter;
    :goto_0
    and-int/lit8 p1, v0, 0x4

    if-eqz p1, :cond_1

    .line 48
    const/4 p1, 0x0

    move-object v3, p1

    .end local p2    # "error":Landroidx/compose/ui/graphics/painter/Painter;
    .local p1, "error":Landroidx/compose/ui/graphics/painter/Painter;
    goto :goto_1

    .line 47
    .end local p1    # "error":Landroidx/compose/ui/graphics/painter/Painter;
    .restart local p2    # "error":Landroidx/compose/ui/graphics/painter/Painter;
    :cond_1
    move-object/from16 v3, p2

    .line 48
    .end local p2    # "error":Landroidx/compose/ui/graphics/painter/Painter;
    .local v3, "error":Landroidx/compose/ui/graphics/painter/Painter;
    :goto_1
    and-int/lit8 p1, v0, 0x8

    if-eqz p1, :cond_2

    .line 49
    move-object p1, v3

    move-object v4, p1

    .end local p3    # "fallback":Landroidx/compose/ui/graphics/painter/Painter;
    .local p1, "fallback":Landroidx/compose/ui/graphics/painter/Painter;
    goto :goto_2

    .line 48
    .end local p1    # "fallback":Landroidx/compose/ui/graphics/painter/Painter;
    .restart local p3    # "fallback":Landroidx/compose/ui/graphics/painter/Painter;
    :cond_2
    move-object/from16 v4, p3

    .line 49
    .end local p3    # "fallback":Landroidx/compose/ui/graphics/painter/Painter;
    .local v4, "fallback":Landroidx/compose/ui/graphics/painter/Painter;
    :goto_2
    and-int/lit8 p1, v0, 0x10

    if-eqz p1, :cond_3

    .line 50
    const/4 p1, 0x0

    move-object v5, p1

    .end local p4    # "onLoading":Lkotlin/jvm/functions/Function1;
    .local p1, "onLoading":Lkotlin/jvm/functions/Function1;
    goto :goto_3

    .line 49
    .end local p1    # "onLoading":Lkotlin/jvm/functions/Function1;
    .restart local p4    # "onLoading":Lkotlin/jvm/functions/Function1;
    :cond_3
    move-object/from16 v5, p4

    .line 50
    .end local p4    # "onLoading":Lkotlin/jvm/functions/Function1;
    .local v5, "onLoading":Lkotlin/jvm/functions/Function1;
    :goto_3
    and-int/lit8 p1, v0, 0x20

    if-eqz p1, :cond_4

    .line 51
    const/4 p1, 0x0

    move-object v6, p1

    .end local p5    # "onSuccess":Lkotlin/jvm/functions/Function1;
    .local p1, "onSuccess":Lkotlin/jvm/functions/Function1;
    goto :goto_4

    .line 50
    .end local p1    # "onSuccess":Lkotlin/jvm/functions/Function1;
    .restart local p5    # "onSuccess":Lkotlin/jvm/functions/Function1;
    :cond_4
    move-object/from16 v6, p5

    .line 51
    .end local p5    # "onSuccess":Lkotlin/jvm/functions/Function1;
    .local v6, "onSuccess":Lkotlin/jvm/functions/Function1;
    :goto_4
    and-int/lit8 p1, v0, 0x40

    if-eqz p1, :cond_5

    .line 52
    const/4 p1, 0x0

    move-object v7, p1

    .end local p6    # "onError":Lkotlin/jvm/functions/Function1;
    .local p1, "onError":Lkotlin/jvm/functions/Function1;
    goto :goto_5

    .line 51
    .end local p1    # "onError":Lkotlin/jvm/functions/Function1;
    .restart local p6    # "onError":Lkotlin/jvm/functions/Function1;
    :cond_5
    move-object/from16 v7, p6

    .line 52
    .end local p6    # "onError":Lkotlin/jvm/functions/Function1;
    .local v7, "onError":Lkotlin/jvm/functions/Function1;
    :goto_5
    and-int/lit16 p1, v0, 0x80

    if-eqz p1, :cond_6

    .line 53
    sget-object p1, Landroidx/compose/ui/layout/ContentScale;->Companion:Landroidx/compose/ui/layout/ContentScale$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/layout/ContentScale$Companion;->getFit()Landroidx/compose/ui/layout/ContentScale;

    move-result-object p1

    move-object v8, p1

    .end local p7    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    .local p1, "contentScale":Landroidx/compose/ui/layout/ContentScale;
    goto :goto_6

    .line 52
    .end local p1    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    .restart local p7    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    :cond_6
    move-object/from16 v8, p7

    .line 53
    .end local p7    # "contentScale":Landroidx/compose/ui/layout/ContentScale;
    .local v8, "contentScale":Landroidx/compose/ui/layout/ContentScale;
    :goto_6
    and-int/lit16 p1, v0, 0x100

    if-eqz p1, :cond_7

    .line 54
    sget-object p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;->Companion:Landroidx/compose/ui/graphics/drawscope/DrawScope$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope$Companion;->getDefaultFilterQuality-f-v9h1I()I

    move-result p1

    move v9, p1

    .end local p8    # "filterQuality":I
    .local p1, "filterQuality":I
    goto :goto_7

    .line 53
    .end local p1    # "filterQuality":I
    .restart local p8    # "filterQuality":I
    :cond_7
    move/from16 v9, p8

    .line 54
    .end local p8    # "filterQuality":I
    .local v9, "filterQuality":I
    :goto_7
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 55
    const/4 p1, -0x1

    const-string v0, "coil.compose.rememberAsyncImagePainter (SingletonAsyncImagePainter.kt:54)"

    invoke-static {v1, v13, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 56
    :cond_8
    nop

    .line 57
    invoke-static {}, Lcoil/compose/LocalImageLoaderKt;->getLocalImageLoader()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p1

    const/4 v0, 0x6

    invoke-static {p1, v10, v0}, Lcoil/compose/ImageLoaderProvidableCompositionLocal;->getCurrent(Landroidx/compose/runtime/ProvidableCompositionLocal;Landroidx/compose/runtime/Composer;I)Lcoil/ImageLoader;

    move-result-object v1

    .line 58
    nop

    .line 59
    nop

    .line 60
    nop

    .line 61
    nop

    .line 62
    nop

    .line 63
    nop

    .line 64
    nop

    .line 65
    shl-int/lit8 p1, v13, 0x3

    const/high16 v0, 0x70000

    and-int/2addr p1, v0

    const v0, 0x9248

    or-int/2addr p1, v0

    shl-int/lit8 v0, v13, 0x3

    const/high16 v11, 0x380000

    and-int/2addr v0, v11

    or-int/2addr p1, v0

    shl-int/lit8 v0, v13, 0x3

    const/high16 v11, 0x1c00000

    and-int/2addr v0, v11

    or-int/2addr p1, v0

    shl-int/lit8 v0, v13, 0x3

    const/high16 v11, 0xe000000

    and-int/2addr v0, v11

    or-int/2addr p1, v0

    const/high16 v0, 0x70000000

    shl-int/lit8 v11, v13, 0x3

    and-int/2addr v0, v11

    or-int v11, p1, v0

    .line 55
    const/4 v12, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v12}, Lcoil/compose/AsyncImagePainterKt;->rememberAsyncImagePainter-3HmZ8SU(Ljava/lang/Object;Lcoil/ImageLoader;Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/painter/Painter;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/ContentScale;ILandroidx/compose/runtime/Composer;II)Lcoil/compose/AsyncImagePainter;

    move-result-object p1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_9
    invoke-interface/range {p9 .. p9}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    return-object p1
.end method
