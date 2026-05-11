.class final Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;
.super Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SocketProcessConnection"
.end annotation


# static fields
.field private static final sPriorityStates:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;


# instance fields
.field private mIsForeground:Z

.field private mIsNetworkUp:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 407
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->initPriorityStates()[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->sPriorityStates:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;)V
    .locals 1

    .line 386
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->SOCKET:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 382
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    .line 383
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsNetworkUp:Z

    .line 387
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->-$$Nest$menableNetworkNotifications(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    .line 388
    return-void
.end method

.method private static initPriorityStates()[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
    .locals 5

    .line 410
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v3, 0x0

    aput v0, v1, v3

    const-class v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 412
    aget-object v1, v0, v3

    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v4, v1, v3

    .line 414
    aget-object v1, v0, v3

    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v4, v1, v2

    .line 416
    aget-object v1, v0, v2

    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v4, v1, v3

    .line 418
    aget-object v1, v0, v2

    sget-object v3, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    aput-object v3, v1, v2

    .line 419
    return-object v0
.end method

.method private prioritize()V
    .locals 2

    .line 423
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->sPriorityStates:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 424
    iget-boolean v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    aget-object v0, v0, v1

    iget-boolean v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsNetworkUp:Z

    aget-object v0, v0, v1

    .line 425
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    .line 426
    return-void
.end method


# virtual methods
.method protected onAppBackground()V
    .locals 1

    .line 403
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    .line 404
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->prioritize()V

    .line 405
    return-void
.end method

.method protected onAppForeground()V
    .locals 1

    .line 397
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsForeground:Z

    .line 398
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->prioritize()V

    .line 399
    return-void
.end method

.method public onNetworkStateChange(Z)V
    .locals 0

    .line 391
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->mIsNetworkUp:Z

    .line 392
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;->prioritize()V

    .line 393
    return-void
.end method
