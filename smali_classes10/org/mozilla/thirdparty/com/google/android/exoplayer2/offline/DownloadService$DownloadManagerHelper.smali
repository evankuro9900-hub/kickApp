.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadManagerHelper"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

.field private downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

.field private final foregroundAllowed:Z

.field private final scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

.field private final serviceClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p3, "foregroundAllowed"    # Z
    .param p4, "scheduler"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;",
            "Z",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;",
            ">;)V"
        }
    .end annotation

    .line 918
    .local p5, "serviceClass":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 919
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    .line 920
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 921
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->foregroundAllowed:Z

    .line 922
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    .line 923
    iput-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceClass:Ljava/lang/Class;

    .line 924
    invoke-virtual {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->addListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Listener;)V

    .line 925
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->updateScheduler()V

    .line 926
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/content/Context;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p3, "x2"    # Z
    .param p4, "x3"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;
    .param p5, "x4"    # Ljava/lang/Class;
    .param p6, "x5"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$1;

    .line 904
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;Ljava/lang/Class;)V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    .line 904
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    return-object v0
.end method

.method private restartService()V
    .locals 3

    .line 1016
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->foregroundAllowed:Z

    .line 1023
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    .line 1016
    if-eqz v0, :cond_0

    .line 1017
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceClass:Ljava/lang/Class;

    const-string v2, "com.google.android.exoplayer.downloadService.action.RESTART"

    invoke-static {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$900(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1018
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 1019
    .end local v0    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 1023
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceClass:Ljava/lang/Class;

    const-string v2, "com.google.android.exoplayer.downloadService.action.INIT"

    invoke-static {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$900(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1024
    .restart local v0    # "intent":Landroid/content/Intent;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1029
    nop

    .end local v0    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 1025
    :catch_0
    move-exception v0

    .line 1028
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v1, "DownloadService"

    const-string v2, "Failed to restart DownloadService (process is idle)."

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1031
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method

.method private serviceMayNeedRestart()Z
    .locals 1

    .line 1012
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method private updateScheduler()V
    .locals 5

    .line 1034
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    if-nez v0, :cond_0

    .line 1035
    return-void

    .line 1037
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isWaitingForRequirements()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1038
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1039
    .local v0, "servicePackage":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getRequirements()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    move-result-object v1

    .line 1040
    .local v1, "requirements":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    const-string v3, "com.google.android.exoplayer.downloadService.action.RESTART"

    invoke-interface {v2, v1, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;->schedule(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 1041
    .local v2, "success":Z
    if-nez v2, :cond_1

    .line 1042
    const-string v3, "DownloadService"

    const-string v4, "Scheduling downloads failed."

    invoke-static {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1044
    .end local v0    # "servicePackage":Ljava/lang/String;
    .end local v1    # "requirements":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    .end local v2    # "success":Z
    :cond_1
    goto :goto_0

    .line 1045
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;->cancel()Z

    .line 1047
    :goto_0
    return-void
.end method


# virtual methods
.method public attachService(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 2
    .param p1, "downloadService"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 929
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 930
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 931
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 937
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    .line 938
    invoke-virtual {v0, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    .line 941
    :cond_1
    return-void
.end method

.method public detachService(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 1
    .param p1, "downloadService"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 944
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 945
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 946
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->isWaitingForRequirements()Z

    move-result v0

    if-nez v0, :cond_1

    .line 947
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->scheduler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Scheduler;->cancel()Z

    .line 949
    :cond_1
    return-void
.end method

.method synthetic lambda$attachService$0$org-mozilla-thirdparty-com-google-android-exoplayer2-offline-DownloadService$DownloadManagerHelper(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 1
    .param p1, "downloadService"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    .line 939
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getCurrentDownloads()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Ljava/util/List;)V

    return-void
.end method

.method public onDownloadChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 2
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 962
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_0

    .line 963
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    invoke-static {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 965
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceMayNeedRestart()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$500(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 970
    const-string v0, "DownloadService"

    const-string v1, "DownloadService wasn\'t running. Restarting."

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 971
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->restartService()V

    .line 973
    :cond_1
    return-void
.end method

.method public onDownloadRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V
    .locals 1
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "download"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    .line 977
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_0

    .line 978
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    invoke-static {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;)V

    .line 980
    :cond_0
    return-void
.end method

.method public final onIdle(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V
    .locals 1
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 984
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_0

    .line 985
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    .line 987
    :cond_0
    return-void
.end method

.method public onInitialized(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;)V
    .locals 2
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;

    .line 955
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    if-eqz v0, :cond_0

    .line 956
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->downloadService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getCurrentDownloads()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;Ljava/util/List;)V

    .line 958
    :cond_0
    return-void
.end method

.method public onWaitingForRequirementsChanged(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;Z)V
    .locals 3
    .param p1, "downloadManager"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
    .param p2, "waitingForRequirements"    # Z

    .line 992
    if-nez p2, :cond_1

    .line 993
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getDownloadsPaused()Z

    move-result v0

    if-nez v0, :cond_1

    .line 994
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->serviceMayNeedRestart()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 998
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;->getCurrentDownloads()Ljava/util/List;

    move-result-object v0

    .line 999
    .local v0, "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1000
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;->state:I

    if-nez v2, :cond_0

    .line 1001
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->restartService()V

    .line 1002
    goto :goto_1

    .line 999
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1006
    .end local v0    # "downloads":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;>;"
    .end local v1    # "i":I
    :cond_1
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->updateScheduler()V

    .line 1007
    return-void
.end method
