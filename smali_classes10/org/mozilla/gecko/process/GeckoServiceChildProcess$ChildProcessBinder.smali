.class public Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;
.super Lorg/mozilla/gecko/process/IChildProcess$Stub;
.source "GeckoServiceChildProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ChildProcessBinder"
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;-><init>()V

    return-void
.end method

.method private closeFds([Landroid/os/ParcelFileDescriptor;)V
    .locals 5

    .line 178
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 180
    :try_start_0
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    goto :goto_1

    .line 181
    :catch_0
    move-exception v2

    .line 182
    const-string v3, "ServiceChildProcess"

    const-string v4, "Failed to close File Descriptors."

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 178
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 185
    :cond_0
    return-void
.end method


# virtual methods
.method public crash()V
    .locals 0

    .line 159
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->crash()V

    .line 160
    return-void
.end method

.method public getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
    .locals 2

    .line 164
    const-string v0, "ServiceChildProcess"

    const-string v1, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public getPid()I
    .locals 1

    .line 79
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    return v0
.end method

.method public getSurfaceAllocator(I)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 1

    .line 172
    const-string p1, "ServiceChildProcess"

    const-string v0, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process."

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I
    .locals 8

    .line 93
    move-object/from16 v0, p8

    const-class v1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;

    monitor-enter v1

    .line 94
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 95
    const-string p1, "ServiceChildProcess"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "This process belongs to a different GeckoRuntime owner: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " process: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->closeFds([Landroid/os/ParcelFileDescriptor;)V

    .line 104
    monitor-exit v1

    const/4 p1, 0x2

    return p1

    .line 106
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsProcessManager()Lorg/mozilla/gecko/process/IProcessManager;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 107
    const-string p1, "ServiceChildProcess"

    const-string p2, "Child process already started"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->closeFds([Landroid/os/ParcelFileDescriptor;)V

    .line 109
    monitor-exit v1

    const/4 p1, 0x1

    return p1

    .line 111
    :cond_1
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsProcessManager(Lorg/mozilla/gecko/process/IProcessManager;)V

    .line 112
    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsOwnerProcessId(Ljava/lang/String;)V

    .line 113
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    array-length p1, v0

    new-array v7, p1, [I

    .line 116
    const/4 p1, 0x0

    move p2, p1

    :goto_0
    array-length v1, v0

    if-ge p2, v1, :cond_2

    .line 117
    aget-object v1, v0, p2

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    aput v1, v7, p2

    .line 116
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 120
    :cond_2
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;

    move-object v1, p0

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    move-object v2, p7

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;-><init>(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;[I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 153
    sget-object p2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->STARTED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsState(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;)V

    .line 154
    return p1

    .line 113
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
