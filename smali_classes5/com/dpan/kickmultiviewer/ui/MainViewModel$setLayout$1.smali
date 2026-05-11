.class final Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/ui/MainViewModel;->setLayout(Lcom/dpan/kickmultiviewer/data/LayoutKind;)Lkotlinx/coroutines/Job;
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
    c = "com.dpan.kickmultiviewer.ui.MainViewModel$setLayout$1"
    f = "MainViewModel.kt"
    i = {}
    l = {
        0x59
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

.field label:I

.field final synthetic this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;


# direct methods
.method constructor <init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/LayoutKind;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/ui/MainViewModel;",
            "Lcom/dpan/kickmultiviewer/data/LayoutKind;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    iput-object p2, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->$layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(Lcom/dpan/kickmultiviewer/data/LayoutKind;Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 17
    .param p0, "$layout"    # Lcom/dpan/kickmultiviewer/data/LayoutKind;
    .param p1, "it"    # Lcom/dpan/kickmultiviewer/data/AppSettings;

    .line 89
    const/16 v15, 0xfff

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v14, p0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v16}, Lcom/dpan/kickmultiviewer/data/AppSettings;->copy$default(Lcom/dpan/kickmultiviewer/data/AppSettings;FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AppSettings;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->$layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    invoke-direct {v0, v1, v2, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;-><init>(Lcom/dpan/kickmultiviewer/ui/MainViewModel;Lcom/dpan/kickmultiviewer/data/LayoutKind;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "$result"    # Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 88
    iget v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 89
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->this$0:Lcom/dpan/kickmultiviewer/ui/MainViewModel;

    invoke-static {v1}, Lcom/dpan/kickmultiviewer/ui/MainViewModel;->access$getContainer$p(Lcom/dpan/kickmultiviewer/ui/MainViewModel;)Lcom/dpan/kickmultiviewer/data/AppContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppContainer;->getSettings()Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->$layout:Lcom/dpan/kickmultiviewer/data/LayoutKind;

    new-instance v3, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1$$ExternalSyntheticLambda0;-><init>(Lcom/dpan/kickmultiviewer/data/LayoutKind;)V

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x1

    iput v4, p0, Lcom/dpan/kickmultiviewer/ui/MainViewModel$setLayout$1;->label:I

    invoke-virtual {v1, v3, v2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->update(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 88
    return-object v0

    .line 90
    :cond_0
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
