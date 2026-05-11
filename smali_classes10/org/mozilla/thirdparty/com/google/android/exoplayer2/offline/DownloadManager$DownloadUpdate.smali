.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadUpdate"
.end annotation


# instance fields
.field public final download:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

.field public final downloads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;"
        }
    .end annotation
.end field

.field public final isRemove:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;ZLjava/util/List;)V
    .locals 0
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p2, "isRemove"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            "Z",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;)V"
        }
    .end annotation

    .line 1340
    .local p3, "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1341
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;->download:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1342
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;->isRemove:Z

    .line 1343
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;->downloads:Ljava/util/List;

    .line 1344
    return-void
.end method
