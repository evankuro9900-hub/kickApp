.class final Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddAccountDialog.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt;->AddAccountDialog(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/PointerInputScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAddAccountDialog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddAccountDialog.kt\ncom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,103:1\n1#2:104\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/input/pointer/PointerInputScope;"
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
    c = "com.dpan.kickmultiviewer.ui.components.AddAccountDialogKt$AddAccountDialog$1$1$2$3$1"
    f = "AddAccountDialog.kt"
    i = {
        0x0
    }
    l = {
        0x5e
    }
    m = "invokeSuspend"
    n = {
        "$this$pointerInput"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $onSubmit:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $text$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->$onSubmit:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->$text$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$1(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/geometry/Offset;)Lkotlin/Unit;
    .locals 2
    .param p0, "$onSubmit"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$text$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p2, "it"    # Landroidx/compose/ui/geometry/Offset;

    .line 94
    invoke-static {p1}, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt;->access$AddAccountDialog$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 104
    const/4 v0, 0x0

    .line 94
    .local v0, "$i$a$-ifBlank-AddAccountDialogKt$AddAccountDialog$1$1$2$3$1$1$1\\1\\94\\0":I
    nop

    .end local v0    # "$i$a$-ifBlank-AddAccountDialogKt$AddAccountDialog$1$1$2$3$1$1$1\\1\\94\\0":I
    const-string v0, "akun_baru"

    :cond_0
    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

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

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->$onSubmit:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->$text$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v0, v1, v2, p2}, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;-><init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p1, "$result"    # Ljava/lang/Object;

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->L$0:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroidx/compose/ui/input/pointer/PointerInputScope;

    .local v1, "$this$pointerInput":Landroidx/compose/ui/input/pointer/PointerInputScope;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 94
    iget v2, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->$onSubmit:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->$text$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v5, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v2, v3}, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;)V

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->L$0:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, p0, Lcom/dpan/kickmultiviewer/ui/components/AddAccountDialogKt$AddAccountDialog$1$1$2$3$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x7

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->detectTapGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    return-object v0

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
