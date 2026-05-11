.class final Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;
.super Ljava/lang/Object;
.source "CrashPullController.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/CrashPullController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CrashPullProxy"
.end annotation


# static fields
.field private static final CRASH_PULL_EVENT:Ljava/lang/String; = "GeckoView:RemoteSettingsCrashPull"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private registerListener()V
    .locals 4

    .line 71
    const-string v0, "CrashPull"

    const-string v1, "registerListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 73
    const-string v1, "GeckoView:CrashPullController.Delegate:Attached"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 74
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "GeckoView:RemoteSettingsCrashPull"

    aput-object v3, v1, v2

    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 75
    return-void
.end method

.method private unregisterListener()V
    .locals 4

    .line 78
    const-string v0, "CrashPull"

    const-string/jumbo v1, "unregisterListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "GeckoView:RemoteSettingsCrashPull"

    aput-object v3, v1, v2

    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 80
    return-void
.end method


# virtual methods
.method public declared-synchronized getDelegate()Lorg/mozilla/geckoview/CrashPullController$Delegate;
    .locals 1

    monitor-enter p0

    .line 67
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 67
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    monitor-enter p0

    .line 85
    :try_start_0
    const-string v0, "CrashPull"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    if-nez v0, :cond_1

    .line 88
    if-eqz p3, :cond_0

    .line 89
    const-string p1, "No delegate attached"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    :cond_0
    monitor-exit p0

    return-void

    .line 94
    :cond_1
    :try_start_1
    const-string p3, "GeckoView:RemoteSettingsCrashPull"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 95
    const-string p1, "crashIDs"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 96
    const-string p2, "CrashPull"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Adding crashIDs: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    if-eqz p1, :cond_2

    .line 98
    iget-object p2, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/CrashPullController$Delegate;->onCrashPull([Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 101
    :cond_2
    monitor-exit p0

    return-void

    .line 84
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized setDelegate(Lorg/mozilla/geckoview/CrashPullController$Delegate;)V
    .locals 1

    monitor-enter p0

    .line 52
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    .line 53
    monitor-exit p0

    return-void

    .line 55
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    if-eqz v0, :cond_1

    .line 56
    invoke-direct {p0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->unregisterListener()V

    .line 59
    :cond_1
    iput-object p1, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    .line 61
    iget-object p1, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    if-eqz p1, :cond_2

    .line 62
    invoke-direct {p0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->registerListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    :cond_2
    monitor-exit p0

    return-void

    .line 51
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
