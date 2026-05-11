.class Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SessionMagnifierP"
.end annotation


# instance fields
.field private final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mMagnifier:Landroid/widget/Magnifier;

.field private mView:Landroid/view/View;

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 212
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 260
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 262
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    if-nez v0, :cond_0

    .line 263
    return-void

    .line 266
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    invoke-virtual {v0}, Landroid/widget/Magnifier;->dismiss()V

    .line 267
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 268
    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 217
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 219
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    return-object v0
.end method

.method public setView(Landroid/view/View;)V
    .locals 1

    .line 225
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 227
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    invoke-virtual {v0}, Landroid/widget/Magnifier;->dismiss()V

    .line 229
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 231
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    .line 232
    return-void
.end method

.method public show(Landroid/graphics/PointF;)V
    .locals 2

    .line 237
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 239
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 240
    return-void

    .line 242
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    if-nez v0, :cond_1

    .line 243
    new-instance v0, Landroid/widget/Magnifier;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/widget/Magnifier;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    .line 246
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    instance-of v0, v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    if-eqz v0, :cond_2

    .line 247
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    check-cast v0, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 248
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->getMagnifiableSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->setMagnifierSurface(Landroid/view/Surface;)V

    .line 250
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mMagnifier:Landroid/widget/Magnifier;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/widget/Magnifier;->show(FF)V

    .line 251
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    instance-of p1, p1, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    if-eqz p1, :cond_3

    .line 252
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;->mView:Landroid/view/View;

    check-cast p1, Lorg/mozilla/gecko/MagnifiableSurfaceView;

    .line 253
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/MagnifiableSurfaceView;->setMagnifierSurface(Landroid/view/Surface;)V

    .line 255
    :cond_3
    return-void
.end method
