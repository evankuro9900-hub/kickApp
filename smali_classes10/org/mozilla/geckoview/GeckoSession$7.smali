.class Lorg/mozilla/geckoview/GeckoSession$7;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$Mknj-wmxrrP7IqVKYsPu13DAmPY(Lorg/mozilla/geckoview/GeckoSession$7;ILorg/mozilla/geckoview/SlowScriptResponse;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$7;->lambda$handleMessage$0(ILorg/mozilla/geckoview/SlowScriptResponse;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 978
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$0(ILorg/mozilla/geckoview/SlowScriptResponse;)V
    .locals 2

    .line 994
    if-eqz p2, :cond_0

    .line 995
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 996
    const-string v1, "hangId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 997
    sget-object p1, Lorg/mozilla/geckoview/GeckoSession$15;->$SwitchMap$org$mozilla$geckoview$SlowScriptResponse:[I

    invoke-virtual {p2}, Lorg/mozilla/geckoview/SlowScriptResponse;->ordinal()I

    move-result p2

    aget p1, p1, p2

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1002
    :pswitch_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:HangReportWait"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 999
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:HangReportStop"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1000
    nop

    .line 1006
    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 978
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$7;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method protected handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 986
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "handleMessage "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, " uri="

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string/jumbo p4, "uri"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "GeckoSession"

    invoke-static {p4, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 988
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 989
    const-string p4, "scriptFileName"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p2, p4}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onSlowScript(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 990
    const-string p2, "hangId"

    if-eqz p1, :cond_0

    .line 991
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p2

    .line 992
    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$7;I)V

    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1007
    goto :goto_0

    .line 1009
    :cond_0
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 1010
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1011
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string p3, "GeckoView:HangReportStop"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1013
    :goto_0
    return-void
.end method
