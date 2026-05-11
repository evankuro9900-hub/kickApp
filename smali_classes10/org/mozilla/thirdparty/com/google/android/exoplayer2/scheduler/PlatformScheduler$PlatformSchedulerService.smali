.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler$PlatformSchedulerService;
.super Landroid/app/job/JobService;
.source "PlatformScheduler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PlatformSchedulerService"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 7
    .param p1, "params"    # Landroid/app/job/JobParameters;

    .line 127
    const-string v0, "PlatformSchedulerService started"

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler;->access$000(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 129
    .local v0, "extras":Landroid/os/PersistableBundle;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;

    const-string v2, "requirements"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;-><init>(I)V

    .line 130
    .local v1, "requirements":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;
    invoke-virtual {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/Requirements;->checkRequirements(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 131
    const-string v2, "Requirements are met"

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler;->access$000(Ljava/lang/String;)V

    .line 132
    const-string v2, "service_action"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 133
    .local v2, "serviceAction":Ljava/lang/String;
    const-string v3, "service_package"

    invoke-virtual {v0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 134
    .local v3, "servicePackage":Ljava/lang/String;
    new-instance v4, Landroid/content/Intent;

    .line 135
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 136
    .local v4, "intent":Landroid/content/Intent;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Starting service action: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " package: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler;->access$000(Ljava/lang/String;)V

    .line 137
    invoke-static {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 138
    .end local v2    # "serviceAction":Ljava/lang/String;
    .end local v3    # "servicePackage":Ljava/lang/String;
    .end local v4    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 139
    :cond_0
    const-string v2, "Requirements are not met"

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler;->access$000(Ljava/lang/String;)V

    .line 140
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/PlatformScheduler$PlatformSchedulerService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 142
    :goto_0
    const/4 v2, 0x0

    return v2
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 1
    .param p1, "params"    # Landroid/app/job/JobParameters;

    .line 147
    const/4 v0, 0x0

    return v0
.end method
