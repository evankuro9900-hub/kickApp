.class final Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TextFieldSelectionManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->showSelectionToolbarViaTextToolbar()Lkotlinx/coroutines/Job;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTextFieldSelectionManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TextFieldSelectionManager.kt\nandroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1\n+ 2 Snapshot.kt\nandroidx/compose/runtime/snapshots/Snapshot$Companion\n*L\n1#1,1348:1\n604#2,7:1349\n*S KotlinDebug\n*F\n+ 1 TextFieldSelectionManager.kt\nandroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1\n*L\n975#1:1349,7\n*E\n"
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
        0x0,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "androidx.compose.foundation.text.selection.TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1"
    f = "TextFieldSelectionManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x3e0
    }
    m = "invokeSuspend"
    n = {
        "this_$iv",
        "previousSnapshot$iv",
        "observer$iv",
        "newSnapshot$iv",
        "copy",
        "cut"
    }
    s = {
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;


# direct methods
.method constructor <init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->this$0:Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$5$lambda$0(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)Lkotlin/Unit;
    .locals 6
    .param p0, "this$0"    # Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    .line 979
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->getCoroutineScope$foundation_release()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v2, Lkotlinx/coroutines/CoroutineStart;->UNDISPATCHED:Lkotlinx/coroutines/CoroutineStart;

    new-instance v1, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1$copy$1$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1$copy$1$1;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Lkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 980
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->hideSelectionToolbar$foundation_release()V

    .line 981
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final invokeSuspend$lambda$5$lambda$1(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)Lkotlin/Unit;
    .locals 6
    .param p0, "this$0"    # Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    .line 987
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->getCoroutineScope$foundation_release()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v2, Lkotlinx/coroutines/CoroutineStart;->UNDISPATCHED:Lkotlinx/coroutines/CoroutineStart;

    new-instance v1, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1$cut$1$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1$cut$1$1;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Lkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 988
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->hideSelectionToolbar$foundation_release()V

    .line 989
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final invokeSuspend$lambda$5$lambda$2(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)Lkotlin/Unit;
    .locals 6
    .param p0, "this$0"    # Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    .line 996
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->getCoroutineScope$foundation_release()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v2, Lkotlinx/coroutines/CoroutineStart;->UNDISPATCHED:Lkotlinx/coroutines/CoroutineStart;

    new-instance v1, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1$paste$1$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1$paste$1$1;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Lkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 997
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->hideSelectionToolbar$foundation_release()V

    .line 998
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final invokeSuspend$lambda$5$lambda$3(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    .line 1003
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->selectAll$foundation_release()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final invokeSuspend$lambda$5$lambda$4(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    .line 1008
    invoke-virtual {p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->autofill$foundation_release()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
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

    new-instance v0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;

    iget-object v1, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->this$0:Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    invoke-direct {v0, v1, p2}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 971
    iget v1, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->label:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    const/4 v1, 0x0

    .local v1, "$i$f$withoutReadObservation":I
    const/4 v0, 0x0

    .local v0, "$i$a$-withoutReadObservation-TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1":I
    iget-object v3, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$6:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/functions/Function0;

    .local v3, "cut":Lkotlin/jvm/functions/Function0;
    iget-object v4, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$5:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .local v4, "copy":Lkotlin/jvm/functions/Function0;
    iget-object v5, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$4:Ljava/lang/Object;

    check-cast v5, Landroidx/compose/runtime/snapshots/Snapshot;

    .local v5, "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    iget-object v6, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$3:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/functions/Function1;

    .local v6, "observer$iv":Lkotlin/jvm/functions/Function1;
    iget-object v7, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$2:Ljava/lang/Object;

    check-cast v7, Landroidx/compose/runtime/snapshots/Snapshot;

    .local v7, "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    iget-object v8, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$1:Ljava/lang/Object;

    check-cast v8, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    iget-object v9, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$0:Ljava/lang/Object;

    check-cast v9, Landroidx/compose/runtime/snapshots/Snapshot$Companion;

    .local v9, "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v12, v7

    move-object v7, v3

    move-object v10, v5

    move-object v11, v6

    move-object v13, v9

    move-object v5, v4

    goto :goto_3

    .line 1355
    .end local v0    # "$i$a$-withoutReadObservation-TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1":I
    .end local v3    # "cut":Lkotlin/jvm/functions/Function0;
    .end local v4    # "copy":Lkotlin/jvm/functions/Function0;
    :catchall_0
    move-exception v0

    goto/16 :goto_7

    .line 971
    .end local v1    # "$i$f$withoutReadObservation":I
    .end local v5    # "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .end local v6    # "observer$iv":Lkotlin/jvm/functions/Function1;
    .end local v7    # "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .end local v9    # "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 975
    .restart local p1    # "$result":Ljava/lang/Object;
    sget-object v9, Landroidx/compose/runtime/snapshots/Snapshot;->Companion:Landroidx/compose/runtime/snapshots/Snapshot$Companion;

    .restart local v9    # "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    iget-object v8, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->this$0:Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;

    const/4 v1, 0x0

    .line 1349
    .restart local v1    # "$i$f$withoutReadObservation":I
    invoke-virtual {v9}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->getCurrentThreadSnapshot()Landroidx/compose/runtime/snapshots/Snapshot;

    move-result-object v7

    .line 1350
    .restart local v7    # "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroidx/compose/runtime/snapshots/Snapshot;->getReadObserver()Lkotlin/jvm/functions/Function1;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    move-object v6, v3

    .line 1351
    .restart local v6    # "observer$iv":Lkotlin/jvm/functions/Function1;
    invoke-virtual {v9, v7}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->makeCurrentNonObservable(Landroidx/compose/runtime/snapshots/Snapshot;)Landroidx/compose/runtime/snapshots/Snapshot;

    move-result-object v5

    .line 1352
    .restart local v5    # "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    nop

    .line 1353
    const/4 v3, 0x0

    .line 977
    .local v3, "$i$a$-withoutReadObservation-TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1":I
    :try_start_1
    invoke-virtual {v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->canCopy$foundation_release()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 976
    new-instance v4, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)V

    goto :goto_1

    .line 982
    :cond_1
    move-object v4, v2

    .line 977
    :goto_1
    nop

    .line 976
    nop

    .line 985
    .restart local v4    # "copy":Lkotlin/jvm/functions/Function0;
    invoke-virtual {v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->canCut$foundation_release()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 984
    new-instance v10, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda1;

    invoke-direct {v10, v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)V

    goto :goto_2

    .line 990
    :cond_2
    move-object v10, v2

    .line 985
    :goto_2
    nop

    .line 984
    nop

    .line 992
    .local v10, "cut":Lkotlin/jvm/functions/Function0;
    iput-object v9, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$0:Ljava/lang/Object;

    iput-object v8, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$1:Ljava/lang/Object;

    iput-object v7, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$2:Ljava/lang/Object;

    iput-object v6, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$3:Ljava/lang/Object;

    iput-object v5, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$4:Ljava/lang/Object;

    iput-object v4, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$5:Ljava/lang/Object;

    iput-object v10, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->L$6:Ljava/lang/Object;

    const/4 v11, 0x1

    iput v11, p0, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1;->label:I

    invoke-virtual {v8, p0}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->updateClipboardEntry$foundation_release(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v11, v0, :cond_3

    .line 971
    return-object v0

    .line 992
    :cond_3
    move v0, v3

    move-object v12, v7

    move-object v7, v10

    move-object v11, v6

    move-object v13, v9

    move-object v10, v5

    move-object v5, v4

    .line 994
    .end local v3    # "$i$a$-withoutReadObservation-TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1":I
    .end local v4    # "copy":Lkotlin/jvm/functions/Function0;
    .end local v6    # "observer$iv":Lkotlin/jvm/functions/Function1;
    .end local v9    # "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    .restart local v0    # "$i$a$-withoutReadObservation-TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1":I
    .local v5, "copy":Lkotlin/jvm/functions/Function0;
    .local v7, "cut":Lkotlin/jvm/functions/Function0;
    .local v10, "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .local v11, "observer$iv":Lkotlin/jvm/functions/Function1;
    .local v12, "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .local v13, "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    :goto_3
    :try_start_2
    invoke-virtual {v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->canPaste$foundation_release()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 993
    new-instance v3, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda2;

    invoke-direct {v3, v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)V

    move-object v6, v3

    goto :goto_4

    .line 999
    :cond_4
    move-object v6, v2

    .line 994
    :goto_4
    nop

    .line 993
    nop

    .line 1002
    .local v6, "paste":Lkotlin/jvm/functions/Function0;
    invoke-virtual {v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->canSelectAll$foundation_release()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1001
    new-instance v3, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda3;

    invoke-direct {v3, v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)V

    goto :goto_5

    .line 1004
    :cond_5
    move-object v3, v2

    .line 1002
    :goto_5
    nop

    .line 1001
    nop

    .line 1007
    .local v3, "selectAll":Lkotlin/jvm/functions/Function0;
    invoke-virtual {v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->canAutofill$foundation_release()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 1006
    new-instance v2, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda4;

    invoke-direct {v2, v8}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$$ExternalSyntheticLambda4;-><init>(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)V

    move-object v9, v2

    goto :goto_6

    .line 1009
    :cond_6
    move-object v9, v2

    .line 1007
    :goto_6
    nop

    .line 1006
    nop

    .line 1011
    .local v9, "autofill":Lkotlin/jvm/functions/Function0;
    move-object v2, v8

    move-object v8, v3

    .end local v3    # "selectAll":Lkotlin/jvm/functions/Function0;
    .local v8, "selectAll":Lkotlin/jvm/functions/Function0;
    invoke-virtual {v2}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->getTextToolbar()Landroidx/compose/ui/platform/TextToolbar;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 1012
    invoke-static {v2}, Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;->access$getContentRect(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;)Landroidx/compose/ui/geometry/Rect;

    move-result-object v4

    .line 1013
    nop

    .line 1014
    .end local v5    # "copy":Lkotlin/jvm/functions/Function0;
    nop

    .line 1015
    .end local v6    # "paste":Lkotlin/jvm/functions/Function0;
    nop

    .line 1016
    .end local v7    # "cut":Lkotlin/jvm/functions/Function0;
    nop

    .line 1017
    .end local v8    # "selectAll":Lkotlin/jvm/functions/Function0;
    nop

    .line 1011
    .end local v9    # "autofill":Lkotlin/jvm/functions/Function0;
    nop

    .restart local v5    # "copy":Lkotlin/jvm/functions/Function0;
    .restart local v6    # "paste":Lkotlin/jvm/functions/Function0;
    .restart local v7    # "cut":Lkotlin/jvm/functions/Function0;
    .restart local v8    # "selectAll":Lkotlin/jvm/functions/Function0;
    .restart local v9    # "autofill":Lkotlin/jvm/functions/Function0;
    invoke-interface/range {v3 .. v9}, Landroidx/compose/ui/platform/TextToolbar;->showMenu(Landroidx/compose/ui/geometry/Rect;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    .end local v5    # "copy":Lkotlin/jvm/functions/Function0;
    .end local v6    # "paste":Lkotlin/jvm/functions/Function0;
    .end local v7    # "cut":Lkotlin/jvm/functions/Function0;
    .end local v8    # "selectAll":Lkotlin/jvm/functions/Function0;
    .end local v9    # "autofill":Lkotlin/jvm/functions/Function0;
    nop

    .line 1019
    :cond_7
    nop

    .end local v0    # "$i$a$-withoutReadObservation-TextFieldSelectionManager$showSelectionToolbarViaTextToolbar$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1353
    nop

    .line 1355
    invoke-virtual {v13, v12, v10, v11}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->restoreNonObservable(Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/Snapshot;Lkotlin/jvm/functions/Function1;)V

    .line 1353
    .end local v10    # "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .end local v11    # "observer$iv":Lkotlin/jvm/functions/Function1;
    .end local v12    # "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .end local v13    # "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    nop

    .line 1020
    .end local v1    # "$i$f$withoutReadObservation":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 1355
    .restart local v1    # "$i$f$withoutReadObservation":I
    .restart local v10    # "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .restart local v11    # "observer$iv":Lkotlin/jvm/functions/Function1;
    .restart local v12    # "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .restart local v13    # "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    :catchall_1
    move-exception v0

    move-object v5, v10

    move-object v6, v11

    move-object v7, v12

    move-object v9, v13

    .end local v10    # "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .end local v11    # "observer$iv":Lkotlin/jvm/functions/Function1;
    .end local v12    # "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .end local v13    # "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    .local v5, "newSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .local v6, "observer$iv":Lkotlin/jvm/functions/Function1;
    .local v7, "previousSnapshot$iv":Landroidx/compose/runtime/snapshots/Snapshot;
    .local v9, "this_$iv":Landroidx/compose/runtime/snapshots/Snapshot$Companion;
    :goto_7
    invoke-virtual {v9, v7, v5, v6}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->restoreNonObservable(Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/Snapshot;Lkotlin/jvm/functions/Function1;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
