.class public final Lorg/mozilla/gecko/process/GeckoProcessManager;
.super Lorg/mozilla/gecko/process/IProcessManager$Stub;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$SocketProcessConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException;
    }
.end annotation


# static fields
.field private static final INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

.field private static final INVALID_PID:I = 0x0

.field private static final LOGTAG:Ljava/lang/String; = "GeckoProcessManager"

.field private static final MAX_RETRIES:I = 0x3


# instance fields
.field private mAppZygote:Z

.field private final mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

.field private final mInstanceId:Ljava/lang/String;

.field private mIsolatedProcess:Z

.field private final mPreloadQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$NAJ1E0t8d278wUiQ5rjPH3hG_YM(Lorg/mozilla/gecko/process/GeckoProcessManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->onPreloadComplete()V

    return-void
.end method

.method public static synthetic $r8$lambda$PRkzHE3br8yZj4RjMJiM_Ys3Dzc(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$startInternal$9(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SDYYcB25_nf50toK7DneuMBetyY(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$start$7(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fWrsn8ITTUkpUyE-tfTX1sjK2UU(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->-$$Nest$mcleanup(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jpjWbookUHZ-ddEd12NmdDWkLiM(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$preload$1([Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vNcK6SToetL5bXeK2xW7YR3Q_U0(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$crashChild$3(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vdLgay4QX6Vow-SCVyiPvuEEgPg(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$startInternal$8(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 696
    invoke-direct {p0}, Lorg/mozilla/gecko/process/IProcessManager$Stub;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedProcess:Z

    .line 46
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mAppZygote:Z

    .line 694
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    .line 697
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 698
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mInstanceId:Ljava/lang/String;

    .line 699
    return-void
.end method

.method private static filterFlagsForChild(IZ)I
    .locals 0

    .line 827
    and-int/lit8 p0, p0, 0x4

    .line 828
    if-eqz p1, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    or-int/2addr p0, p1

    .line 827
    return p0
.end method

.method private fromRetryLog(Ljava/util/List;)Ljava/lang/RuntimeException;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/RuntimeException;"
        }
    .end annotation

    .line 928
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->serializeLog(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 113
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V

    .line 114
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 115
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    .line 116
    if-nez v0, :cond_0

    .line 117
    return-object v2

    .line 119
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;
    .locals 1

    .line 49
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-object v0
.end method

.method private handleBindError(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 973
    nop

    .line 974
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda7;

    invoke-direct {v0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Throwable;)V

    new-instance p2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;

    invoke-direct {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;-><init>()V

    .line 975
    invoke-virtual {p1, v0, p2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 973
    return-object p1
.end method

.method static isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z
    .locals 1

    .line 315
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$crashChild$2(Lorg/mozilla/gecko/process/IChildProcess;)V
    .locals 0

    .line 757
    :try_start_0
    invoke-interface {p0}, Lorg/mozilla/gecko/process/IChildProcess;->crash()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 759
    goto :goto_0

    .line 758
    :catch_0
    move-exception p0

    .line 760
    :goto_0
    return-void
.end method

.method private synthetic lambda$crashChild$3(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1

    .line 748
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    .line 749
    if-nez p1, :cond_0

    .line 750
    return-void

    .line 753
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;-><init>()V

    .line 754
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 761
    return-void
.end method

.method static synthetic lambda$getSurfaceAllocator$0(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 3

    .line 86
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V

    .line 87
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 88
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    .line 89
    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 97
    :cond_0
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 99
    :goto_0
    return-void
.end method

.method static synthetic lambda$handleBindError$10(Ljava/lang/Throwable;Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 976
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleBindError$11(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 977
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$preload$1([Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 5

    .line 705
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 706
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v2

    .line 707
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 708
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 709
    invoke-virtual {v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v2

    new-instance v3, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;)V

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 705
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 712
    :cond_1
    return-void
.end method

.method static synthetic lambda$setProcessPriority$4(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1

    .line 782
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p0

    .line 783
    if-nez p0, :cond_0

    .line 784
    return-void

    .line 787
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 788
    return-void
.end method

.method static synthetic lambda$start$5(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 1

    .line 815
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p0, v0, :cond_0

    .line 816
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->logGpuProcessLaunchFailure(Ljava/lang/String;)V

    .line 818
    :cond_0
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 819
    return-void
.end method

.method static synthetic lambda$start$6(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 3

    .line 810
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 811
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 813
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda13;

    invoke-direct {v2, p2, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda13;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 812
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 820
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 821
    return-void
.end method

.method private synthetic lambda$start$7(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 932
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->retry(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$startInternal$8(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 952
    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mInstanceId:Ljava/lang/String;

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v4, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v5, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    iget-object v0, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    iget-object v7, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->crashHandler:Ljava/lang/String;

    iget-object v8, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->pfds:[Landroid/os/ParcelFileDescriptor;

    .line 953
    move-object v1, p0

    move-object v0, p3

    invoke-interface/range {v0 .. v8}, Lorg/mozilla/gecko/process/IChildProcess;->start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I

    move-result p1

    .line 962
    if-nez p1, :cond_0

    .line 963
    invoke-virtual {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 965
    :cond_0
    new-instance p3, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    invoke-virtual {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result p2

    invoke-direct {p3, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;-><init>(II)V

    throw p3
.end method

.method private synthetic lambda$startInternal$9(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 968
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->handleBindError(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private static native nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "GetEditableParent"
    .end annotation
.end method

.method private onPreloadComplete()V
    .locals 2

    .line 716
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 717
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 718
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 719
    if-eqz v0, :cond_0

    .line 720
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 722
    :cond_0
    return-void
.end method

.method private retry(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 876
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 878
    instance-of v0, p3, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    if-eqz v0, :cond_0

    .line 879
    move-object v0, p3

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    .line 880
    iget-object v1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->type:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-static {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;->errorCode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 892
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 898
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_2

    instance-of p3, p3, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    if-eqz p3, :cond_1

    goto :goto_0

    .line 902
    :cond_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 899
    :cond_2
    :goto_0
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->fromRetryLog(Ljava/util/List;)Ljava/lang/RuntimeException;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private serializeLog(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 906
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 910
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 912
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Throwable;

    .line 913
    instance-of v2, v1, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    if-eqz v2, :cond_1

    .line 914
    const-string v2, "Could not unbind: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 915
    :cond_1
    instance-of v2, v1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    if-eqz v2, :cond_2

    .line 916
    const-string v2, "Cannot restart child: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 918
    :cond_2
    const-string v2, "Error while binding: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 920
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 921
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 922
    goto :goto_0

    .line 924
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 907
    :cond_4
    :goto_2
    const-string p1, "Empty log."

    return-object p1
.end method

.method private static setEditableChildParent(Lorg/mozilla/gecko/IGeckoEditableChild;Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 56
    :try_start_0
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    goto :goto_0

    .line 57
    :catch_0
    move-exception p0

    .line 58
    const-string p1, "GeckoProcessManager"

    const-string v0, "Cannot set parent"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 60
    :goto_0
    return-void
.end method

.method private static setProcessPriority(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 780
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 789
    return-void
.end method

.method private static shutdownProcess(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 766
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 767
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p0

    .line 768
    if-nez p0, :cond_0

    .line 769
    return-void

    .line 772
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    .line 773
    return-void
.end method

.method private start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 871
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 932
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->startInternal(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;-><init>()V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)V

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private static start(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;[I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "[",
            "Ljava/lang/String;",
            "[I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 794
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 795
    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    .line 798
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread$InitInfo;->builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v2

    .line 799
    invoke-virtual {v2, p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 800
    const-string v2, "MOZ_ANDROID_USER_SERIAL_NUMBER"

    invoke-static {v2}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->userSerialNumber(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 801
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getActiveExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 804
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getActiveFlags()I

    move-result v2

    sget-object v3, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 803
    :goto_0
    invoke-static {v2, v3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->filterFlagsForChild(IZ)I

    move-result v2

    .line 802
    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 805
    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->fds([I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p1

    .line 806
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->build()Lorg/mozilla/gecko/GeckoThread$InitInfo;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/GeckoThread$InitInfo;Lorg/mozilla/gecko/process/GeckoProcessManager-IA;)V

    .line 808
    new-instance p1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;

    invoke-direct {p1, v1, v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 823
    return-object v0
.end method

.method private startInternal(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 945
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 947
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    iget-object v1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->type:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    .line 948
    nop

    .line 949
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 950
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;-><init>()V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 968
    invoke-virtual {p1, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 948
    return-object p1
.end method


# virtual methods
.method public crashChild(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 2

    .line 745
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V

    .line 746
    invoke-interface {v0, v1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    .line 762
    return-void
.end method

.method public getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .locals 0

    .line 69
    invoke-static {p1, p2, p3, p4, p5}, Lorg/mozilla/gecko/process/GeckoProcessManager;->nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V

    .line 70
    return-void
.end method

.method public getSurfaceAllocator()Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 4

    .line 78
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isGpuProcessEnabled()Z

    move-result v0

    .line 81
    :try_start_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 82
    if-eqz v0, :cond_0

    .line 84
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 102
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->getInstance(I)Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 104
    :goto_0
    const-wide/16 v2, 0x64

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->poll(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 105
    :catchall_0
    move-exception v0

    .line 106
    const-string v1, "GeckoProcessManager"

    const-string v2, "Error in getSurfaceAllocator"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    const/4 v0, 0x0

    return-object v0
.end method

.method public isAppZygoteEnabled()Z
    .locals 1

    .line 741
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mAppZygote:Z

    return v0
.end method

.method public isIsolatedProcessEnabled()Z
    .locals 1

    .line 736
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedProcess:Z

    return v0
.end method

.method public varargs preload([Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 2

    .line 702
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 703
    invoke-interface {v0, v1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    .line 713
    return-void
.end method

.method public setAppZygoteEnabled(Z)V
    .locals 0

    .line 731
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mAppZygote:Z

    .line 732
    return-void
.end method

.method public setIsolatedProcessEnabled(Z)V
    .locals 0

    .line 726
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedProcess:Z

    .line 727
    return-void
.end method
