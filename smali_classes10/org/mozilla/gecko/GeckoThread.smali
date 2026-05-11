.class public Lorg/mozilla/gecko/GeckoThread;
.super Ljava/lang/Thread;
.source "GeckoThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoThread$InitInfo;,
        Lorg/mozilla/gecko/GeckoThread$State;,
        Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;
    }
.end annotation


# static fields
.field static final EXTRA_ARGS:Ljava/lang/String; = "args"

.field public static final FLAG_CHILD:I = 0x10

.field public static final FLAG_DEBUGGING:I = 0x1

.field public static final FLAG_DISABLE_LOW_MEMORY_DETECTION:I = 0x8

.field public static final FLAG_ENABLE_NATIVE_CRASHREPORTER:I = 0x4

.field private static final INSTANCE:Lorg/mozilla/gecko/GeckoThread;

.field private static final INVALID_FD:I = -0x1

.field private static final LOGTAG:Ljava/lang/String; = "GeckoThread"

.field public static final MAX_STATE:Lorg/mozilla/gecko/GeckoThread$State;

.field public static final MIN_STATE:Lorg/mozilla/gecko/GeckoThread$State;

.field private static final UI_THREAD_CALLBACK:Ljava/lang/Runnable;

.field private static final clsLoader:Ljava/lang/ClassLoader;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static msgQueue:Landroid/os/MessageQueue;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private static sStateListeners:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;",
            ">;"
        }
    .end annotation
.end field

.field private static uiThreadId:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field private mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

.field private mInitialized:Z

.field private mMemoryController:Lorg/mozilla/gecko/process/MemoryController;


# direct methods
.method public static synthetic $r8$lambda$gar-17I8S1oTE6yv94S41iYCeMc(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/GeckoThread;->lambda$maybeRegisterMemoryController$0(Landroid/content/Context;Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r6gMpE9vk52NZwytPy25aIWyf_U(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/GeckoThread;->lambda$maybeRegisterMemoryController$2(Landroid/content/Context;Ljava/lang/Void;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 110
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 116
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->MIN_STATE:Lorg/mozilla/gecko/GeckoThread$State;

    .line 117
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->MAX_STATE:Lorg/mozilla/gecko/GeckoThread$State;

    .line 119
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoThread$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->UI_THREAD_CALLBACK:Ljava/lang/Runnable;

    .line 131
    new-instance v0, Lorg/mozilla/gecko/GeckoThread;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoThread;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    .line 133
    const-class v0, Lorg/mozilla/gecko/GeckoThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->clsLoader:Ljava/lang/ClassLoader;

    .line 137
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    return-void
.end method

.method constructor <init>()V
    .locals 6

    .line 260
    const-string v3, "Gecko"

    const-wide/32 v4, 0x800000

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 261
    return-void
.end method

.method private static checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 724
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/NativeQueue;->checkAndSetState(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    .line 725
    if-eqz p0, :cond_0

    .line 726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "State changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoThread"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->notifyStateListeners()V

    .line 729
    :cond_0
    return p0
.end method

.method public static native crash()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static createServices(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 799
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 800
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoThread;->nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 802
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    filled-new-array {v1, p0, v2, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoThread;

    const-string v1, "nativeCreateServices"

    invoke-static {v0, p1, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 811
    :goto_0
    return-void
.end method

.method public static native forceQuit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static getActiveExtras()Landroid/os/Bundle;
    .locals 3

    .line 367
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    monitor-enter v0

    .line 368
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-boolean v1, v1, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    if-nez v1, :cond_0

    .line 369
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 371
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    sget-object v2, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    monitor-exit v0

    return-object v1

    .line 372
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getActiveFlags()I
    .locals 2

    .line 376
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    monitor-enter v0

    .line 377
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-boolean v1, v1, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    if-nez v1, :cond_0

    .line 378
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 381
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    monitor-exit v0

    return v1

    .line 382
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 386
    if-nez p0, :cond_0

    .line 387
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 390
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 391
    if-eqz p0, :cond_1

    .line 392
    const-string v1, "env0"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 393
    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-eqz v1, :cond_1

    .line 397
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 398
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "env"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 393
    add-int/2addr v3, v2

    goto :goto_0

    .line 402
    :cond_1
    return-object v0
.end method

.method private getMainProcessArgs()[Ljava/lang/String;
    .locals 6

    .line 333
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 334
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 337
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 339
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-nez v2, :cond_0

    .line 340
    const-string v2, "-greomni"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 341
    invoke-virtual {v0}, Landroid/content/Context;->getPackageResourcePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 344
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 345
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 349
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    const-string v2, "args"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 350
    if-eqz v0, :cond_2

    .line 351
    new-instance v2, Ljava/util/StringTokenizer;

    invoke-direct {v2, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 352
    :goto_0
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 353
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 358
    :cond_2
    const/4 v0, 0x0

    move v2, v0

    :goto_1
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "arg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 359
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 360
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 358
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 363
    :cond_3
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method static getNativeQueue()Lorg/mozilla/gecko/NativeQueue;
    .locals 1

    .line 113
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    return-object v0
.end method

.method public static init(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z
    .locals 1

    .line 270
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->initInternal(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z

    move-result p0

    return p0
.end method

.method private static initGeckoEnvironment()V
    .locals 4

    .line 314
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 315
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 316
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 317
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "zh_hk"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 318
    sget-object v1, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;

    .line 319
    invoke-static {v1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 320
    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    .line 321
    iput-object v1, v3, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 322
    const/4 v1, 0x0

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 325
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    move-result v1

    if-nez v1, :cond_1

    .line 326
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->initialize(Landroid/content/Context;)V

    .line 329
    :cond_1
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->loadGeckoLibs(Landroid/content/Context;)V

    .line 330
    return-void
.end method

.method private declared-synchronized initInternal(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z
    .locals 1

    monitor-enter p0

    .line 274
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 275
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    sput v0, Lorg/mozilla/gecko/GeckoThread;->uiThreadId:I

    .line 277
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 278
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 281
    :cond_0
    :try_start_1
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    .line 282
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    .line 283
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 284
    monitor-exit p0

    return p1

    .line 273
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private static isChildProcess()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 265
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    .line 266
    if-eqz v0, :cond_0

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isLaunched()Z
    .locals 1

    .line 298
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 303
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    return v0
.end method

.method public static isState(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 680
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/NativeQueue$State;->is(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 691
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/NativeQueue$State;->isAtLeast(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateAtMost(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 702
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoThread$State;->isAtLeast(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateBetween(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 0

    .line 714
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtMost(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic lambda$maybeRegisterMemoryController$0(Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    .line 564
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoThread;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    invoke-virtual {p1, p2}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 565
    return-void
.end method

.method static synthetic lambda$maybeRegisterMemoryController$1(Ljava/lang/Throwable;)V
    .locals 2

    .line 566
    const-string v0, "GeckoThread"

    const-string v1, "Unable to register the MemoryController"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$maybeRegisterMemoryController$2(Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    .line 570
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoThread;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    invoke-virtual {p1, p2}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 571
    return-void
.end method

.method static synthetic lambda$maybeRegisterMemoryController$3(Ljava/lang/Throwable;)V
    .locals 2

    .line 572
    const-string v0, "GeckoThread"

    const-string v1, "Unable to unregister the MemoryController"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static launch()Z
    .locals 2

    .line 288
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 290
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->LAUNCHED:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 291
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoThread;->start()V

    .line 292
    const/4 v0, 0x1

    return v0

    .line 294
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static loadGeckoLibs(Landroid/content/Context;)V
    .locals 0

    .line 307
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadSQLiteLibs(Landroid/content/Context;)V

    .line 308
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadNSSLibs(Landroid/content/Context;)V

    .line 309
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadGeckoLibs(Landroid/content/Context;)V

    .line 310
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->LIBS_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 311
    return-void
.end method

.method private maybeRegisterMemoryController(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 536
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    .line 537
    return-void

    .line 540
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 541
    if-nez v0, :cond_1

    .line 542
    goto :goto_0

    .line 547
    :cond_1
    const-string v1, "MOZ_IN_AUTOMATION="

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 548
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 550
    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 553
    return-void

    .line 556
    :cond_2
    goto :goto_0

    .line 558
    :cond_3
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 560
    new-instance v0, Lorg/mozilla/gecko/process/MemoryController;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/MemoryController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    .line 561
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;)V

    new-instance v2, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda1;-><init>()V

    .line 562
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 567
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->EXITING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;)V

    new-instance p1, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda3;-><init>()V

    .line 568
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 573
    return-void
.end method

.method private static maybeStartGeckoProfiler(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 583
    nop

    .line 586
    nop

    .line 601
    nop

    .line 605
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 608
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x1

    const/high16 v3, 0x1000000

    move v4, v2

    move v5, v3

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 609
    if-nez v6, :cond_0

    .line 610
    goto :goto_0

    .line 613
    :cond_0
    const-string v7, "MOZ_PROFILER_STARTUP="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 615
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 616
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "0"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "n"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "N"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 620
    goto :goto_4

    .line 623
    :cond_1
    nop

    .line 624
    move v0, v2

    goto :goto_3

    :cond_2
    const-string v7, "MOZ_PROFILER_STARTUP_INTERVAL="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 626
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 629
    :try_start_0
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 630
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 633
    goto :goto_1

    .line 631
    :catch_0
    move-exception v6

    .line 634
    :goto_1
    goto :goto_3

    :cond_3
    const-string v7, "MOZ_PROFILER_STARTUP_ENTRIES="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 636
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 639
    :try_start_1
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 641
    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 644
    goto :goto_2

    .line 642
    :catch_1
    move-exception v6

    goto :goto_2

    .line 645
    :cond_4
    const-string v7, "MOZ_PROFILER_STARTUP_FILTERS="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 646
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v6, ","

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 645
    :cond_5
    :goto_2
    nop

    .line 648
    :goto_3
    goto/16 :goto_0

    .line 650
    :cond_6
    :goto_4
    if-eqz v0, :cond_7

    .line 651
    invoke-static {v1, v4, v5}, Lorg/mozilla/gecko/GeckoJavaSampler;->start([Ljava/lang/Object;II)V

    .line 653
    :cond_7
    return-void
.end method

.method private static native nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "CreateServices"
    .end annotation
.end method

.method private static native nativeOnPause()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "OnPause"
    .end annotation
.end method

.method private static native nativeOnResume()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "OnResume"
    .end annotation
.end method

.method private static notifyStateListeners()V
    .locals 5

    .line 758
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    monitor-enter v0

    .line 759
    :try_start_0
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 760
    sget-object v2, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;

    .line 761
    iget-object v4, v3, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->state:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 762
    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 763
    goto :goto_0

    .line 766
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->complete(Ljava/lang/Object;)V

    .line 767
    goto :goto_0

    .line 769
    :cond_1
    sput-object v1, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    .line 770
    monitor-exit v0

    .line 771
    return-void

    .line 770
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static onPause()V
    .locals 4

    .line 777
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 778
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnPause()V

    goto :goto_0

    .line 780
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    const-string v3, "nativeOnPause"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 782
    :goto_0
    return-void
.end method

.method public static onResume()V
    .locals 4

    .line 788
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 789
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnResume()V

    goto :goto_0

    .line 791
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    const-string v3, "nativeOnResume"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 793
    :goto_0
    return-void
.end method

.method private processType()I
    .locals 1

    .line 407
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz v0, :cond_0

    .line 408
    const/4 v0, 0x2

    return v0

    .line 409
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    .line 410
    const/4 v0, 0x1

    return v0

    .line 412
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static pumpMessageLoop(Landroid/os/Message;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 657
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 659
    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v1, v0, :cond_0

    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 661
    const/4 p0, 0x0

    return p0

    .line 664
    :cond_0
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_1

    .line 665
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    goto :goto_0

    .line 667
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    .line 670
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 830
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 831
    return-void
.end method

.method public static varargs queueNativeCall(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 836
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 837
    return-void
.end method

.method public static varargs queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/GeckoThread$State;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 848
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntil(Lorg/mozilla/gecko/NativeQueue$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 849
    return-void
.end method

.method public static varargs queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 842
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntil(Lorg/mozilla/gecko/NativeQueue$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 843
    return-void
.end method

.method private static requestUiThreadCallback(J)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 824
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->UI_THREAD_CALLBACK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 825
    return-void
.end method

.method static native runUiThreadCallback()J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static setState(Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 719
    const/4 v0, 0x0

    invoke-static {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 720
    return-void
.end method

.method public static speculativeConnect(Ljava/lang/String;)V
    .locals 3

    .line 740
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string/jumbo v1, "speculativeConnectNative"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    invoke-static {v0, v2, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 741
    return-void
.end method

.method private static native speculativeConnectNative(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "SpeculativeConnect"
    .end annotation
.end method

.method public static waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/GeckoThread$State;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 745
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;-><init>(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 746
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 747
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->complete(Ljava/lang/Object;)V

    .line 748
    return-object v0

    .line 751
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    monitor-enter p0

    .line 752
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 753
    monitor-exit p0

    .line 754
    return-object v0

    .line 753
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 418
    const-string v0, "GeckoThread"

    const-string v1, "preparing to run Gecko"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 421
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->msgQueue:Landroid/os/MessageQueue;

    .line 422
    sput-object p0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoThread:Ljava/lang/Thread;

    .line 423
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 426
    new-instance v1, Lorg/mozilla/gecko/GeckoThread$2;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/GeckoThread$2;-><init>(Lorg/mozilla/gecko/GeckoThread;)V

    .line 439
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 442
    monitor-enter p0

    .line 443
    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 445
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 447
    :goto_1
    goto :goto_0

    .line 446
    :catch_0
    move-exception v0

    goto :goto_1

    .line 449
    :cond_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 451
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 452
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;

    move-result-object v5

    .line 458
    const-string v0, "MOZ_CRASHREPORTER=1"

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v8, 0x0

    if-nez v0, :cond_3

    const-string v0, "MOZ_CRASHREPORTER_DISABLE=1"

    invoke-interface {v5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    .line 461
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_2

    .line 463
    const-string v0, "MOZ_CRASHREPORTER_DISABLE=1"

    invoke-interface {v5, v8, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    .line 464
    :cond_2
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    .line 469
    :cond_3
    :goto_2
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 470
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MOZ_ANDROID_USER_SERIAL_NUMBER="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v8, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 473
    :cond_4
    invoke-direct {p0, v5}, Lorg/mozilla/gecko/GeckoThread;->maybeRegisterMemoryController(Ljava/util/List;)V

    .line 477
    invoke-static {v5}, Lorg/mozilla/gecko/GeckoThread;->maybeStartGeckoProfiler(Ljava/util/List;)V

    .line 479
    invoke-static {v2}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadMozGlue(Landroid/content/Context;)V

    .line 480
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->MOZGLUE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 482
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    move-result v3

    .line 484
    nop

    .line 487
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->prefs:Ljava/util/Map;

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v7, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    .line 484
    invoke-static/range {v2 .. v7}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->setupGeckoEnvironment(Landroid/content/Context;ZLjava/lang/String;Ljava/util/Collection;Ljava/util/Map;Z)V

    .line 492
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->initGeckoEnvironment()V

    .line 494
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    const/4 v2, 0x1

    and-int/2addr v0, v2

    if-eqz v0, :cond_5

    .line 496
    const-wide/16 v4, 0x1388

    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    .line 498
    goto :goto_3

    .line 497
    :catch_1
    move-exception v0

    .line 501
    :cond_5
    :goto_3
    const-string v0, "GeckoThread"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "zerdatime "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " - runGecko"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    if-eqz v3, :cond_6

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    goto :goto_4

    :cond_6
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoThread;->getMainProcessArgs()[Ljava/lang/String;

    move-result-object v0

    .line 505
    :goto_4
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v4, v4, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/2addr v4, v2

    if-eqz v4, :cond_7

    .line 506
    const-string v4, "GeckoThread"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RunGecko - args = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-static {v6, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    :cond_7
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v4, v4, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    .line 511
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoThread;->processType()I

    move-result v5

    if-eqz v3, :cond_8

    const/4 v6, 0x0

    goto :goto_5

    :cond_8
    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v6, Lorg/mozilla/gecko/GeckoThread$InitInfo;->outFilePath:Ljava/lang/String;

    .line 510
    :goto_5
    invoke-static {v0, v4, v5, v6}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->nativeRun([Ljava/lang/String;[IILjava/lang/String;)V

    .line 514
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RESTARTING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    .line 515
    sget-object v4, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 517
    new-instance v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v4, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 518
    const-string v2, "restart"

    invoke-virtual {v4, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 519
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v2, "Gecko:Exited"

    invoke-virtual {v0, v2, v4}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 522
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->removeIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 524
    if-eqz v3, :cond_9

    .line 527
    invoke-static {v8}, Ljava/lang/System;->exit(I)V

    .line 529
    :cond_9
    return-void

    .line 449
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method
