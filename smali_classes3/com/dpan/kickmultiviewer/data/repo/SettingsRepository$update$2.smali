.class final Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SettingsRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->update(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/datastore/preferences/core/MutablePreferences;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "p",
        "Landroidx/datastore/preferences/core/MutablePreferences;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.dpan.kickmultiviewer.data.repo.SettingsRepository$update$2"
    f = "SettingsRepository.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $next:Lcom/dpan/kickmultiviewer/data/AppSettings;

.field synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/dpan/kickmultiviewer/data/AppSettings;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-direct {v0, v1, p2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;-><init>(Lcom/dpan/kickmultiviewer/data/AppSettings;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public final invoke(Landroidx/datastore/preferences/core/MutablePreferences;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/datastore/preferences/core/MutablePreferences;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/datastore/preferences/core/MutablePreferences;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->invoke(Landroidx/datastore/preferences/core/MutablePreferences;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "$result"    # Ljava/lang/Object;

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->L$0:Ljava/lang/Object;

    check-cast v0, Landroidx/datastore/preferences/core/MutablePreferences;

    .local v0, "p":Landroidx/datastore/preferences/core/MutablePreferences;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 57
    iget v1, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 58
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getVOLUME()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getGlobalVolume()F

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 59
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getSYNC_REFRESH()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getSyncRefresh()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 60
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getMUTE_INACTIVE()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getMuteInactiveTabs()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 61
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getAUTO_CLAIM_DROPS()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getAutoClaimDrops()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 62
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getAUTO_RECONNECT()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getAutoReconnect()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 63
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getPREVENT_SLEEP()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getPreventSleep()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 64
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getBACKGROUND_PLAYBACK()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getBackgroundPlayback()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 65
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getWEBRTC_DISABLED()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getWebrtcDisabled()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 66
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getFINGERPRINT_PROTECTION()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getFingerprintProtection()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 67
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getUSER_AGENT()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 68
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getQUALITY()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getDefaultQuality()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 69
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getPROXY_GLOBAL()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getProxyEnabledGlobally()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 70
    sget-object v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getLAYOUT()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;->$next:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getLayout()Lcom/dpan/kickmultiviewer/data/LayoutKind;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/LayoutKind;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/datastore/preferences/core/MutablePreferences;->set(Landroidx/datastore/preferences/core/Preferences$Key;Ljava/lang/Object;)V

    .line 71
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
