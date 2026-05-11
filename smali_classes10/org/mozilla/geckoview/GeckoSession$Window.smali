.class final Lorg/mozilla/geckoview/GeckoSession$Window;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoSession.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Window"
.end annotation


# instance fields
.field private mBinder:Landroid/os/Binder;

.field private mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field public final runtime:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method static bridge synthetic -$$Nest$mprintToPdf(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;J)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V
    .locals 0

    .line 1419
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 1420
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 1421
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1422
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 1423
    return-void
.end method

.method static synthetic lambda$onHideDynamicToolbar$2(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 1

    .line 1651
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1652
    if-nez p0, :cond_0

    .line 1653
    return-void

    .line 1655
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object v0

    .line 1656
    if-eqz v0, :cond_1

    .line 1657
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onHideDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1659
    :cond_1
    return-void
.end method

.method static synthetic lambda$onLoadRequest$0(Ljava/lang/Double;)V
    .locals 1

    .line 1544
    const-string v0, "GeckoSession.onLoadRequest"

    invoke-static {v0, p0}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;)V

    return-void
.end method

.method static synthetic lambda$onShowDynamicToolbar$1(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 1

    .line 1635
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1636
    if-nez p0, :cond_0

    .line 1637
    return-void

    .line 1639
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object v0

    .line 1640
    if-eqz v0, :cond_1

    .line 1641
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onShowDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1643
    :cond_1
    return-void
.end method

.method static synthetic lambda$performHapticFeedback$3(Lorg/mozilla/geckoview/GeckoSession$Window;I)V
    .locals 0

    .line 1667
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1668
    if-nez p0, :cond_0

    .line 1669
    return-void

    .line 1671
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/HapticFeedbackController;->performHapticFeedback(I)V

    .line 1672
    return-void
.end method

.method private native nativeClose()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
        stubName = "Close"
    .end annotation
.end method

.method private native nativeDisposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
        stubName = "DisposeNative"
    .end annotation
.end method

.method private native nativeTransfer(Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
        stubName = "Transfer"
    .end annotation
.end method

.method private onHideDynamicToolbar()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1648
    nop

    .line 1649
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1660
    return-void
.end method

.method private onLoadRequest(Ljava/lang/String;IILjava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "ZZ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1541
    invoke-static {}, Lorg/mozilla/geckoview/ProfilerController;->getProfilerTime()Ljava/lang/Double;

    move-result-object v0

    .line 1542
    new-instance v5, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Double;)V

    .line 1547
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    .line 1548
    if-nez v3, :cond_0

    .line 1550
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 1552
    :cond_0
    new-instance v4, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 1554
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$Window$1;

    move-object v2, p0

    move-object v6, p1

    move v8, p2

    move v9, p3

    move-object/from16 v7, p4

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-direct/range {v1 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window$1;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;IIZZ)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    .line 1615
    return-object v4
.end method

.method private declared-synchronized onReady(Lorg/mozilla/gecko/NativeQueue;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 1518
    if-nez p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1517
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 1518
    :cond_0
    :goto_0
    if-eqz p1, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v0, p1, :cond_2

    .line 1519
    :cond_1
    monitor-exit p0

    return-void

    .line 1522
    :cond_2
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;->checkAndSetState(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    .line 1523
    const-string p1, "GeckoSession"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "zerdatime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - chrome startup finished"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1525
    :cond_3
    monitor-exit p0

    return-void

    .line 1517
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private onShowDynamicToolbar()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1632
    nop

    .line 1633
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1644
    return-void
.end method

.method public static native open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method private passExternalWebResponse(Lorg/mozilla/geckoview/WebResponse;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 1620
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1621
    if-nez v0, :cond_0

    .line 1622
    return-void

    .line 1624
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object v1

    .line 1625
    if-eqz v1, :cond_1

    .line 1626
    invoke-interface {v1, v0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V

    .line 1628
    :cond_1
    return-void
.end method

.method private performHapticFeedback(I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1664
    nop

    .line 1665
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1673
    return-void
.end method

.method private native printToPdf(Lorg/mozilla/geckoview/GeckoResult;J)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;J)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method


# virtual methods
.method public asBinder()Landroid/os/Binder;
    .locals 2

    .line 1427
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    if-nez v0, :cond_0

    .line 1428
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    .line 1429
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    const-class v1, Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1431
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    return-object v0
.end method

.method public bridge synthetic asBinder()Landroid/os/IBinder;
    .locals 1

    .line 1410
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->asBinder()Landroid/os/Binder;

    move-result-object v0

    return-object v0
.end method

.method public native attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native attachEditable(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public close()V
    .locals 3

    .line 1463
    monitor-enter p0

    .line 1464
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    if-nez v0, :cond_0

    .line 1466
    monitor-exit p0

    return-void

    .line 1468
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/NativeQueue;->reset(Lorg/mozilla/gecko/NativeQueue$State;)V

    .line 1469
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 1470
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1471
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1475
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->asBinder()Landroid/os/Binder;

    move-result-object v1

    const-class v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1477
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1478
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->nativeClose()V

    goto :goto_0

    .line 1480
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v1, "nativeClose"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, p0, v1, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1482
    :goto_0
    return-void

    .line 1471
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public disposeNative()V
    .locals 3

    .line 1449
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1450
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->nativeDisposeNative()V

    goto :goto_0

    .line 1452
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "nativeDisposeNative"

    invoke-static {v0, p0, v2, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1455
    :goto_0
    return-void
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1529
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 1530
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 1531
    return-void
.end method

.method public native printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method
