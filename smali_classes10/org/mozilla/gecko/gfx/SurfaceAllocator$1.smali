.class Lorg/mozilla/gecko/gfx/SurfaceAllocator$1;
.super Ljava/lang/Object;
.source "SurfaceAllocator.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/gfx/SurfaceAllocator;->ensureConnection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 3

    .line 48
    const-string v0, "SurfaceAllocator"

    const-string v1, "RemoteSurfaceAllocator died"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 53
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->-$$Nest$sfgetsSurfaces()Landroid/util/LongSparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 54
    invoke-static {}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->-$$Nest$sfgetsSurfaces()Landroid/util/LongSparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-virtual {v2}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 53
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 56
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->-$$Nest$sfgetsSurfaces()Landroid/util/LongSparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 57
    const/4 v1, 0x0

    invoke-static {v1}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->-$$Nest$sfputsAllocator(Lorg/mozilla/gecko/gfx/ISurfaceAllocator;)V

    .line 58
    monitor-exit v0

    .line 59
    return-void

    .line 58
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
