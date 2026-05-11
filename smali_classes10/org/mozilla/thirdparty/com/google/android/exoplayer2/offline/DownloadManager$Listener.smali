.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public onDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 94
    return-void
.end method

.method public onDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 102
    return-void
.end method

.method public onDownloadsPausedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Z)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "downloadsPaused"    # Z

    .line 86
    return-void
.end method

.method public onIdle(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 109
    return-void
.end method

.method public onInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 76
    return-void
.end method

.method public onRequirementsStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;I)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "requirements"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    .param p3, "notMetRequirements"    # I

    .line 122
    return-void
.end method

.method public onWaitingForRequirementsChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Z)V
    .locals 0
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "waitingForRequirements"    # Z

    .line 135
    return-void
.end method
