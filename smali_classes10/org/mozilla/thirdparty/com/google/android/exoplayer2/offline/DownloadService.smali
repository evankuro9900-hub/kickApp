.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;
    }
.end annotation


# static fields
.field public static final ACTION_ADD_DOWNLOAD:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.ADD_DOWNLOAD"

.field public static final ACTION_INIT:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.INIT"

.field public static final ACTION_PAUSE_DOWNLOADS:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.PAUSE_DOWNLOADS"

.field public static final ACTION_REMOVE_ALL_DOWNLOADS:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.REMOVE_ALL_DOWNLOADS"

.field public static final ACTION_REMOVE_DOWNLOAD:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.REMOVE_DOWNLOAD"

.field private static final ACTION_RESTART:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.RESTART"

.field public static final ACTION_RESUME_DOWNLOADS:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.RESUME_DOWNLOADS"

.field public static final ACTION_SET_REQUIREMENTS:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.SET_REQUIREMENTS"

.field public static final ACTION_SET_STOP_REASON:Ljava/lang/String; = "com.google.android.exoplayer.downloadService.action.SET_STOP_REASON"

.field public static final DEFAULT_FOREGROUND_NOTIFICATION_UPDATE_INTERVAL:J = 0x3e8L

.field public static final FOREGROUND_NOTIFICATION_ID_NONE:I = 0x0

.field public static final KEY_CONTENT_ID:Ljava/lang/String; = "content_id"

.field public static final KEY_DOWNLOAD_REQUEST:Ljava/lang/String; = "download_request"

.field public static final KEY_FOREGROUND:Ljava/lang/String; = "foreground"

.field public static final KEY_REQUIREMENTS:Ljava/lang/String; = "requirements"

.field public static final KEY_STOP_REASON:Ljava/lang/String; = "stop_reason"

.field private static final TAG:Ljava/lang/String; = "DownloadService"

.field private static final downloadManagerHelpers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final channelDescriptionResourceId:I

.field private final channelId:Ljava/lang/String;

.field private final channelNameResourceId:I

.field private downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

.field private final foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

.field private isDestroyed:Z

.field private isStopped:Z

.field private lastStartId:I

.field private startedInForeground:Z

.field private taskRemoved:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 174
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManagerHelpers:Ljava/util/HashMap;

    return-void
.end method

.method protected constructor <init>(I)V
    .locals 2
    .param p1, "foregroundNotificationId"    # I

    .line 203
    const-wide/16 v0, 0x3e8

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;-><init>(IJ)V

    .line 204
    return-void
.end method

.method protected constructor <init>(IJ)V
    .locals 7
    .param p1, "foregroundNotificationId"    # I
    .param p2, "foregroundNotificationUpdateInterval"    # J

    .line 217
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    .end local p1    # "foregroundNotificationId":I
    .end local p2    # "foregroundNotificationUpdateInterval":J
    .local v1, "foregroundNotificationId":I
    .local v2, "foregroundNotificationUpdateInterval":J
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;-><init>(IJLjava/lang/String;II)V

    .line 223
    return-void
.end method

.method protected constructor <init>(IJLjava/lang/String;I)V
    .locals 7
    .param p1, "foregroundNotificationId"    # I
    .param p2, "foregroundNotificationUpdateInterval"    # J
    .param p4, "channelId"    # Ljava/lang/String;
    .param p5, "channelNameResourceId"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 232
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    move v5, p5

    .end local p1    # "foregroundNotificationId":I
    .end local p2    # "foregroundNotificationUpdateInterval":J
    .end local p4    # "channelId":Ljava/lang/String;
    .end local p5    # "channelNameResourceId":I
    .local v1, "foregroundNotificationId":I
    .local v2, "foregroundNotificationUpdateInterval":J
    .local v4, "channelId":Ljava/lang/String;
    .local v5, "channelNameResourceId":I
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;-><init>(IJLjava/lang/String;II)V

    .line 238
    return-void
.end method

.method protected constructor <init>(IJLjava/lang/String;II)V
    .locals 1
    .param p1, "foregroundNotificationId"    # I
    .param p2, "foregroundNotificationUpdateInterval"    # J
    .param p4, "channelId"    # Ljava/lang/String;
    .param p5, "channelNameResourceId"    # I
    .param p6, "channelDescriptionResourceId"    # I

    .line 267
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 268
    if-nez p1, :cond_0

    .line 269
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    .line 270
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelId:Ljava/lang/String;

    .line 271
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelNameResourceId:I

    .line 272
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelDescriptionResourceId:I

    goto :goto_0

    .line 274
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;IJ)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    .line 277
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelId:Ljava/lang/String;

    .line 278
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelNameResourceId:I

    .line 279
    iput p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelDescriptionResourceId:I

    .line 281
    :goto_0
    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 40
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    return-object v0
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Ljava/util/List;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;
    .param p1, "x1"    # Ljava/util/List;

    .line 40
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->notifyDownloads(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 40
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->notifyDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    return-void
.end method

.method static synthetic access$500(I)Z
    .locals 1
    .param p0, "x0"    # I

    .line 40
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->needsStartedService(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 40
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->notifyDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    return-void
.end method

.method static synthetic access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 40
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->stop()V

    return-void
.end method

.method static synthetic access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 40
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isStopped()Z

    move-result v0

    return v0
.end method

.method static synthetic access$900(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1
    .param p0, "x0"    # Landroid/content/Context;
    .param p1, "x1"    # Ljava/lang/Class;
    .param p2, "x2"    # Ljava/lang/String;

    .line 40
    invoke-static {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static buildAddDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IZ)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "downloadRequest"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p3, "stopReason"    # I
    .param p4, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;",
            "IZ)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 317
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.ADD_DOWNLOAD"

    invoke-static {p0, p1, v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 318
    const-string v1, "download_request"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 319
    const-string/jumbo v1, "stop_reason"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 317
    return-object v0
.end method

.method public static buildAddDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Z)Landroid/content/Intent;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "downloadRequest"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;",
            "Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 297
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildAddDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IZ)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static buildPauseDownloadsIntent(Landroid/content/Context;Ljava/lang/Class;Z)Landroid/content/Intent;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 373
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.PAUSE_DOWNLOADS"

    invoke-static {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static buildRemoveAllDownloadsIntent(Landroid/content/Context;Ljava/lang/Class;Z)Landroid/content/Intent;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 347
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.REMOVE_ALL_DOWNLOADS"

    invoke-static {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static buildRemoveDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Ljava/lang/String;",
            "Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 333
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.REMOVE_DOWNLOAD"

    invoke-static {p0, p1, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 334
    const-string v1, "content_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 333
    return-object v0
.end method

.method public static buildResumeDownloadsIntent(Landroid/content/Context;Ljava/lang/Class;Z)Landroid/content/Intent;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 360
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.RESUME_DOWNLOADS"

    invoke-static {p0, p1, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static buildSetRequirementsIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;Z)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "requirements"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;",
            "Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 413
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.SET_REQUIREMENTS"

    invoke-static {p0, p1, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 414
    const-string v1, "requirements"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 413
    return-object v0
.end method

.method public static buildSetStopReasonIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;IZ)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "stopReason"    # I
    .param p4, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Ljava/lang/String;",
            "IZ)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 393
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.SET_STOP_REASON"

    invoke-static {p0, p1, v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 394
    const-string v1, "content_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 395
    const-string/jumbo v1, "stop_reason"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 393
    return-object v0
.end method

.method private static getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 845
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private static getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Ljava/lang/String;",
            "Z)",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 840
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "foreground"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private isStopped()Z
    .locals 1

    .line 817
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isStopped:Z

    return v0
.end method

.method private static needsStartedService(I)Z
    .locals 1
    .param p0, "state"    # I

    .line 833
    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private notifyDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 2
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 792
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->onDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 793
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v0, :cond_1

    .line 794
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->needsStartedService(I)Z

    move-result v0

    .line 797
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    .line 794
    if-eqz v0, :cond_0

    .line 795
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->startPeriodicUpdates()V

    goto :goto_0

    .line 797
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->invalidate()V

    .line 800
    :cond_1
    :goto_0
    return-void
.end method

.method private notifyDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 1
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 809
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->onDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 810
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v0, :cond_0

    .line 811
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->invalidate()V

    .line 813
    :cond_0
    return-void
.end method

.method private notifyDownloads(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;)V"
        }
    .end annotation

    .line 775
    .local p1, "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v0, :cond_1

    .line 776
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 777
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->needsStartedService(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 778
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->startPeriodicUpdates()V

    .line 779
    goto :goto_1

    .line 776
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 783
    .end local v0    # "i":I
    :cond_1
    :goto_1
    return-void
.end method

.method public static sendAddDownload(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IZ)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "downloadRequest"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p3, "stopReason"    # I
    .param p4, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;",
            "IZ)V"
        }
    .end annotation

    .line 450
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildAddDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;IZ)Landroid/content/Intent;

    move-result-object v0

    .line 451
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 452
    return-void
.end method

.method public static sendAddDownload(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "downloadRequest"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;",
            "Z)V"
        }
    .end annotation

    .line 430
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildAddDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Z)Landroid/content/Intent;

    move-result-object v0

    .line 431
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 432
    return-void
.end method

.method public static sendPauseDownloads(Landroid/content/Context;Ljava/lang/Class;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;Z)V"
        }
    .end annotation

    .line 503
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildPauseDownloadsIntent(Landroid/content/Context;Ljava/lang/Class;Z)Landroid/content/Intent;

    move-result-object v0

    .line 504
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 505
    return-void
.end method

.method public static sendRemoveAllDownloads(Landroid/content/Context;Ljava/lang/Class;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;Z)V"
        }
    .end annotation

    .line 477
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildRemoveAllDownloadsIntent(Landroid/content/Context;Ljava/lang/Class;Z)Landroid/content/Intent;

    move-result-object v0

    .line 478
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 479
    return-void
.end method

.method public static sendRemoveDownload(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 464
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildRemoveDownloadIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 465
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 466
    return-void
.end method

.method public static sendResumeDownloads(Landroid/content/Context;Ljava/lang/Class;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;Z)V"
        }
    .end annotation

    .line 490
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildResumeDownloadsIntent(Landroid/content/Context;Ljava/lang/Class;Z)Landroid/content/Intent;

    move-result-object v0

    .line 491
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 492
    return-void
.end method

.method public static sendSetRequirements(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "requirements"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    .param p3, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;",
            "Z)V"
        }
    .end annotation

    .line 541
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildSetRequirementsIntent(Landroid/content/Context;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;Z)Landroid/content/Intent;

    move-result-object v0

    .line 542
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 543
    return-void
.end method

.method public static sendSetStopReason(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;IZ)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "stopReason"    # I
    .param p4, "foreground"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;",
            "Ljava/lang/String;",
            "IZ)V"
        }
    .end annotation

    .line 523
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->buildSetStopReasonIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;IZ)Landroid/content/Intent;

    move-result-object v0

    .line 524
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startService(Landroid/content/Context;Landroid/content/Intent;Z)V

    .line 525
    return-void
.end method

.method public static start(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;)V"
        }
    .end annotation

    .line 553
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.INIT"

    invoke-static {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 554
    return-void
.end method

.method public static startForeground(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;)V"
        }
    .end annotation

    .line 566
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    const-string v0, "com.google.android.exoplayer.downloadService.action.INIT"

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getIntent(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 567
    .local v0, "intent":Landroid/content/Intent;
    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 568
    return-void
.end method

.method private static startService(Landroid/content/Context;Landroid/content/Intent;Z)V
    .locals 0
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "foreground"    # Z

    .line 849
    if-eqz p2, :cond_0

    .line 850
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 852
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 854
    :goto_0
    return-void
.end method

.method private stop()V
    .locals 2

    .line 821
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v0, :cond_0

    .line 822
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->stopPeriodicUpdates()V

    .line 824
    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->taskRemoved:Z

    if-eqz v0, :cond_1

    .line 825
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->stopSelf()V

    .line 826
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isStopped:Z

    goto :goto_0

    .line 828
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isStopped:Z

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->lastStartId:I

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->stopSelfResult(I)Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isStopped:Z

    .line 830
    :goto_0
    return-void
.end method


# virtual methods
.method protected abstract getDownloadManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
.end method

.method protected abstract getForegroundNotification(Ljava/util/List;)Landroid/app/Notification;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;",
            ">;)",
            "Landroid/app/Notification;"
        }
    .end annotation
.end method

.method protected abstract getScheduler()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;
.end method

.method protected final invalidateForegroundNotification()V
    .locals 1

    .line 743
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 744
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->invalidate()V

    .line 746
    :cond_0
    return-void
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 703
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public onCreate()V
    .locals 11

    .line 572
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 573
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelId:Ljava/lang/String;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelNameResourceId:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->channelDescriptionResourceId:I

    const/4 v3, 0x2

    invoke-static {p0, v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NotificationUtil;->createNotificationChannel(Landroid/content/Context;Ljava/lang/String;III)V

    .line 580
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    .line 581
    .local v9, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManagerHelpers:Ljava/util/HashMap;

    invoke-virtual {v0, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    .line 582
    .local v0, "downloadManagerHelper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;
    if-nez v0, :cond_3

    .line 583
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move v7, v1

    .line 584
    .local v7, "foregroundAllowed":Z
    if-eqz v7, :cond_2

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getScheduler()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    move-result-object v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    move-object v8, v1

    .line 585
    .local v8, "scheduler":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getDownloadManager()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 586
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->resumeDownloads()V

    .line 587
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    .line 589
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$1;)V

    move-object v0, v4

    .line 590
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManagerHelpers:Ljava/util/HashMap;

    invoke-virtual {v1, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 591
    .end local v7    # "foregroundAllowed":Z
    .end local v8    # "scheduler":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;
    goto :goto_2

    .line 592
    :cond_3
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 594
    :goto_2
    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->attachService(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    .line 595
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 688
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isDestroyed:Z

    .line 689
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManagerHelpers:Ljava/util/HashMap;

    .line 690
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    .line 691
    .local v0, "downloadManagerHelper":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;
    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->detachService(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    .line 692
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v1, :cond_0

    .line 693
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->stopPeriodicUpdates()V

    .line 695
    :cond_0
    return-void
.end method

.method protected onDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 756
    return-void
.end method

.method protected onDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 0
    .param p1, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 767
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 9
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 599
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->lastStartId:I

    .line 600
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->taskRemoved:Z

    .line 601
    const/4 v1, 0x0

    .line 602
    .local v1, "intentAction":Ljava/lang/String;
    const/4 v2, 0x0

    .line 603
    .local v2, "contentId":Ljava/lang/String;
    const-string v3, "com.google.android.exoplayer.downloadService.action.RESTART"

    const/4 v4, 0x1

    if-eqz p1, :cond_2

    .line 604
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 605
    const-string v5, "content_id"

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 606
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startedInForeground:Z

    .line 607
    const-string v6, "foreground"

    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    move v6, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v6, v4

    :goto_1
    or-int/2addr v5, v6

    iput-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startedInForeground:Z

    .line 610
    :cond_2
    if-nez v1, :cond_3

    .line 611
    const-string v1, "com.google.android.exoplayer.downloadService.action.INIT"

    .line 613
    :cond_3
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 614
    .local v5, "downloadManager":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    :cond_4
    goto :goto_2

    :sswitch_0
    const-string v3, "com.google.android.exoplayer.downloadService.action.REMOVE_DOWNLOAD"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x3

    goto :goto_3

    :sswitch_1
    const-string v3, "com.google.android.exoplayer.downloadService.action.INIT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v3, v0

    goto :goto_3

    :sswitch_2
    const-string v3, "com.google.android.exoplayer.downloadService.action.SET_STOP_REASON"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x7

    goto :goto_3

    :sswitch_3
    const-string v3, "com.google.android.exoplayer.downloadService.action.PAUSE_DOWNLOADS"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x6

    goto :goto_3

    :sswitch_4
    const-string v3, "com.google.android.exoplayer.downloadService.action.SET_REQUIREMENTS"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x8

    goto :goto_3

    :sswitch_5
    const-string v3, "com.google.android.exoplayer.downloadService.action.REMOVE_ALL_DOWNLOADS"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x4

    goto :goto_3

    :sswitch_6
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v3, v4

    goto :goto_3

    :sswitch_7
    const-string v3, "com.google.android.exoplayer.downloadService.action.RESUME_DOWNLOADS"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x5

    goto :goto_3

    :sswitch_8
    const-string v3, "com.google.android.exoplayer.downloadService.action.ADD_DOWNLOAD"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x2

    goto :goto_3

    :goto_2
    const/4 v3, -0x1

    :goto_3
    const-string/jumbo v6, "stop_reason"

    const-string v7, "DownloadService"

    packed-switch v3, :pswitch_data_0

    .line 665
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignored unrecognized action: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 656
    :pswitch_0
    nop

    .line 657
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Intent;

    const-string v6, "requirements"

    invoke-virtual {v3, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    .line 658
    .local v3, "requirements":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    if-nez v3, :cond_5

    .line 659
    const-string v6, "Ignored SET_REQUIREMENTS: Missing requirements extra"

    invoke-static {v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 661
    :cond_5
    invoke-virtual {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->setRequirements(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;)V

    .line 663
    goto :goto_4

    .line 647
    .end local v3    # "requirements":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    :pswitch_1
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Intent;

    invoke-virtual {v3, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 648
    const-string v3, "Ignored SET_STOP_REASON: Missing stop_reason extra"

    invoke-static {v7, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 650
    :cond_6
    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 651
    .local v3, "stopReason":I
    invoke-virtual {v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->setStopReason(Ljava/lang/String;I)V

    .line 653
    .end local v3    # "stopReason":I
    goto :goto_4

    .line 644
    :pswitch_2
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->pauseDownloads()V

    .line 645
    goto :goto_4

    .line 641
    :pswitch_3
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->resumeDownloads()V

    .line 642
    goto :goto_4

    .line 638
    :pswitch_4
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->removeAllDownloads()V

    .line 639
    goto :goto_4

    .line 631
    :pswitch_5
    if-nez v2, :cond_7

    .line 632
    const-string v3, "Ignored REMOVE_DOWNLOAD: Missing content_id extra"

    invoke-static {v7, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 634
    :cond_7
    invoke-virtual {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->removeDownload(Ljava/lang/String;)V

    .line 636
    goto :goto_4

    .line 621
    :pswitch_6
    nop

    .line 622
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Intent;

    const-string v8, "download_request"

    invoke-virtual {v3, v8}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 623
    .local v3, "downloadRequest":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    if-nez v3, :cond_8

    .line 624
    const-string v6, "Ignored ADD_DOWNLOAD: Missing download_request extra"

    invoke-static {v7, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 626
    :cond_8
    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 627
    .local v6, "stopReason":I
    invoke-virtual {v5, v3, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->addDownload(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;I)V

    .line 629
    .end local v6    # "stopReason":I
    goto :goto_4

    .line 618
    .end local v3    # "downloadRequest":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    :pswitch_7
    nop

    .line 669
    :goto_4
    sget v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v6, 0x1a

    if-lt v3, v6, :cond_9

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->startedInForeground:Z

    if-eqz v3, :cond_9

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    if-eqz v3, :cond_9

    .line 671
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->foregroundNotificationUpdater:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$ForegroundNotificationUpdater;->showNotificationIfNotAlready()V

    .line 674
    :cond_9
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->isStopped:Z

    .line 675
    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 676
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->stop()V

    .line 678
    :cond_a
    return v4

    nop

    :sswitch_data_0
    .sparse-switch
        -0x731c5e7b -> :sswitch_8
        -0x378de948 -> :sswitch_7
        -0x33ed2c70 -> :sswitch_6
        -0x26c690ef -> :sswitch_5
        -0x718ab14 -> :sswitch_4
        0xb642643 -> :sswitch_3
        0x2806a145 -> :sswitch_2
        0x3c89ff0f -> :sswitch_1
        0x5c3d4a84 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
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

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1
    .param p1, "rootIntent"    # Landroid/content/Intent;

    .line 683
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->taskRemoved:Z

    .line 684
    return-void
.end method
