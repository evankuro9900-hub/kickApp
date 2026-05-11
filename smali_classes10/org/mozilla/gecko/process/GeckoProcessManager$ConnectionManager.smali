.class final Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ConnectionManager"
.end annotation


# instance fields
.field private final mContentConnections:Landroidx/collection/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArraySet<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentPids:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private mIsObservingNetwork:Z

.field private final mNonContentConnections:Landroidx/collection/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArrayMap<",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mNonStartedContentConnections:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;


# direct methods
.method public static synthetic $r8$lambda$8bm9wWWRT3bpPuVAmVCBqD-pKVg(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onBackground$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$nrshaMPqAsrv4YhWwY2_vcFY9YA(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onNetworkStateChange$3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$rJxfswzCG246OPR4B4RVssA3jbQ(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onForeground$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menableNetworkNotifications(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->enableNetworkNotifications()V

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 461
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 459
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 462
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    .line 463
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    .line 464
    new-instance v0, Landroidx/collection/ArraySet;

    invoke-direct {v0}, Landroidx/collection/ArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    .line 465
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 466
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/ServiceAllocator;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    .line 469
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 470
    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    goto :goto_0

    .line 472
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v1, "attachTo"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const-class v3, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-static {v0, v3, v1, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 475
    :goto_0
    return-void
.end method

.method private static native attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private enableNetworkNotifications()V
    .locals 1

    .line 478
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    if-eqz v0, :cond_0

    .line 479
    return-void

    .line 482
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mIsObservingNetwork:Z

    .line 486
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 491
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->observeNetworkNotifications()V

    .line 492
    return-void
.end method

.method private getContentConnectionForStart()Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 638
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 640
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 641
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object v0

    return-object v0

    .line 644
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 645
    sget-object v1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    .line 646
    return-object v0
.end method

.method private getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
    .locals 1

    .line 603
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 604
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 608
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    return-object p1

    .line 605
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Selector is not for content!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
    .locals 2

    .line 613
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V

    .line 614
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {p1, v0}, Landroidx/collection/ArraySet;->add(Ljava/lang/Object;)Z

    .line 616
    return-object v0
.end method

.method private getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 651
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 652
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 656
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 657
    if-nez v0, :cond_2

    .line 658
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_0

    .line 659
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V

    goto :goto_0

    .line 660
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_1

    .line 661
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V

    goto :goto_0

    .line 663
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 666
    :goto_0
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v1, p1, v0}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    :cond_2
    return-object v0

    .line 653
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Content processes not supported by this method"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$enableNetworkNotifications$0()V
    .locals 1

    .line 488
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->enableNotifications()V

    .line 489
    return-void
.end method

.method private synthetic lambda$onBackground$1()V
    .locals 0

    .line 502
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppBackgroundInternal()V

    return-void
.end method

.method private synthetic lambda$onForeground$2()V
    .locals 0

    .line 507
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppForegroundInternal()V

    return-void
.end method

.method private synthetic lambda$onNetworkStateChange$3(Z)V
    .locals 0

    .line 512
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onNetworkStateChangeInternal(Z)V

    return-void
.end method

.method private native observeNetworkNotifications()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private onAppBackgroundInternal()V
    .locals 2

    .line 519
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 521
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 522
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->onAppBackground()V

    .line 523
    goto :goto_0

    .line 524
    :cond_0
    return-void
.end method

.method private onAppForegroundInternal()V
    .locals 2

    .line 527
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 529
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 530
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->onAppForeground()V

    .line 531
    goto :goto_0

    .line 532
    :cond_0
    return-void
.end method

.method private onBackground()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 502
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 503
    return-void
.end method

.method private onForeground()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 507
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 508
    return-void
.end method

.method private onNetworkStateChange(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 512
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;Z)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 513
    return-void
.end method

.method private onNetworkStateChangeInternal(Z)V
    .locals 2

    .line 535
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 537
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 538
    invoke-virtual {v0, v1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;

    .line 539
    if-nez v0, :cond_0

    .line 540
    return-void

    .line 543
    :cond_0
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->onNetworkStateChange(Z)V

    .line 544
    return-void
.end method

.method private removeContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 3

    .line 547
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {v0, p1}, Landroidx/collection/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 550
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 555
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 560
    nop

    .line 562
    if-nez v0, :cond_0

    .line 563
    return-void

    .line 566
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 567
    if-eqz v1, :cond_2

    if-ne v1, p1, :cond_1

    goto :goto_0

    .line 568
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Integrity error - connection mismatch for pid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 569
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 571
    :cond_2
    :goto_0
    return-void

    .line 556
    :catch_0
    move-exception p1

    .line 559
    return-void

    .line 548
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Attempt to remove non-registered connection"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected native disposeNative()V
.end method

.method public getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 1

    .line 683
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 684
    sget-object p1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    .line 685
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 686
    return-object p1

    .line 689
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1
.end method

.method public getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 1

    .line 674
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 675
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getContentConnectionForStart()Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1

    .line 678
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1
.end method

.method public getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 621
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 623
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    .line 625
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 626
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    return-object p1

    .line 629
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p1, v0}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    return-object p1
.end method

.method public onBindComplete(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 2

    .line 590
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 591
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result v0

    .line 592
    if-eqz v0, :cond_0

    .line 597
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    invoke-virtual {v1, v0, p1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 593
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "PID is invalid even though our caller just successfully retrieved it after binding"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    .line 599
    :cond_1
    :goto_0
    return-void
.end method

.method public removeConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 3

    .line 574
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 576
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 577
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->removeContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 578
    return-void

    .line 581
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 582
    if-ne v0, p1, :cond_1

    .line 586
    return-void

    .line 583
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Integrity error - connection mismatch for process type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 584
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessType;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
