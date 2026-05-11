.class Lorg/mozilla/geckoview/GeckoSession$Listener;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Listener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1676
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1691
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1693
    const-string v0, "GeckoView:PinOnScreen"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1694
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p3, "pinned"

    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->setShouldPinOnScreen(Z)V

    goto :goto_0

    .line 1695
    :cond_0
    const-string v0, "GeckoView:Prompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "prompt"

    if-eqz v0, :cond_1

    .line 1696
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmPromptController(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-virtual {p1, v0, p2, p3}, Lorg/mozilla/geckoview/PromptController;->handleEvent(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    goto :goto_0

    .line 1697
    :cond_1
    const-string p3, "GeckoView:Prompt:Dismiss"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1698
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmPromptController(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;

    move-result-object p1

    const-string p3, "id"

    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/PromptController;->dismissPrompt(Ljava/lang/String;)V

    goto :goto_0

    .line 1699
    :cond_2
    const-string p3, "GeckoView:Prompt:Update"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1700
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmPromptController(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;

    move-result-object p1

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/PromptController;->updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1702
    :cond_3
    :goto_0
    return-void
.end method

.method registerListeners()V
    .locals 4

    .line 1678
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "GeckoView:PinOnScreen"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "GeckoView:Prompt"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "GeckoView:Prompt:Dismiss"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "GeckoView:Prompt:Update"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const/4 v3, 0x0

    aput-object v3, v1, v2

    .line 1679
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1686
    return-void
.end method
