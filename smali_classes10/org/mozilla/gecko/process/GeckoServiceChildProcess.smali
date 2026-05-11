.class public Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.super Landroid/app/Service;
.source "GeckoServiceChildProcess.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;,
        Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ServiceChildProcess"

.field private static sOwnerProcessId:Ljava/lang/String;

.field private static sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

.field private static sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;


# instance fields
.field private final mBinder:Landroid/os/Binder;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sOwnerProcessId:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsProcessManager()Lorg/mozilla/gecko/process/IProcessManager;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsOwnerProcessId(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sOwnerProcessId:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsProcessManager(Lorg/mozilla/gecko/process/IProcessManager;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsState(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 42
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 192
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->createBinder()Landroid/os/Binder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->mBinder:Landroid/os/Binder;

    return-void
.end method

.method private static getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 48
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/gecko/process/IProcessManager;->getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_0

    .line 49
    :catch_0
    move-exception v0

    move-object p0, v0

    .line 50
    const-string p1, "ServiceChildProcess"

    const-string p2, "Cannot get editable"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 52
    :goto_0
    return-void
.end method

.method public static getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 214
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    invoke-interface {v0}, Lorg/mozilla/gecko/process/IProcessManager;->getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected createBinder()Landroid/os/Binder;
    .locals 1

    .line 189
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;-><init>()V

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 204
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->stopSelf()V

    .line 205
    sget-object p1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->BOUND:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object p1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 206
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->mBinder:Landroid/os/Binder;

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 56
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCreate"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 59
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    .line 60
    const-string v1, ", process name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    :cond_0
    const-string v1, "ServiceChildProcess"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    if-ne v0, v1, :cond_1

    .line 70
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->CREATED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 72
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setApplicationContext(Landroid/content/Context;)V

    .line 73
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->launch()Z

    .line 74
    return-void

    .line 67
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Cannot reuse process %s: %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onDestroy()V
    .locals 2

    .line 196
    const-string v0, "ServiceChildProcess"

    const-string v1, "Destroying GeckoServiceChildProcess"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->DESTROYED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 198
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 199
    return-void
.end method
