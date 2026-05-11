.class Lorg/mozilla/geckoview/GeckoSession$4;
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
        "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$eti3ha1UgHWme-TxuiMHJthf5UA(Lorg/mozilla/geckoview/GeckoSession$4;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$4;->lambda$handleMessage$2(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 673
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private convertGeckoTarget(I)I
    .locals 0

    .line 676
    packed-switch p1, :pswitch_data_0

    .line 681
    const/4 p1, 0x2

    return p1

    .line 679
    :pswitch_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 756
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 757
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 758
    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 760
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_1

    .line 761
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 763
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid response"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$handleMessage$1(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 783
    if-eqz p0, :cond_1

    .line 786
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 787
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 791
    return-object p0

    .line 788
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported URI scheme for an error page"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 784
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "abort"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$handleMessage$2(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 812
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 813
    if-nez p2, :cond_0

    .line 814
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 817
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_2

    .line 821
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_1

    .line 825
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 826
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 822
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Session is not attached to a window"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 818
    :cond_2
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "Must use an unopened GeckoSession instance"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method


# virtual methods
.method public handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 689
    const-string v0, "GeckoView:OnLoadRequest"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 690
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 691
    :cond_0
    const-string v0, "GeckoView:OnLoadError"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 692
    const/4 p1, 0x0

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 694
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSessionHandler;->handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 696
    :goto_0
    return-void
.end method

.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 673
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$4;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 17

    .line 707
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleMessage "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " uri="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v6, "uri"

    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "GeckoSession"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    const-string v5, "GeckoView:LocationChange"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "hasUserGesture"

    if-eqz v5, :cond_1

    .line 709
    const-string v2, "isTopLevel"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 710
    const-string v2, "permissions"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 711
    nop

    .line 712
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;

    move-result-object v2

    .line 713
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 715
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 717
    invoke-virtual {v3, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 713
    invoke-interface {v1, v4, v5, v2, v6}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V

    .line 719
    :cond_0
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string v4, "canGoBack"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-interface {v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 720
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string v4, "canGoForward"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V

    goto/16 :goto_1

    .line 721
    :cond_1
    const-string v5, "GeckoView:OnLoadRequest"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v5, :cond_4

    .line 722
    new-instance v10, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    .line 724
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 725
    const-string/jumbo v2, "triggerUri"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 726
    const-string/jumbo v2, "where"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 727
    const-string v2, "flags"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 728
    invoke-virtual {v3, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v15

    const/16 v16, 0x0

    invoke-direct/range {v10 .. v16}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 731
    iget-object v2, v10, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {v2}, Lorg/mozilla/gecko/util/IntentUtils;->isUriSafeForScheme(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 732
    const-string v2, "Blocked unsafe intent URI"

    invoke-interface {v4, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 734
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, v10, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    new-instance v4, Lorg/mozilla/geckoview/WebRequestError;

    const/16 v5, 0x35

    const/4 v6, 0x5

    invoke-direct {v4, v5, v6, v9}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    invoke-interface {v1, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 742
    return-void

    .line 745
    :cond_2
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 746
    invoke-interface {v1, v2, v10}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 748
    if-nez v1, :cond_3

    .line 749
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 750
    return-void

    .line 753
    :cond_3
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda0;-><init>()V

    .line 754
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 753
    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 765
    goto/16 :goto_1

    :cond_4
    const-string v5, "GeckoView:OnLoadError"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 766
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 767
    const-string v5, "error"

    invoke-virtual {v3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 768
    const-string v7, "errorModule"

    invoke-virtual {v3, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 769
    const-string v8, "errorClass"

    invoke-virtual {v3, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 771
    nop

    .line 772
    invoke-static {v5, v6, v7, v3, v9}, Lorg/mozilla/geckoview/WebRequestError;->fromGeckoError(JII[B)Lorg/mozilla/geckoview/WebRequestError;

    move-result-object v3

    .line 774
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v1, v5, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 775
    if-nez v1, :cond_5

    .line 776
    const-string v1, "abort"

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 777
    return-void

    .line 780
    :cond_5
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda1;-><init>()V

    .line 781
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 780
    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_0

    .line 793
    :cond_6
    const-string v5, "GeckoView:OnNewSession"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 794
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 797
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v5

    if-nez v5, :cond_7

    .line 798
    const-string v1, "Parent session is closed or isn\'t opened yet"

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 799
    return-void

    .line 802
    :cond_7
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v1, v5, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 803
    if-nez v1, :cond_8

    .line 804
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 805
    return-void

    .line 808
    :cond_8
    const-string v2, "newSessionId"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 809
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoSession$4;Ljava/lang/String;)V

    .line 810
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 809
    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_1

    .line 793
    :cond_9
    :goto_0
    nop

    .line 829
    :goto_1
    return-void
.end method
