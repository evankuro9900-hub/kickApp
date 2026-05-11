.class public Lorg/mozilla/geckoview/GeckoDisplay;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;,
        Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;,
        Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 36
    return-void
.end method

.method private static getKeyboardHeight(Landroidx/core/view/WindowInsetsCompat;)I
    .locals 2

    .line 538
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    .line 539
    invoke-virtual {p0}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    .line 540
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 541
    return v0

    .line 545
    :cond_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    .line 546
    if-nez v1, :cond_1

    .line 547
    return v0

    .line 549
    :cond_1
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v1, p0

    return v1

    .line 552
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_3

    .line 553
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroidx/core/graphics/Insets;->bottom:I

    return p0

    .line 556
    :cond_3
    invoke-virtual {p0}, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsets()Landroidx/core/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroidx/core/graphics/Insets;->bottom:I

    return p0
.end method


# virtual methods
.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 323
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoDisplay;->screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->capture()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public safeAreaInsetsChanged(IIII)V
    .locals 1

    .line 248
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 250
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 251
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->onSafeAreaInsetsChanged(IIII)V

    .line 253
    :cond_0
    return-void
.end method

.method public screenOriginChanged(II)V
    .locals 1

    .line 230
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 232
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 233
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    .line 235
    :cond_0
    return-void
.end method

.method public screenshot()Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 2

    .line 534
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-object v0
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 266
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 268
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 269
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setDynamicToolbarMaxHeight(I)V

    .line 271
    :cond_0
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 284
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 286
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 287
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFixedBottomOffset(I)V

    .line 289
    :cond_0
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 303
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 304
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->shouldPinOnScreen()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public surfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 1

    .line 196
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 198
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 199
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 201
    :cond_0
    return-void
.end method

.method public surfaceDestroyed()V
    .locals 1

    .line 212
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 214
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v0

    if-ne v0, p0, :cond_0

    .line 215
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 217
    :cond_0
    return-void
.end method

.method public windowInsetsChanged(Landroidx/core/view/WindowInsetsCompat;)V
    .locals 1

    .line 566
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 568
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoDisplay;->getKeyboardHeight(Landroidx/core/view/WindowInsetsCompat;)I

    move-result p1

    .line 570
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 571
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onKeyboardHeight(I)V

    .line 573
    :cond_0
    return-void
.end method
