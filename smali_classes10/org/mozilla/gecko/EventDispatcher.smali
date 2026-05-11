.class public final Lorg/mozilla/gecko/EventDispatcher;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "EventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/EventDispatcher$Message;,
        Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;,
        Lorg/mozilla/gecko/EventDispatcher$NativeCallbackDelegate;,
        Lorg/mozilla/gecko/EventDispatcher$QueryException;,
        Lorg/mozilla/gecko/EventDispatcher$CallbackResult;
    }
.end annotation


# static fields
.field private static final ATTACHED:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final DEFAULT_UI_EVENTS_COUNT:I = 0x80

.field private static final DETACHED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEventDispatcher"

.field private static final REATTACHING:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static sDispatchers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAttachedToGecko:Z

.field private final mListeners:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/BundleEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mName:Ljava/lang/String;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private mPendingMessages:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lorg/mozilla/gecko/EventDispatcher$Message;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmAttachedToGecko(Lorg/mozilla/gecko/EventDispatcher;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {v0}, Lorg/mozilla/gecko/EventDispatcher;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/EventDispatcher;->INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 102
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 55
    new-instance v0, Lorg/mozilla/gecko/MultiMap;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/MultiMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    .line 57
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 103
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getNativeQueue()Lorg/mozilla/gecko/NativeQueue;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 104
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 105
    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 107
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 55
    new-instance v0, Lorg/mozilla/gecko/MultiMap;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/MultiMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    .line 57
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 108
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getNativeQueue()Lorg/mozilla/gecko/NativeQueue;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 109
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 110
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/NativeQueue;)V
    .locals 2

    .line 112
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 55
    new-instance v0, Lorg/mozilla/gecko/MultiMap;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/MultiMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    .line 57
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 113
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 114
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 115
    return-void
.end method

.method public static byName(Ljava/lang/String;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 90
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    monitor-enter v0

    .line 91
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/EventDispatcher;

    .line 93
    if-nez v1, :cond_0

    .line 94
    new-instance v1, Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Ljava/lang/String;)V

    .line 95
    sget-object v2, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :cond_0
    monitor-exit v0

    return-object v1

    .line 99
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 385
    monitor-enter p0

    .line 386
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/EventDispatcher;->isReadyForDispatchingToGecko()Z

    move-result v0

    .line 387
    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/EventDispatcher;->hasGeckoListener(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 388
    invoke-static {p3}, Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;->wrap(Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/gecko/util/EventCallback;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToGecko(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 389
    monitor-exit p0

    return-void

    .line 391
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 393
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z

    .line 394
    return-void

    .line 391
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private native dispatchToGecko(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 399
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z

    move-result p1

    return p1
.end method

.method private dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z
    .locals 9

    .line 411
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v1

    .line 412
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/MultiMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 414
    invoke-static {p3}, Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;->wrap(Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/gecko/util/EventCallback;

    move-result-object v8

    .line 417
    iget-object p3, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {p3, p1}, Lorg/mozilla/gecko/MultiMap;->get(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    move-object v5, p4

    check-cast v5, Lorg/mozilla/gecko/util/BundleEventListener;

    .line 418
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object p4

    new-instance v3, Lorg/mozilla/gecko/EventDispatcher$3;

    move-object v4, p0

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v3 .. v8}, Lorg/mozilla/gecko/EventDispatcher$3;-><init>(Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/gecko/util/BundleEventListener;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    move-object v4, v6

    move-object v6, v7

    .line 419
    invoke-virtual {p4, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 429
    move-object p1, v4

    move-object p2, v6

    goto :goto_0

    .line 430
    :cond_0
    monitor-exit v1

    return v2

    .line 432
    :cond_1
    move-object v4, p1

    move-object v6, p2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 434
    if-nez p4, :cond_2

    .line 441
    iget-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    const-string p2, "dispatchToGecko"

    const-class v3, Ljava/lang/String;

    const-class v5, Lorg/mozilla/gecko/util/GeckoBundle;

    const-class v7, Lorg/mozilla/gecko/util/EventCallback;

    .line 449
    invoke-static {p3}, Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;->wrap(Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/gecko/util/EventCallback;

    move-result-object v8

    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    move-result-object p3

    .line 441
    invoke-virtual {p1, p0, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 450
    return v2

    .line 454
    :cond_2
    iget-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    if-eqz p1, :cond_3

    .line 455
    iget-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    monitor-enter p1

    .line 456
    :try_start_1
    iget-object p2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    new-instance p4, Lorg/mozilla/gecko/EventDispatcher$Message;

    invoke-direct {p4, v4, v6, p3}, Lorg/mozilla/gecko/EventDispatcher$Message;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-interface {p2, p4}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 457
    monitor-exit p1

    .line 458
    return v2

    .line 457
    :catchall_0
    move-exception v0

    move-object p2, v0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2

    .line 461
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "No listener for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 462
    if-eqz p3, :cond_4

    .line 463
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 466
    :cond_4
    const-string p2, "GeckoEventDispatcher"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    const/4 p1, 0x0

    return p1

    .line 432
    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method private dispose(Z)V
    .locals 2

    .line 161
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 162
    if-nez v0, :cond_0

    .line 163
    return-void

    .line 166
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/EventDispatcher$1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/EventDispatcher$1;-><init>(Lorg/mozilla/gecko/EventDispatcher;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 175
    return-void
.end method

.method private flush([Ljava/lang/String;)V
    .locals 4

    .line 353
    new-instance v0, Ljava/util/HashSet;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 356
    iget-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    monitor-enter p1

    .line 357
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 358
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 359
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 362
    :goto_0
    invoke-interface {v1}, Ljava/util/Deque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 363
    invoke-interface {v1}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/EventDispatcher$Message;

    .line 364
    iget-object v2, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->type:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 365
    iget-object v2, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->type:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-direct {p0, v2, v3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)Z

    goto :goto_0

    .line 367
    :cond_0
    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    monitor-enter v2

    .line 368
    :try_start_1
    iget-object v3, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    invoke-interface {v3, p1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 369
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 372
    :cond_1
    return-void

    .line 359
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public static getInstance()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 68
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

    return-object v0
.end method

.method private native hasGeckoListener(Ljava/lang/String;)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private isReadyForDispatchingToGecko()Z
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    return v0
.end method

.method private query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .line 331
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher$2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/EventDispatcher$2;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    .line 340
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 341
    return-object v0
.end method

.method private declared-synchronized setAttachedToGecko(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 134
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 135
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 137
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    move v1, v0

    :cond_1
    iput-boolean v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    monitor-exit p0

    return-void

    .line 133
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method public dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 218
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 219
    return-void
.end method

.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 479
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 480
    return-void
.end method

.method public hasListener(Ljava/lang/String;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 472
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0

    .line 473
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/MultiMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    .line 474
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 267
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 279
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation

    .line 314
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation

    .line 327
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 290
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 302
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 244
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 256
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public varargs registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V
    .locals 5

    .line 179
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    :try_start_1
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 184
    iget-object v4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v4, v3, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 180
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 186
    :cond_0
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/EventDispatcher;->flush([Ljava/lang/String;)V

    .line 187
    monitor-exit v0

    .line 190
    nop

    .line 191
    return-void

    .line 187
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 188
    :catch_0
    move-exception p1

    .line 189
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid new list type"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public shutdown()V
    .locals 4

    .line 147
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 151
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    .line 152
    invoke-virtual {p0}, Lorg/mozilla/gecko/EventDispatcher;->shutdownNative()V

    .line 153
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 155
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    monitor-enter v0

    .line 156
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    monitor-exit v0

    .line 158
    return-void

    .line 157
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 148
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Only named EventDispatcher\'s can be shut down."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected native shutdownNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "Shutdown"
    .end annotation
.end method

.method public varargs unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V
    .locals 5

    .line 195
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0

    .line 196
    :try_start_0
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 197
    iget-object v4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v4, v3, p1}, Lorg/mozilla/gecko/MultiMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 196
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 201
    :cond_0
    monitor-exit v0

    .line 202
    return-void

    .line 201
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
