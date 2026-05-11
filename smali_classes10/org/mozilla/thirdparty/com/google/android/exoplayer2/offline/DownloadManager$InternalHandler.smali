.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;
.super Landroid/os/Handler;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "InternalHandler"
.end annotation


# static fields
.field private static final UPDATE_PROGRESS_INTERVAL_MS:I = 0x1388


# instance fields
.field private activeDownloadTaskCount:I

.field private final activeTasks:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;",
            ">;"
        }
    .end annotation
.end field

.field private final downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

.field private final downloaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;

.field private final downloads:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;"
        }
    .end annotation
.end field

.field private downloadsPaused:Z

.field private final mainHandler:Landroid/os/Handler;

.field private maxParallelDownloads:I

.field private minRetryCount:I

.field private notMetRequirements:I

.field public released:Z

.field private final thread:Landroid/os/HandlerThread;


# direct methods
.method public static synthetic $r8$lambda$6XgeX1C8SNxELlqmtFjanXnkgrU(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)I
    .locals 0

    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->compareStartTimes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/os/HandlerThread;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;Landroid/os/Handler;IIZ)V
    .locals 1
    .param p1, "thread"    # Landroid/os/HandlerThread;
    .param p2, "downloadIndex"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;
    .param p3, "downloaderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;
    .param p4, "mainHandler"    # Landroid/os/Handler;
    .param p5, "maxParallelDownloads"    # I
    .param p6, "minRetryCount"    # I
    .param p7, "downloadsPaused"    # Z

    .line 673
    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 674
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->thread:Landroid/os/HandlerThread;

    .line 675
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    .line 676
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;

    .line 677
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    .line 678
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->maxParallelDownloads:I

    .line 679
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->minRetryCount:I

    .line 680
    iput-boolean p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadsPaused:Z

    .line 681
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    .line 682
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    .line 683
    return-void
.end method

.method private addDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;I)V
    .locals 13
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p2, "stopReason"    # I

    .line 843
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownload(Ljava/lang/String;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v0

    .line 844
    .local v0, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 845
    .local v5, "nowMs":J
    if-eqz v0, :cond_0

    .line 846
    invoke-static {v0, p1, p2, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->mergeRequest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-object v3, p1

    move v11, p2

    goto :goto_1

    .line 848
    :cond_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 851
    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move v4, v1

    const-wide/16 v9, -0x1

    const/4 v12, 0x0

    move-wide v7, v5

    move-object v3, p1

    move v11, p2

    .end local p1    # "request":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .end local p2    # "stopReason":I
    .local v3, "request":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .local v11, "stopReason":I
    invoke-direct/range {v2 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJJJII)V

    .line 848
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 858
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 859
    return-void
.end method

.method private canDownloadsRun()Z
    .locals 1

    .line 1153
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadsPaused:Z

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->notMetRequirements:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static compareStartTimes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)I
    .locals 4
    .param p0, "first"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p1, "second"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1228
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->compareLong(JJ)I

    move-result v0

    return v0
.end method

.method private static copyDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .locals 12
    .param p0, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p1, "state"    # I

    .line 1216
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    .line 1220
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->contentLength:J

    const/4 v10, 0x0

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->progress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    const/4 v9, 0x0

    move v2, p1

    .end local p1    # "state":I
    .local v2, "state":I
    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJJJIILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;)V

    .line 1216
    return-object v0
.end method

.method private getDownload(Ljava/lang/String;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .locals 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "loadFromIndex"    # Z

    .line 1191
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownloadIndex(Ljava/lang/String;)I

    move-result v0

    .line 1192
    .local v0, "index":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1193
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    return-object v1

    .line 1195
    :cond_0
    if-eqz p2, :cond_1

    .line 1197
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->getDownload(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 1198
    :catch_0
    move-exception v1

    .line 1199
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to load download: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DownloadManager"

    invoke-static {v3, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1202
    .end local v1    # "e":Ljava/io/IOException;
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method private getDownloadIndex(Ljava/lang/String;)I
    .locals 3
    .param p1, "id"    # Ljava/lang/String;

    .line 1206
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1207
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1208
    .local v1, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1209
    return v0

    .line 1206
    .end local v1    # "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1212
    .end local v0    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method private initialize(I)V
    .locals 7
    .param p1, "notMetRequirements"    # I

    .line 750
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->notMetRequirements:I

    .line 751
    const/4 v0, 0x0

    .line 753
    .local v0, "cursor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->setDownloadingStatesToQueued()V

    .line 754
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    const/4 v3, 0x7

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x5

    filled-new-array {v1, v4, v5, v6, v3}, [I

    move-result-object v3

    .line 755
    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->getDownloads([I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;

    move-result-object v2

    move-object v0, v2

    .line 757
    :goto_0
    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 758
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;->getDownload()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 764
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 760
    :catch_0
    move-exception v2

    .line 761
    .local v2, "e":Ljava/io/IOException;
    :try_start_1
    const-string v3, "DownloadManager"

    const-string v4, "Failed to load index."

    invoke-static {v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 762
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 764
    .end local v2    # "e":Ljava/io/IOException;
    :cond_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 765
    nop

    .line 768
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 769
    .local v2, "downloadsForMessage":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v3, v1, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 770
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 771
    return-void

    .line 764
    .end local v2    # "downloadsForMessage":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 765
    throw v1
.end method

.method private onContentLengthChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)V
    .locals 14
    .param p1, "task"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1030
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    .line 1031
    .local v0, "downloadId":Ljava/lang/String;
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)J

    move-result-wide v8

    .line 1032
    .local v8, "contentLength":J
    nop

    .line 1033
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownload(Ljava/lang/String;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1034
    .local v13, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    iget-wide v1, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->contentLength:J

    cmp-long v1, v8, v1

    if-eqz v1, :cond_1

    const-wide/16 v1, -0x1

    cmp-long v1, v8, v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1037
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget-object v2, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget v3, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    iget-wide v4, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    .line 1042
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget v10, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->stopReason:I

    iget v11, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->failureReason:I

    iget-object v12, v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->progress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJJJIILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;)V

    .line 1037
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1047
    return-void

    .line 1035
    :cond_1
    :goto_0
    return-void
.end method

.method private onDownloadTaskStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Ljava/lang/Throwable;)V
    .locals 13
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p2, "finalError"    # Ljava/lang/Throwable;

    .line 1092
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 1095
    if-nez p2, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    :goto_0
    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    .line 1097
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->contentLength:J

    iget v9, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->stopReason:I

    .line 1100
    const/4 v12, 0x0

    if-nez p2, :cond_1

    move v10, v12

    goto :goto_1

    :cond_1
    const/4 v10, 0x1

    :goto_1
    iget-object v11, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->progress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJJJIILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;)V

    move-object p1, v0

    .line 1103
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownloadIndex(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1106
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1109
    goto :goto_2

    .line 1107
    :catch_0
    move-exception v0

    .line 1108
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "DownloadManager"

    const-string v2, "Failed to update index."

    invoke-static {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1110
    .end local v0    # "e":Ljava/io/IOException;
    :goto_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, p1, v12, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;ZLjava/util/List;)V

    .line 1112
    .local v0, "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1113
    return-void
.end method

.method private onRemoveTaskStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 5
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1116
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    const/4 v1, 0x7

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 1117
    nop

    .line 1118
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->stopReason:I

    if-nez v0, :cond_0

    const/4 v2, 0x0

    .line 1117
    :cond_0
    invoke-direct {p0, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1119
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    goto :goto_1

    .line 1121
    :cond_1
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownloadIndex(Ljava/lang/String;)I

    move-result v0

    .line 1122
    .local v0, "removeIndex":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1124
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-interface {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->removeDownload(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1127
    goto :goto_0

    .line 1125
    :catch_0
    move-exception v1

    .line 1126
    .local v1, "e":Ljava/io/IOException;
    const-string v3, "DownloadManager"

    const-string v4, "Failed to remove from database"

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1128
    .end local v1    # "e":Ljava/io/IOException;
    :goto_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, p1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;ZLjava/util/List;)V

    .line 1130
    .local v1, "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    const/4 v3, 0x2

    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 1132
    .end local v0    # "removeIndex":I
    .end local v1    # "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    :goto_1
    return-void
.end method

.method private onTaskStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)V
    .locals 5
    .param p1, "task"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1050
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    .line 1051
    .local v0, "downloadId":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1053
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v1

    .line 1054
    .local v1, "isRemove":Z
    if-nez v1, :cond_0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeDownloadTaskCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeDownloadTaskCount:I

    if-nez v2, :cond_0

    .line 1055
    const/16 v2, 0xb

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->removeMessages(I)V

    .line 1058
    :cond_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1059
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 1060
    return-void

    .line 1063
    :cond_1
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Ljava/lang/Throwable;

    move-result-object v2

    .line 1064
    .local v2, "finalError":Ljava/lang/Throwable;
    if-eqz v2, :cond_2

    .line 1065
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Task failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DownloadManager"

    invoke-static {v4, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1068
    :cond_2
    nop

    .line 1069
    const/4 v3, 0x0

    invoke-direct {p0, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownload(Ljava/lang/String;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1070
    .local v3, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    sparse-switch v4, :sswitch_data_0

    .line 1085
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-direct {v4}, Ljava/lang/IllegalStateException;-><init>()V

    throw v4

    .line 1077
    :sswitch_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1078
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->onRemoveTaskStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 1079
    goto :goto_0

    .line 1072
    :sswitch_1
    xor-int/lit8 v4, v1, 0x1

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1073
    invoke-direct {p0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->onDownloadTaskStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Ljava/lang/Throwable;)V

    .line 1074
    nop

    .line 1088
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 1089
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x5 -> :sswitch_0
        0x7 -> :sswitch_0
    .end sparse-switch
.end method

.method private putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .locals 8
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1166
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1167
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownloadIndex(Ljava/lang/String;)I

    move-result v0

    .line 1168
    .local v0, "changedIndex":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1169
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1170
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_2

    .line 1172
    :cond_1
    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    cmp-long v1, v4, v6

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    .line 1173
    .local v2, "needsSort":Z
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1174
    if-eqz v2, :cond_3

    .line 1175
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1179
    .end local v2    # "needsSort":Z
    :cond_3
    :goto_2
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1182
    goto :goto_3

    .line 1180
    :catch_0
    move-exception v1

    .line 1181
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "DownloadManager"

    const-string v4, "Failed to update index."

    invoke-static {v2, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1183
    .end local v1    # "e":Ljava/io/IOException;
    :goto_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, p1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;ZLjava/util/List;)V

    .line 1185
    .local v1, "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    const/4 v3, 0x2

    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 1186
    return-object p1
.end method

.method private putDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .locals 1
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p2, "state"    # I

    .line 1159
    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    const/4 v0, 0x4

    if-eq p2, v0, :cond_0

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 1161
    invoke-static {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->copyDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v0

    return-object v0
.end method

.method private release()V
    .locals 4

    .line 902
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 903
    .local v1, "task":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->cancel(Z)V

    .line 904
    .end local v1    # "task":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    goto :goto_0

    .line 906
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->setDownloadingStatesToQueued()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 909
    goto :goto_1

    .line 907
    :catch_0
    move-exception v0

    .line 908
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "DownloadManager"

    const-string v3, "Failed to update index."

    invoke-static {v1, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 910
    .end local v0    # "e":Ljava/io/IOException;
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 911
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 912
    monitor-enter p0

    .line 913
    :try_start_1
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->released:Z

    .line 914
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 915
    monitor-exit p0

    .line 916
    return-void

    .line 915
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private removeAllDownloads()V
    .locals 6

    .line 872
    const-string v0, "DownloadManager"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 873
    .local v1, "terminalDownloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    const/4 v3, 0x4

    const/4 v4, 0x3

    filled-new-array {v4, v3}, [I

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->getDownloads([I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 874
    .local v2, "cursor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;
    :goto_0
    :try_start_1
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 875
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;->getDownload()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 877
    :cond_0
    if-eqz v2, :cond_1

    :try_start_2
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 879
    .end local v2    # "cursor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;
    :cond_1
    goto :goto_2

    .line 873
    .restart local v2    # "cursor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;
    :catchall_0
    move-exception v3

    if-eqz v2, :cond_2

    :try_start_3
    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "terminalDownloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    :cond_2
    :goto_1
    throw v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 877
    .end local v2    # "cursor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;
    .restart local v1    # "terminalDownloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    :catch_0
    move-exception v2

    .line 878
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "Failed to load downloads."

    invoke-static {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 880
    .end local v2    # "e":Ljava/io/IOException;
    :goto_2
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x5

    if-ge v2, v3, :cond_3

    .line 881
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    invoke-static {v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->copyDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 880
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 883
    .end local v2    # "i":I
    :cond_3
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .line 886
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    .line 883
    if-ge v2, v3, :cond_4

    .line 884
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->copyDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 883
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 886
    .end local v2    # "i":I
    :cond_4
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v5, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 888
    :try_start_5
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->setStatesToRemoving()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 891
    goto :goto_5

    .line 889
    :catch_1
    move-exception v2

    .line 890
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "Failed to update index."

    invoke-static {v0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 892
    .end local v2    # "e":Ljava/io/IOException;
    :goto_5
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 893
    .local v0, "updateList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 894
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    .line 895
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;ZLjava/util/List;)V

    .line 896
    .local v3, "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 893
    .end local v3    # "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 898
    .end local v2    # "i":I
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 899
    return-void
.end method

.method private removeDownload(Ljava/lang/String;)V
    .locals 3
    .param p1, "id"    # Ljava/lang/String;

    .line 862
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownload(Ljava/lang/String;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v0

    .line 863
    .local v0, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    if-nez v0, :cond_0

    .line 864
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to remove nonexistent download: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DownloadManager"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 865
    return-void

    .line 867
    :cond_0
    const/4 v1, 0x5

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 868
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 869
    return-void
.end method

.method private setDownloadsPaused(Z)V
    .locals 0
    .param p1, "downloadsPaused"    # Z

    .line 774
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadsPaused:Z

    .line 775
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 776
    return-void
.end method

.method private setMaxParallelDownloads(I)V
    .locals 0
    .param p1, "maxParallelDownloads"    # I

    .line 834
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->maxParallelDownloads:I

    .line 835
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 836
    return-void
.end method

.method private setMinRetryCount(I)V
    .locals 0
    .param p1, "minRetryCount"    # I

    .line 839
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->minRetryCount:I

    .line 840
    return-void
.end method

.method private setNotMetRequirements(I)V
    .locals 0
    .param p1, "notMetRequirements"    # I

    .line 779
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->notMetRequirements:I

    .line 780
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 781
    return-void
.end method

.method private setStopReason(Ljava/lang/String;I)V
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "stopReason"    # I

    .line 784
    const-string v0, "DownloadManager"

    if-nez p1, :cond_1

    .line 785
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 786
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    invoke-direct {p0, v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setStopReason(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)V

    .line 785
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 790
    .end local v1    # "i":I
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->setStopReason(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 791
    :catch_0
    move-exception v1

    .line 792
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "Failed to set manual stop reason"

    invoke-static {v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 793
    .end local v1    # "e":Ljava/io/IOException;
    :goto_1
    goto :goto_2

    .line 795
    :cond_1
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->getDownload(Ljava/lang/String;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object v1

    .line 796
    .local v1, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    if-eqz v1, :cond_2

    .line 797
    invoke-direct {p0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setStopReason(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)V

    goto :goto_2

    .line 801
    :cond_2
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->setStopReason(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 804
    goto :goto_2

    .line 802
    :catch_1
    move-exception v2

    .line 803
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to set manual stop reason: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 807
    .end local v1    # "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .end local v2    # "e":Ljava/io/IOException;
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncTasks()V

    .line 808
    return-void
.end method

.method private setStopReason(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)V
    .locals 13
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p2, "stopReason"    # I

    .line 811
    if-nez p2, :cond_1

    .line 812
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 813
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move v10, p2

    goto :goto_2

    .line 812
    :cond_0
    move v10, p2

    goto :goto_2

    .line 815
    :cond_1
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->stopReason:I

    if-eq p2, v0, :cond_4

    .line 816
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    .line 817
    .local v0, "state":I
    if-eqz v0, :cond_3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    goto :goto_0

    :cond_2
    move v3, v0

    goto :goto_1

    .line 818
    :cond_3
    :goto_0
    const/4 v0, 0x1

    move v3, v0

    .line 820
    .end local v0    # "state":I
    .local v3, "state":I
    :goto_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-wide v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    .line 825
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->contentLength:J

    const/4 v11, 0x0

    iget-object v12, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->progress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    move v10, p2

    .end local p2    # "stopReason":I
    .local v10, "stopReason":I
    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJJJIILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;)V

    .line 820
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    goto :goto_2

    .line 815
    .end local v3    # "state":I
    .end local v10    # "stopReason":I
    .restart local p2    # "stopReason":I
    :cond_4
    move v10, p2

    .line 831
    .end local p2    # "stopReason":I
    .restart local v10    # "stopReason":I
    :goto_2
    return-void
.end method

.method private syncDownloadingDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)V
    .locals 1
    .param p1, "activeTask"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p3, "accumulatingDownloadTaskCount"    # I

    .line 995
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 996
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->canDownloadsRun()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->maxParallelDownloads:I

    if-lt p3, v0, :cond_1

    .line 997
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 998
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->cancel(Z)V

    .line 1000
    :cond_1
    return-void
.end method

.method private syncQueuedDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .locals 10
    .param p1, "activeTask"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 962
    if-eqz p1, :cond_0

    .line 965
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 966
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->cancel(Z)V

    .line 967
    return-object p1

    .line 970
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->canDownloadsRun()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeDownloadTaskCount:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->maxParallelDownloads:I

    if-lt v0, v1, :cond_1

    goto :goto_0

    .line 975
    :cond_1
    const/4 v0, 0x2

    invoke-direct {p0, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->putDownloadWithState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    move-result-object p2

    .line 976
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;

    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;->createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    move-result-object v4

    .line 977
    .local v4, "downloader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->progress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->minRetryCount:I

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object v8, p0

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$1;)V

    .line 985
    .end local p1    # "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .local v2, "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeDownloadTaskCount:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeDownloadTaskCount:I

    if-nez p1, :cond_2

    .line 987
    const/16 p1, 0xb

    const-wide/16 v0, 0x1388

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 989
    :cond_2
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->start()V

    .line 990
    return-object v2

    .line 971
    .end local v2    # "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .end local v4    # "downloader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    .restart local p1    # "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    :cond_3
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private syncRemovingDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 10
    .param p1, "activeTask"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1003
    if-eqz p1, :cond_1

    .line 1004
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1006
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->cancel(Z)V

    .line 1010
    :cond_0
    return-void

    .line 1014
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloaderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;

    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;->createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    move-result-object v4

    .line 1015
    .local v4, "downloader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    iget-object v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v5, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->progress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->minRetryCount:I

    const/4 v9, 0x0

    const/4 v6, 0x1

    move-object v8, p0

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$1;)V

    .line 1023
    .end local p1    # "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    .local v2, "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->start()V

    .line 1025
    return-void
.end method

.method private syncStoppedDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)V
    .locals 1
    .param p1, "activeTask"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 952
    if-eqz p1, :cond_0

    .line 954
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 955
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->cancel(Z)V

    .line 957
    :cond_0
    return-void
.end method

.method private syncTasks()V
    .locals 5

    .line 921
    const/4 v0, 0x0

    .line 922
    .local v0, "accumulatingDownloadTaskCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 923
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 924
    .local v2, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 925
    .local v3, "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    packed-switch v4, :pswitch_data_0

    .line 943
    :pswitch_0
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-direct {v4}, Ljava/lang/IllegalStateException;-><init>()V

    throw v4

    .line 938
    :pswitch_1
    invoke-direct {p0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncRemovingDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 939
    goto :goto_1

    .line 933
    :pswitch_2
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    invoke-direct {p0, v3, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncDownloadingDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;I)V

    .line 935
    goto :goto_1

    .line 927
    :pswitch_3
    invoke-direct {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncStoppedDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)V

    .line 928
    goto :goto_1

    .line 930
    :pswitch_4
    invoke-direct {p0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->syncQueuedDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    move-result-object v3

    .line 931
    nop

    .line 945
    :goto_1
    if-eqz v3, :cond_0

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 946
    add-int/lit8 v0, v0, 0x1

    .line 922
    .end local v2    # "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .end local v3    # "activeTask":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 949
    .end local v1    # "i":I
    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private updateProgress()V
    .locals 5

    .line 1137
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1138
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloads:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 1139
    .local v1, "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 1141
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;->putDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1144
    goto :goto_1

    .line 1142
    :catch_0
    move-exception v2

    .line 1143
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "DownloadManager"

    const-string v4, "Failed to update index."

    invoke-static {v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1137
    .end local v1    # "download":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .end local v2    # "e":Ljava/io/IOException;
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1147
    .end local v0    # "i":I
    :cond_1
    const/16 v0, 0xb

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 1148
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "message"    # Landroid/os/Message;

    .line 687
    const/4 v0, 0x1

    .line 688
    .local v0, "processedExternalMessage":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    .line 742
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 739
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->release()V

    .line 740
    return-void

    .line 736
    :pswitch_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->updateProgress()V

    .line 737
    return-void

    .line 732
    :pswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 733
    .local v1, "task":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->onContentLengthChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)V

    .line 734
    return-void

    .line 727
    .end local v1    # "task":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    :pswitch_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 728
    .restart local v1    # "task":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->onTaskStopped(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)V

    .line 729
    const/4 v0, 0x0

    .line 730
    goto :goto_1

    .line 724
    .end local v1    # "task":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    :pswitch_4
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->removeAllDownloads()V

    .line 725
    goto :goto_1

    .line 720
    :pswitch_5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 721
    .local v1, "id":Ljava/lang/String;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->removeDownload(Ljava/lang/String;)V

    .line 722
    goto :goto_1

    .line 715
    .end local v1    # "id":Ljava/lang/String;
    :pswitch_6
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 716
    .local v1, "request":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    iget v3, p1, Landroid/os/Message;->arg1:I

    .line 717
    .local v3, "stopReason":I
    invoke-direct {p0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->addDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;I)V

    .line 718
    goto :goto_1

    .line 711
    .end local v1    # "request":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .end local v3    # "stopReason":I
    :pswitch_7
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 712
    .local v1, "minRetryCount":I
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setMinRetryCount(I)V

    .line 713
    goto :goto_1

    .line 707
    .end local v1    # "minRetryCount":I
    :pswitch_8
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 708
    .local v1, "maxParallelDownloads":I
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setMaxParallelDownloads(I)V

    .line 709
    goto :goto_1

    .line 702
    .end local v1    # "maxParallelDownloads":I
    :pswitch_9
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 703
    .local v1, "id":Ljava/lang/String;
    iget v3, p1, Landroid/os/Message;->arg1:I

    .line 704
    .restart local v3    # "stopReason":I
    invoke-direct {p0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setStopReason(Ljava/lang/String;I)V

    .line 705
    goto :goto_1

    .line 698
    .end local v1    # "id":Ljava/lang/String;
    .end local v3    # "stopReason":I
    :pswitch_a
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 699
    .local v1, "notMetRequirements":I
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setNotMetRequirements(I)V

    .line 700
    goto :goto_1

    .line 694
    .end local v1    # "notMetRequirements":I
    :pswitch_b
    iget v1, p1, Landroid/os/Message;->arg1:I

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 695
    .local v1, "downloadsPaused":Z
    :goto_0
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->setDownloadsPaused(Z)V

    .line 696
    goto :goto_1

    .line 690
    .end local v1    # "downloadsPaused":Z
    :pswitch_c
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 691
    .local v1, "notMetRequirements":I
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->initialize(I)V

    .line 692
    nop

    .line 744
    .end local v1    # "notMetRequirements":I
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->mainHandler:Landroid/os/Handler;

    .line 745
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->activeTasks:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    .line 746
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 747
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
