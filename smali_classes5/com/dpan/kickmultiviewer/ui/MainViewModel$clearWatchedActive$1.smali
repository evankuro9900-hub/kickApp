.class final Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/ui/MainViewModel;->clearWatchedActive()Lkotlinx/coroutines/Job;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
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
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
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
    c = "com.dpan.kickmultiviewer.ui.MainViewModel$clearWatchedActive$1"
    f = "MainViewModel.kt"
    i = {
        0x0
    }
    l = {
        0x51
    }
    m = "invokeSuspend"
    n = {
        "active"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;


# direct methods
.method constructor <init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/ui/MainViewModel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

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

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    invoke-direct {v0, v1, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p1, "$result"    # Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 79
    iget v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/dpan/kickmultiviewer/data/Account;

    .local v0, "active":Lcom/dpan/kickmultiviewer/data/Account;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v0    # "active":Lcom/dpan/kickmultiviewer/data/Account;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 80
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->getUiState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->getActiveAccount()Lcom/dpan/kickmultiviewer/data/Account;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 81
    .local v1, "active":Lcom/dpan/kickmultiviewer/data/Account;
    :cond_0
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    invoke-static {v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->access$getContainer$p(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lcom/dpan/kickmultiviewer/data/AppContainer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppContainer;->getAccounts()Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    move-result-object v2

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->L$0:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$clearWatchedActive$1;->label:I

    invoke-virtual {v2, v3, v4}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;->clearWatched(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_1

    .line 79
    return-object v0

    .line 81
    :cond_1
    move-object v0, v1

    .line 82
    .end local v1    # "active":Lcom/dpan/kickmultiviewer/data/Account;
    .restart local v0    # "active":Lcom/dpan/kickmultiviewer/data/Account;
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
