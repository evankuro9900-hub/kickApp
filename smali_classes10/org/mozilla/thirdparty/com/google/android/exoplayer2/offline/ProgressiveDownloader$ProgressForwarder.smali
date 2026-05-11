.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader$ProgressForwarder;
.super Ljava/lang/Object;
.source "ProgressiveDownloader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheUtil$ProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProgressForwarder"
.end annotation


# instance fields
.field private final progessListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;)V
    .locals 0
    .param p1, "progressListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader$ProgressForwarder;->progessListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;

    .line 109
    return-void
.end method


# virtual methods
.method public onProgress(JJJ)V
    .locals 7
    .param p1, "contentLength"    # J
    .param p3, "bytesCached"    # J
    .param p5, "newBytesCached"    # J

    .line 114
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    long-to-float v0, p3

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    long-to-float v1, p1

    div-float/2addr v0, v1

    goto :goto_1

    .line 115
    :cond_1
    :goto_0
    const/high16 v0, -0x40800000    # -1.0f

    .line 116
    :goto_1
    move v6, v0

    .line 117
    .local v6, "percentDownloaded":F
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader$ProgressForwarder;->progessListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;

    move-wide v2, p1

    move-wide v4, p3

    .end local p1    # "contentLength":J
    .end local p3    # "bytesCached":J
    .local v2, "contentLength":J
    .local v4, "bytesCached":J
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;->onProgress(JJF)V

    .line 118
    return-void
.end method
