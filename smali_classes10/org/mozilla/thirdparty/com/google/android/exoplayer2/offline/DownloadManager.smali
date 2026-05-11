.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
    }
.end annotation


# static fields
.field public static final DEFAULT_MAX_PARALLEL_DOWNLOADS:I = 0x3

.field public static final DEFAULT_MIN_RETRY_COUNT:I = 0x5

.field public static final DEFAULT_REQUIREMENTS:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

.field private static final MSG_ADD_DOWNLOAD:I = 0x6

.field private static final MSG_CONTENT_LENGTH_CHANGED:I = 0xa

.field private static final MSG_DOWNLOAD_UPDATE:I = 0x2

.field private static final MSG_INITIALIZE:I = 0x0

.field private static final MSG_INITIALIZED:I = 0x0

.field private static final MSG_PROCESSED:I = 0x1

.field private static final MSG_RELEASE:I = 0xc

.field private static final MSG_REMOVE_ALL_DOWNLOADS:I = 0x8

.field private static final MSG_REMOVE_DOWNLOAD:I = 0x7

.field private static final MSG_SET_DOWNLOADS_PAUSED:I = 0x1

.field private static final MSG_SET_MAX_PARALLEL_DOWNLOADS:I = 0x4

.field private static final MSG_SET_MIN_RETRY_COUNT:I = 0x5

.field private static final MSG_SET_NOT_MET_REQUIREMENTS:I = 0x2

.field private static final MSG_SET_STOP_REASON:I = 0x3

.field private static final MSG_TASK_STOPPED:I = 0x9

.field private static final MSG_UPDATE_PROGRESS:I = 0xb

.field private static final TAG:Ljava/lang/String; = "DownloadManager"


# instance fields
.field private activeTaskCount:I

.field private final context:Landroid/content/Context;

.field private final downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

.field private downloads:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;"
        }
    .end annotation
.end field

.field private downloadsPaused:Z

.field private initialized:Z

.field private final internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

.field private final listeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private final mainHandler:Landroid/os/Handler;

.field private maxParallelDownloads:I

.field private minRetryCount:I

.field private notMetRequirements:I

.field private pendingMessages:I

.field private final requirementsListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$Listener;

.field private requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

.field private waitingForRequirements:Z


# direct methods
.method public static synthetic $r8$lambda$X0Mm4rBXU4uaa-6GURbwcXv-dz0(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->onRequirementsStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ltbCJ5bCZU-Z1n5JfyZkYHAym_8(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Landroid/os/Message;)Z
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->handleMainMessage(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 143
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;-><init>(I)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->DEFAULT_REQUIREMENTS:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "databaseProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;
    .param p3, "cache"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;
    .param p4, "upstreamFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 197
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloadIndex;

    invoke-direct {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloadIndex;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;)V

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;

    invoke-direct {v2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;)V

    .line 201
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "downloadIndex"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;
    .param p3, "downloaderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->context:Landroid/content/Context;

    .line 213
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    .line 215
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->maxParallelDownloads:I

    .line 216
    const/4 v0, 0x5

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->minRetryCount:I

    .line 217
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadsPaused:Z

    .line 218
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    .line 219
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 222
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->createHandler(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object v6

    .line 223
    .local v6, "mainHandler":Landroid/os/Handler;
    iput-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->mainHandler:Landroid/os/Handler;

    .line 224
    new-instance v3, Landroid/os/HandlerThread;

    const-string v1, "DownloadManager file i/o"

    invoke-direct {v3, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 225
    .local v3, "internalThread":Landroid/os/HandlerThread;
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    .line 226
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->maxParallelDownloads:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->minRetryCount:I

    iget-boolean v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadsPaused:Z

    move-object v4, p2

    move-object v5, p3

    .end local p2    # "downloadIndex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;
    .end local p3    # "downloaderFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;
    .local v4, "downloadIndex":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;
    .local v5, "downloaderFactory":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;
    invoke-direct/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;-><init>(Landroid/os/HandlerThread;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;Landroid/os/Handler;IIZ)V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 237
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V

    .line 238
    .local p2, "requirementsListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$Listener;
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$Listener;

    .line 239
    new-instance p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->DEFAULT_REQUIREMENTS:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    invoke-direct {p3, p1, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$Listener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;)V

    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    .line 241
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-virtual {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->start()I

    move-result p3

    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    .line 243
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 244
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    .line 245
    const/4 v1, 0x0

    invoke-virtual {p3, v1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p3

    .line 246
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 247
    return-void
.end method

.method private handleMainMessage(Landroid/os/Message;)Z
    .locals 2
    .param p1, "message"    # Landroid/os/Message;

    .line 561
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 576
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 567
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;

    .line 568
    .local v0, "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->onDownloadUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;)V

    .line 569
    goto :goto_0

    .line 571
    .end local v0    # "update":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;
    :pswitch_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 572
    .local v0, "processedMessageCount":I
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 573
    .local v1, "activeTaskCount":I
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->onMessageProcessed(II)V

    .line 574
    goto :goto_0

    .line 563
    .end local v0    # "processedMessageCount":I
    .end local v1    # "activeTaskCount":I
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 564
    .local v0, "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->onInitialized(Ljava/util/List;)V

    .line 565
    nop

    .line 578
    .end local v0    # "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    :goto_0
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static mergeRequest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .locals 16
    .param p0, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p2, "stopReason"    # I
    .param p3, "nowMs"    # J

    .line 623
    move-object/from16 v0, p0

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    .line 628
    .local v1, "state":I
    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->isTerminalState()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->startTimeMs:J

    goto :goto_1

    :cond_1
    :goto_0
    move-wide/from16 v3, p3

    :goto_1
    move-wide v8, v3

    .line 629
    .local v8, "startTimeMs":J
    if-eq v1, v2, :cond_4

    const/4 v2, 0x7

    if-ne v1, v2, :cond_2

    goto :goto_2

    .line 631
    :cond_2
    if-eqz p2, :cond_3

    .line 632
    const/4 v1, 0x1

    move v7, v1

    goto :goto_3

    .line 634
    :cond_3
    const/4 v1, 0x0

    move v7, v1

    goto :goto_3

    .line 630
    :cond_4
    :goto_2
    const/4 v1, 0x7

    move v7, v1

    .line 636
    .end local v1    # "state":I
    .local v7, "state":I
    :goto_3
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 637
    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->copyWithMergedRequest(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    move-result-object v6

    const-wide/16 v12, -0x1

    const/4 v15, 0x0

    move/from16 v14, p2

    move-wide/from16 v10, p3

    invoke-direct/range {v5 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IJJJII)V

    .line 636
    return-object v5
.end method

.method private notifyWaitingForRequirementsChanged()V
    .locals 3

    .line 552
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 553
    .local v1, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->waitingForRequirements:Z

    invoke-interface {v1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onWaitingForRequirementsChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Z)V

    .line 554
    .end local v1    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_0

    .line 555
    :cond_0
    return-void
.end method

.method private onDownloadUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;)V
    .locals 4
    .param p1, "update"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;

    .line 594
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;->downloads:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    .line 595
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;->download:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 596
    .local v0, "updatedDownload":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->updateWaitingForRequirements()Z

    move-result v1

    .line 597
    .local v1, "waitingForRequirementsChanged":Z
    iget-boolean v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$DownloadUpdate;->isRemove:Z

    .line 602
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 597
    if-eqz v2, :cond_1

    .line 598
    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 599
    .local v3, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    invoke-interface {v3, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 600
    .end local v3    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_0

    :cond_0
    goto :goto_2

    .line 602
    :cond_1
    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 603
    .restart local v3    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    invoke-interface {v3, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 604
    .end local v3    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_1

    .line 606
    :cond_2
    :goto_2
    if-eqz v1, :cond_3

    .line 607
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notifyWaitingForRequirementsChanged()V

    .line 609
    :cond_3
    return-void
.end method

.method private onInitialized(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;)V"
        }
    .end annotation

    .line 582
    .local p1, "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->initialized:Z

    .line 583
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    .line 584
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->updateWaitingForRequirements()Z

    move-result v0

    .line 585
    .local v0, "waitingForRequirementsChanged":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 586
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    invoke-interface {v2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V

    .line 587
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_0

    .line 588
    :cond_0
    if-eqz v0, :cond_1

    .line 589
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notifyWaitingForRequirementsChanged()V

    .line 591
    :cond_1
    return-void
.end method

.method private onMessageProcessed(II)V
    .locals 2
    .param p1, "processedMessageCount"    # I
    .param p2, "activeTaskCount"    # I

    .line 612
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 613
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->activeTaskCount:I

    .line 614
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 615
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 616
    .local v1, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    invoke-interface {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onIdle(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V

    .line 617
    .end local v1    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_0

    .line 619
    :cond_0
    return-void
.end method

.method private onRequirementsStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;I)V
    .locals 4
    .param p1, "requirementsWatcher"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;
    .param p2, "notMetRequirements"    # I

    .line 519
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->getRequirements()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    move-result-object v0

    .line 520
    .local v0, "requirements":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    if-eq v1, p2, :cond_0

    .line 521
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    .line 522
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 523
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 524
    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    .line 525
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 527
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->updateWaitingForRequirements()Z

    move-result v1

    .line 528
    .local v1, "waitingForRequirementsChanged":Z
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 529
    .local v3, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    invoke-interface {v3, p0, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onRequirementsStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;I)V

    .line 530
    .end local v3    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_0

    .line 531
    :cond_1
    if-eqz v1, :cond_2

    .line 532
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notifyWaitingForRequirementsChanged()V

    .line 534
    :cond_2
    return-void
.end method

.method private setDownloadsPaused(Z)V
    .locals 3
    .param p1, "downloadsPaused"    # Z

    .line 499
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadsPaused:Z

    if-ne v0, p1, :cond_0

    .line 500
    return-void

    .line 502
    :cond_0
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadsPaused:Z

    .line 503
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 504
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 505
    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 506
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 507
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->updateWaitingForRequirements()Z

    move-result v0

    .line 508
    .local v0, "waitingForRequirementsChanged":Z
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 509
    .local v2, "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    invoke-interface {v2, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;->onDownloadsPausedChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Z)V

    .line 510
    .end local v2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;
    goto :goto_0

    .line 511
    :cond_1
    if-eqz v0, :cond_2

    .line 512
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notifyWaitingForRequirementsChanged()V

    .line 514
    :cond_2
    return-void
.end method

.method private updateWaitingForRequirements()Z
    .locals 3

    .line 537
    const/4 v0, 0x0

    .line 538
    .local v0, "waitingForRequirements":Z
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadsPaused:Z

    if-nez v1, :cond_1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    if-eqz v1, :cond_1

    .line 539
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 540
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    if-nez v2, :cond_0

    .line 541
    const/4 v0, 0x1

    .line 542
    goto :goto_1

    .line 539
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 546
    .end local v1    # "i":I
    :cond_1
    :goto_1
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->waitingForRequirements:Z

    if-eq v1, v0, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 547
    .local v1, "waitingForRequirementsChanged":Z
    :goto_2
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->waitingForRequirements:Z

    .line 548
    return v1
.end method


# virtual methods
.method public addDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;)V
    .locals 1
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 432
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->addDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;I)V

    .line 433
    return-void
.end method

.method public addDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;I)V
    .locals 3
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p2, "stopReason"    # I

    .line 443
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 444
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 445
    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 446
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 447
    return-void
.end method

.method public addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 283
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 284
    return-void
.end method

.method public getCurrentDownloads()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;"
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    return-object v0
.end method

.method public getDownloadIndex()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadIndex;
    .locals 1

    .line 375
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/WritableDownloadIndex;

    return-object v0
.end method

.method public getDownloadsPaused()Z
    .locals 1

    .line 389
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloadsPaused:Z

    return v0
.end method

.method public getMaxParallelDownloads()I
    .locals 1

    .line 327
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->maxParallelDownloads:I

    return v0
.end method

.method public getMinRetryCount()I
    .locals 1

    .line 352
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->minRetryCount:I

    return v0
.end method

.method public getNotMetRequirements()I
    .locals 1

    .line 307
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    return v0
.end method

.method public getRequirements()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    .locals 1

    .line 297
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->getRequirements()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    move-result-object v0

    return-object v0
.end method

.method public isIdle()Z
    .locals 1

    .line 260
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->activeTaskCount:I

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isInitialized()Z
    .locals 1

    .line 251
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->initialized:Z

    return v0
.end method

.method public isWaitingForRequirements()Z
    .locals 1

    .line 274
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->waitingForRequirements:Z

    return v0
.end method

.method public pauseDownloads()V
    .locals 1

    .line 408
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->setDownloadsPaused(Z)V

    .line 409
    return-void
.end method

.method public release()V
    .locals 4

    .line 470
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    monitor-enter v0

    .line 471
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    iget-boolean v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->released:Z

    if-eqz v1, :cond_0

    .line 472
    monitor-exit v0

    return-void

    .line 474
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->sendEmptyMessage(I)Z

    .line 475
    const/4 v1, 0x0

    .line 476
    .local v1, "wasInterrupted":Z
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    iget-boolean v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->released:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    .line 478
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 479
    :catch_0
    move-exception v2

    .line 480
    .local v2, "e":Ljava/lang/InterruptedException;
    const/4 v1, 0x1

    .line 481
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_1
    goto :goto_0

    .line 483
    :cond_1
    if-eqz v1, :cond_2

    .line 485
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 487
    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->mainHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 489
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->downloads:Ljava/util/List;

    .line 490
    const/4 v2, 0x0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 491
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->activeTaskCount:I

    .line 492
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->initialized:Z

    .line 493
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->notMetRequirements:I

    .line 494
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->waitingForRequirements:Z

    .line 495
    .end local v1    # "wasInterrupted":Z
    monitor-exit v0

    .line 496
    return-void

    .line 495
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public removeAllDownloads()V
    .locals 2

    .line 461
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 462
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 463
    return-void
.end method

.method public removeDownload(Ljava/lang/String;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/String;

    .line 455
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 456
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    const/4 v1, 0x7

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 457
    return-void
.end method

.method public removeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;)V
    .locals 1
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;

    .line 292
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->listeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 293
    return-void
.end method

.method public resumeDownloads()V
    .locals 1

    .line 400
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->setDownloadsPaused(Z)V

    .line 401
    return-void
.end method

.method public setMaxParallelDownloads(I)V
    .locals 3
    .param p1, "maxParallelDownloads"    # I

    .line 336
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 337
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->maxParallelDownloads:I

    if-ne v2, p1, :cond_1

    .line 338
    return-void

    .line 340
    :cond_1
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->maxParallelDownloads:I

    .line 341
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 342
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 343
    const/4 v2, 0x4

    invoke-virtual {v0, v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 344
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 345
    return-void
.end method

.method public setMinRetryCount(I)V
    .locals 3
    .param p1, "minRetryCount"    # I

    .line 362
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 363
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->minRetryCount:I

    if-ne v2, p1, :cond_1

    .line 364
    return-void

    .line 366
    :cond_1
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->minRetryCount:I

    .line 367
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 368
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 369
    const/4 v2, 0x5

    invoke-virtual {v0, v2, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 370
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 371
    return-void
.end method

.method public setRequirements(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;)V
    .locals 3
    .param p1, "requirements"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    .line 316
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->getRequirements()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 317
    return-void

    .line 319
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->stop()V

    .line 320
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$Listener;

    invoke-direct {v0, v1, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$Listener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    .line 321
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->start()I

    move-result v0

    .line 322
    .local v0, "notMetRequirements":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->requirementsWatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->onRequirementsStateChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;I)V

    .line 323
    return-void
.end method

.method public setStopReason(Ljava/lang/String;I)V
    .locals 3
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "stopReason"    # I

    .line 420
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pendingMessages:I

    .line 421
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 422
    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 423
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 424
    return-void
.end method
