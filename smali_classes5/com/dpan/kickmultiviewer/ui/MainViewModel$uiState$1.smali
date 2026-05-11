.class final Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/ui/MainViewModel;-><init>(Lcom/dpan/kickmultiviewer/data/AppContainer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function4<",
        "Ljava/util/List<",
        "+",
        "Lcom/dpan/kickmultiviewer/data/Account;",
        ">;",
        "Ljava/lang/String;",
        "Lcom/dpan/kickmultiviewer/data/AppSettings;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        "accounts",
        "",
        "Lcom/dpan/kickmultiviewer/data/Account;",
        "activeId",
        "",
        "settings",
        "Lcom/dpan/kickmultiviewer/data/AppSettings;"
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
    c = "com.dpan.kickmultiviewer.ui.MainViewModel$uiState$1"
    f = "MainViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field synthetic L$1:Ljava/lang/Object;

.field synthetic L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Ljava/util/List;

    check-cast p2, Ljava/lang/String;

    check-cast p3, Lcom/dpan/kickmultiviewer/data/AppSettings;

    check-cast p4, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->invoke(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;

    invoke-direct {v0, p4}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->L$1:Ljava/lang/Object;

    iput-object p3, v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->L$2:Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "$result"    # Ljava/lang/Object;

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .local v0, "accounts":Ljava/util/List;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .local v1, "activeId":Ljava/lang/String;
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->L$2:Ljava/lang/Object;

    check-cast v2, Lcom/dpan/kickmultiviewer/data/AppSettings;

    .local v2, "settings":Lcom/dpan/kickmultiviewer/data/AppSettings;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 30
    iget v3, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$uiState$1;->label:I

    packed-switch v3, :pswitch_data_0

    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 31
    new-instance v3, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    invoke-direct {v3, v0, v1, v2}, Lcom/dpan/kickmultiviewer/ui/MainUiState;-><init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)V

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
