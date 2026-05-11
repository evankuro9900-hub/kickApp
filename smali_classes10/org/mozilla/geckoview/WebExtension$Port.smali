.class public Lorg/mozilla/geckoview/WebExtension$Port;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Port"
.end annotation


# instance fields
.field delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

.field disconnected:Z

.field final id:J

.field final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

.field mListenersRegistered:Z

.field public final name:Ljava/lang/String;

.field public final sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;


# direct methods
.method static bridge synthetic -$$Nest$mdisconnectFromExtension(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnectFromExtension(Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mportMessage(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Port;->portMessage(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 481
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 470
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 472
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 497
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port$1;-><init>(Lorg/mozilla/geckoview/WebExtension$Port;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 482
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    .line 483
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 484
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 485
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->name:Ljava/lang/String;

    .line 486
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 487
    return-void
.end method

.method constructor <init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 1

    .line 489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 470
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 472
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 497
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port$1;-><init>(Lorg/mozilla/geckoview/WebExtension$Port;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 490
    iput-wide p2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    .line 491
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 492
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 493
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->name:Ljava/lang/String;

    .line 494
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "port:"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/EventDispatcher;->byName(Ljava/lang/String;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 495
    return-void
.end method

.method private disconnectFromExtension(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 511
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/WebExtension$PortDelegate;->onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 512
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected()V

    .line 513
    return-void
.end method

.method private disconnected()V
    .locals 1

    .line 557
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->unregisterListeners()V

    .line 558
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/gecko/EventDispatcher;->shutdown()V

    .line 559
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 560
    return-void
.end method

.method private portMessage(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 518
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "data"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 522
    nop

    .line 524
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    invoke-interface {p2, p1, p0}, Lorg/mozilla/geckoview/WebExtension$PortDelegate;->onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 525
    return-void

    .line 519
    :catch_0
    move-exception p1

    .line 520
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 521
    return-void
.end method

.method private registerListeners()V
    .locals 5

    .line 590
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    if-eqz v0, :cond_0

    .line 591
    return-void

    .line 594
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "GeckoView:WebExtension:Disconnect"

    aput-object v4, v2, v3

    const-string v3, "GeckoView:WebExtension:PortMessage"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 598
    iput-boolean v4, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 599
    return-void
.end method

.method private unregisterListeners()V
    .locals 6

    .line 578
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    if-nez v0, :cond_0

    .line 579
    return-void

    .line 582
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "GeckoView:WebExtension:Disconnect"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    const-string v5, "GeckoView:WebExtension:PortMessage"

    aput-object v5, v2, v3

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 586
    iput-boolean v4, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 587
    return-void
.end method


# virtual methods
.method public disconnect()V
    .locals 4

    .line 545
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    if-eqz v0, :cond_0

    .line 546
    return-void

    .line 549
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 550
    const-string v1, "portId"

    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 552
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v2, "GeckoView:WebExtension:PortDisconnect"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 553
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected()V

    .line 554
    return-void
.end method

.method public postMessage(Lorg/json/JSONObject;)V
    .locals 2

    .line 533
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 535
    :try_start_0
    const-string v1, "message"

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 538
    nop

    .line 540
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:WebExtension:PortMessageFromApp"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 541
    return-void

    .line 536
    :catch_0
    move-exception p1

    .line 537
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V
    .locals 0

    .line 568
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 570
    if-eqz p1, :cond_0

    .line 571
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->registerListeners()V

    goto :goto_0

    .line 573
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->unregisterListeners()V

    .line 575
    :goto_0
    return-void
.end method
