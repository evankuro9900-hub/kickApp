.class public final Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoSurfaceTexture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NativeGLBlitHelper"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field private mTargetSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 273
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method public static create(JLorg/mozilla/gecko/gfx/GeckoSurface;II)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;
    .locals 0

    .line 279
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->nativeCreate(JLorg/mozilla/gecko/gfx/GeckoSurface;II)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;

    move-result-object p0

    .line 280
    iput-object p2, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->mTargetSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 281
    return-object p0
.end method

.method public static native nativeCreate(JLorg/mozilla/gecko/gfx/GeckoSurface;II)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;
.end method


# virtual methods
.method public native blit()V
.end method

.method public close()V
    .locals 1

    .line 293
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->disposeNative()V

    .line 294
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->mTargetSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    if-eqz v0, :cond_0

    .line 295
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->mTargetSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-virtual {v0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 296
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture$NativeGLBlitHelper;->mTargetSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 298
    :cond_0
    return-void
.end method

.method protected native disposeNative()V
.end method
