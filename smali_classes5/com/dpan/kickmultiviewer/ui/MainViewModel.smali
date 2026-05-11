.class public final Lcom/dpan/kickmultiviewer/ui/MainViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "MainViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dpan/kickmultiviewer/ui/MainViewModel$Factory;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001:\u0001(B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u000eJ\u000e\u0010\u0011\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eJ\u0016\u0010\u0012\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eJ\u0016\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u0015J\u0016\u0010\u0016\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u000eJ\u0018\u0010\u0018\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aJ\u0018\u0010\u001b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u000eJ\u0016\u0010\u001d\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u000eJ\u0016\u0010\u001f\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u000eJ\u0006\u0010 \u001a\u00020\u000cJ\u001a\u0010!\u001a\u00020\u000c2\u0012\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020$0#J\u000e\u0010%\u001a\u00020\u000c2\u0006\u0010&\u001a\u00020\'R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006)"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/ui/MainViewModel;",
        "Landroidx/lifecycle/ViewModel;",
        "container",
        "Lcom/dpan/kickmultiviewer/data/AppContainer;",
        "<init>",
        "(Lcom/dpan/kickmultiviewer/data/AppContainer;)V",
        "uiState",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        "getUiState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "setActiveAccount",
        "Lkotlinx/coroutines/Job;",
        "id",
        "",
        "addAccount",
        "name",
        "removeAccount",
        "renameAccount",
        "setOnline",
        "online",
        "",
        "setChannelUrl",
        "url",
        "setProxy",
        "proxy",
        "Lcom/dpan/kickmultiviewer/data/ProxyConfig;",
        "setUserAgent",
        "ua",
        "addWatched",
        "slug",
        "removeWatched",
        "clearWatchedActive",
        "updateSettings",
        "transform",
        "Lkotlin/Function1;",
        "Lcom/dpan/kickmultiviewer/data/AppSettings;",
        "setLayout",
        "layout",
        "Lcom/dpan/kickmultiviewer/data/LayoutKind;",
        "Factory",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final container:Lcom/dpan/kickmultiviewer/data/AppContainer;

.field private final uiState:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->$stable:I

    return-void
.end method

.method public constructor <init>(Lcom/dpan/kickmultiviewer/data/AppContainer;)V
    .locals 12
    .param p1, "container"    # Lcom/dpan/kickmultiviewer/data/AppContainer;

    const-string v0, "container"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    .line 32
    nop

    .line 27
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/AppContainer;->getAccounts()Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;->observeAccounts()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .line 28
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppContainer;->getSettings()Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->getActiveAccountId()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    .line 29
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppContainer;->getSettings()Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->getSettings()Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    .line 26
    new-instance v3, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;-><init>(Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function4;

    invoke-static {v0, v1, v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function4;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .line 32
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/ViewModel;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    sget-object v5, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const/4 v10, 0x2

    const/4 v11, 0x0

    const-wide/16 v6, 0x1388

    const-wide/16 v8, 0x0

    invoke-static/range {v5 .. v11}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v2

    new-instance v5, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    const/4 v9, 0x7

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/dpan/kickmultiviewer/ui/MainUiState;-><init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0, v1, v2, v5}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->uiState:Lkotlinx/coroutines/flow/StateFlow;

    .line 34
    nop

    .line 35
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$1;

    invoke-direct {v0, p0, v4}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 36
    nop

    .line 25
    return-void
.end method

.method public static final synthetic access$getContainer$p(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lcom/dpan/kickmultiviewer/data/AppContainer;
    .locals 1
    .param p0, "$this"    # Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    .line 25
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->container:Lcom/dpan/kickmultiviewer/data/AppContainer;

    return-object v0
.end method


# virtual methods
.method public final addAccount(Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$addAccount$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$addAccount$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 45
    return-object v0
.end method

.method public final addWatched(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "slug"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$addWatched$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$addWatched$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 73
    return-object v0
.end method

.method public final clearWatchedActive()Lkotlinx/coroutines/Job;
    .locals 7

    .line 79
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 82
    return-object v0
.end method

.method public final getUiState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->uiState:Lkotlinx/coroutines/flow/StateFlow;

    return-object v0
.end method

.method public final removeAccount(Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$removeAccount$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$removeAccount$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 49
    return-object v0
.end method

.method public final removeWatched(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "slug"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$removeWatched$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$removeWatched$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 77
    return-object v0
.end method

.method public final renameAccount(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$renameAccount$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$renameAccount$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 53
    return-object v0
.end method

.method public final setActiveAccount(Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setActiveAccount$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setActiveAccount$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 40
    return-object v0
.end method

.method public final setChannelUrl(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setChannelUrl$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setChannelUrl$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 61
    return-object v0
.end method

.method public final setLayout(Lcom/dpan/kickmultiviewer/data/LayoutKind;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "layout"    # Lcom/dpan/kickmultiviewer/data/LayoutKind;

    const-string v0, "layout"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/LayoutKind;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 90
    return-object v0
.end method

.method public final setOnline(Ljava/lang/String;Z)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "online"    # Z

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setOnline$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setOnline$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 57
    return-object v0
.end method

.method public final setProxy(Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/ProxyConfig;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "proxy"    # Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setProxy$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setProxy$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/ProxyConfig;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 65
    return-object v0
.end method

.method public final setUserAgent(Ljava/lang/String;Ljava/lang/String;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "ua"    # Ljava/lang/String;

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setUserAgent$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setUserAgent$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 69
    return-object v0
.end method

.method public final updateSettings(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;
    .locals 7
    .param p1, "transform"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            ">;)",
            "Lkotlinx/coroutines/Job;"
        }
    .end annotation

    const-string v0, "transform"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$updateSettings$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$updateSettings$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 86
    return-object v0
.end method
