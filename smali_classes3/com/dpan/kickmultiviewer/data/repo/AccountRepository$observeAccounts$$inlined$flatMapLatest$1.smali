.class public final Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Merge.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;->observeAccounts()Lkotlinx/coroutines/flow/Flow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Lkotlinx/coroutines/flow/FlowCollector<",
        "-",
        "Ljava/util/List<",
        "+",
        "Lcom/dpan/kickmultiviewer/data/Account;",
        ">;>;",
        "Ljava/util/List<",
        "+",
        "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
        ">;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMerge.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Merge.kt\nkotlinx/coroutines/flow/FlowKt__MergeKt$flatMapLatest$1\n+ 2 AccountRepository.kt\ncom/dpan/kickmultiviewer/data/repo/AccountRepository\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Transform.kt\nkotlinx/coroutines/flow/FlowKt__TransformKt\n+ 5 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt\n+ 6 SafeCollector.common.kt\nkotlinx/coroutines/flow/internal/SafeCollector_commonKt\n+ 7 Zip.kt\nkotlinx/coroutines/flow/FlowKt__ZipKt\n+ 8 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,218:1\n35#2:219\n36#2,3:223\n39#2:229\n37#2:236\n41#2:242\n777#3:220\n873#3,2:221\n1586#3:226\n1661#3,2:227\n1663#3:235\n53#4:230\n55#4:234\n50#5:231\n55#5:233\n107#6:232\n107#6:241\n287#7:237\n288#7:240\n37#8,2:238\n*S KotlinDebug\n*F\n+ 1 AccountRepository.kt\ncom/dpan/kickmultiviewer/data/repo/AccountRepository\n*L\n35#1:220\n35#1:221,2\n38#1:226\n38#1:227,2\n38#1:235\n39#1:230\n39#1:234\n39#1:231\n39#1:233\n39#1:232\n37#1:241\n37#1:237\n37#1:240\n37#1:238,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002\"\u0004\u0008\u0001\u0010\u0003*\u0008\u0012\u0004\u0012\u0002H\u00030\u00042\u0006\u0010\u0005\u001a\u0002H\u0002H\u008a@\u00a8\u0006\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "R",
        "Lkotlinx/coroutines/flow/FlowCollector;",
        "it",
        "kotlinx/coroutines/flow/FlowKt__MergeKt$flatMapLatest$1"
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
    c = "com.dpan.kickmultiviewer.data.repo.AccountRepository$observeAccounts$$inlined$flatMapLatest$1"
    f = "AccountRepository.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xc1
    }
    m = "invokeSuspend"
    n = {
        "$this$transformLatest",
        "it"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field private synthetic L$0:Ljava/lang/Object;

.field synthetic L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;)V
    .locals 0

    iput-object p2, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    const/4 p2, 0x3

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->invoke(Lkotlinx/coroutines/flow/FlowCollector;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/flow/FlowCollector;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/FlowCollector<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;>;",
            "Ljava/util/List<",
            "+",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    new-instance v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    invoke-direct {v0, p3, v1}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;-><init>(Lkotlin/coroutines/Continuation;Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;)V

    iput-object p1, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$1:Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24
    .param p1, "$result"    # Ljava/lang/Object;

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 33
    iget v2, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-object v1, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$1:Ljava/lang/Object;

    .local v1, "it":Ljava/lang/Object;
    iget-object v2, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    .local v2, "$this$transformLatest":Lkotlinx/coroutines/flow/FlowCollector;
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    .end local v1    # "it":Ljava/lang/Object;
    .end local v2    # "$this$transformLatest":Lkotlinx/coroutines/flow/FlowCollector;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    .restart local v2    # "$this$transformLatest":Lkotlinx/coroutines/flow/FlowCollector;
    iget-object v3, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$1:Ljava/lang/Object;

    .line 193
    .local v3, "it":Ljava/lang/Object;
    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    .local v4, "$completion\\1":Lkotlin/coroutines/Continuation;
    move-object v5, v3

    check-cast v5, Ljava/util/List;

    .local v5, "rows\\1":Ljava/util/List;
    const/4 v6, 0x0

    .line 219
    .local v6, "$i$a$-flatMapLatest-AccountRepository$observeAccounts$1\\1\\193\\0":I
    move-object v7, v5

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$filter\\2":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 220
    .local v8, "$i$f$filter\\2\\219":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination\\3":Ljava/util/Collection;
    move-object v10, v7

    .local v10, "$this$filterTo\\3":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 221
    .local v11, "$i$f$filterTo\\3\\220":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element\\3":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    .local v14, "it\\4":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    const/4 v15, 0x0

    .line 219
    .local v15, "$i$a$-filter-AccountRepository$observeAccounts$1$effectiveRows$1\\4\\221\\1":I
    move-object/from16 v16, v3

    .end local v3    # "it":Ljava/lang/Object;
    .local v16, "it":Ljava/lang/Object;
    invoke-virtual {v14}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getId()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v4

    .end local v4    # "$completion\\1":Lkotlin/coroutines/Continuation;
    .local v17, "$completion\\1":Lkotlin/coroutines/Continuation;
    const-string v4, "seed-marker"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    .line 221
    .end local v14    # "it\\4":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .end local v15    # "$i$a$-filter-AccountRepository$observeAccounts$1$effectiveRows$1\\4\\221\\1":I
    if-nez v3, :cond_0

    invoke-interface {v9, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    move-object/from16 v3, v16

    move-object/from16 v4, v17

    goto :goto_0

    .line 222
    .end local v13    # "element\\3":Ljava/lang/Object;
    .end local v16    # "it":Ljava/lang/Object;
    .end local v17    # "$completion\\1":Lkotlin/coroutines/Continuation;
    .restart local v3    # "it":Ljava/lang/Object;
    .restart local v4    # "$completion\\1":Lkotlin/coroutines/Continuation;
    :cond_1
    move-object/from16 v16, v3

    move-object/from16 v17, v4

    .end local v3    # "it":Ljava/lang/Object;
    .end local v4    # "$completion\\1":Lkotlin/coroutines/Continuation;
    .end local v9    # "destination\\3":Ljava/util/Collection;
    .end local v10    # "$this$filterTo\\3":Ljava/lang/Iterable;
    .end local v11    # "$i$f$filterTo\\3\\220":I
    .restart local v16    # "it":Ljava/lang/Object;
    .restart local v17    # "$completion\\1":Lkotlin/coroutines/Continuation;
    move-object v3, v9

    check-cast v3, Ljava/util/List;

    .line 220
    nop

    .line 219
    .end local v7    # "$this$filter\\2":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filter\\2\\219":I
    nop

    .line 223
    .local v3, "effectiveRows\\1":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/flow/FlowKt;->flowOf(Ljava/lang/Object;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    move-object/from16 v18, v3

    goto/16 :goto_2

    .line 225
    :cond_2
    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map\\5":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 226
    .local v7, "$i$f$map\\5\\225":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v4, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination\\6":Ljava/util/Collection;
    move-object v9, v4

    .local v9, "$this$mapTo\\6":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 227
    .local v10, "$i$f$mapTo\\6\\226":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 228
    .local v12, "item\\6":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    .local v13, "row\\7":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    const/4 v14, 0x0

    .line 229
    .local v14, "$i$a$-map-AccountRepository$observeAccounts$1$1\\7\\228\\1":I
    iget-object v15, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    invoke-static {v15}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;->access$getDao$p(Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;)Lcom/dpan/kickmultiviewer/data/AccountDao;

    move-result-object v15

    move-object/from16 v18, v3

    .end local v3    # "effectiveRows\\1":Ljava/util/List;
    .local v18, "effectiveRows\\1":Ljava/util/List;
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v15, v3}, Lcom/dpan/kickmultiviewer/data/AccountDao;->observeWatched(Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    .local v3, "$this$map\\8":Lkotlinx/coroutines/flow/Flow;
    const/4 v15, 0x0

    .line 230
    .local v15, "$i$f$map\\8\\229":I
    move-object/from16 v19, v3

    .local v19, "$this$unsafeTransform\\9":Lkotlinx/coroutines/flow/Flow;
    const/16 v20, 0x0

    .line 231
    .local v20, "$i$f$unsafeTransform\\9\\230":I
    const/16 v21, 0x0

    .line 232
    .local v21, "$i$f$unsafeFlow\\10\\231":I
    move-object/from16 v22, v3

    .end local v3    # "$this$map\\8":Lkotlinx/coroutines/flow/Flow;
    .local v22, "$this$map\\8":Lkotlinx/coroutines/flow/Flow;
    new-instance v3, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$lambda$6$lambda$4$$inlined$map$1;

    move-object/from16 v23, v4

    move-object/from16 v4, v19

    .end local v19    # "$this$unsafeTransform\\9":Lkotlinx/coroutines/flow/Flow;
    .local v4, "$this$unsafeTransform\\9":Lkotlinx/coroutines/flow/Flow;
    .local v23, "$this$map\\5":Ljava/lang/Iterable;
    invoke-direct {v3, v4, v13}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$lambda$6$lambda$4$$inlined$map$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/dpan/kickmultiviewer/data/AccountEntity;)V

    check-cast v3, Lkotlinx/coroutines/flow/Flow;

    .line 233
    .end local v21    # "$i$f$unsafeFlow\\10\\231":I
    nop

    .line 234
    .end local v4    # "$this$unsafeTransform\\9":Lkotlinx/coroutines/flow/Flow;
    .end local v20    # "$i$f$unsafeTransform\\9\\230":I
    nop

    .line 229
    .end local v15    # "$i$f$map\\8\\229":I
    .end local v22    # "$this$map\\8":Lkotlinx/coroutines/flow/Flow;
    nop

    .line 228
    .end local v13    # "row\\7":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .end local v14    # "$i$a$-map-AccountRepository$observeAccounts$1$1\\7\\228\\1":I
    invoke-interface {v8, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v18

    move-object/from16 v4, v23

    goto :goto_1

    .line 235
    .end local v12    # "item\\6":Ljava/lang/Object;
    .end local v18    # "effectiveRows\\1":Ljava/util/List;
    .end local v23    # "$this$map\\5":Ljava/lang/Iterable;
    .local v3, "effectiveRows\\1":Ljava/util/List;
    .local v4, "$this$map\\5":Ljava/lang/Iterable;
    :cond_3
    move-object/from16 v18, v3

    move-object/from16 v23, v4

    .end local v3    # "effectiveRows\\1":Ljava/util/List;
    .end local v4    # "$this$map\\5":Ljava/lang/Iterable;
    .end local v8    # "destination\\6":Ljava/util/Collection;
    .end local v9    # "$this$mapTo\\6":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo\\6\\226":I
    .restart local v18    # "effectiveRows\\1":Ljava/util/List;
    .restart local v23    # "$this$map\\5":Ljava/lang/Iterable;
    move-object v3, v8

    check-cast v3, Ljava/util/List;

    .line 226
    nop

    .end local v7    # "$i$f$map\\5\\225":I
    .end local v23    # "$this$map\\5":Ljava/lang/Iterable;
    check-cast v3, Ljava/lang/Iterable;

    .line 236
    nop

    .local v3, "flows\\11":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 237
    .local v4, "$i$f$combine\\11\\236":I
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    .local v7, "$this$toTypedArray\\12":Ljava/util/Collection;
    const/4 v8, 0x0

    .line 238
    .local v8, "$i$f$toTypedArray\\12\\237":I
    move-object v9, v7

    .line 239
    .local v9, "this_\\12":Ljava/util/Collection;
    const/4 v10, 0x0

    new-array v10, v10, [Lkotlinx/coroutines/flow/Flow;

    invoke-interface {v9, v10}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    .line 237
    .end local v7    # "$this$toTypedArray\\12":Ljava/util/Collection;
    .end local v8    # "$i$f$toTypedArray\\12\\237":I
    .end local v9    # "this_\\12":Ljava/util/Collection;
    check-cast v7, [Lkotlinx/coroutines/flow/Flow;

    .line 240
    .local v7, "flowArray\\11":[Lkotlinx/coroutines/flow/Flow;
    const/4 v8, 0x0

    .line 241
    .local v8, "$i$f$unsafeFlow\\13\\240":I
    new-instance v9, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$lambda$6$$inlined$combine$1;

    invoke-direct {v9, v7}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$lambda$6$$inlined$combine$1;-><init>([Lkotlinx/coroutines/flow/Flow;)V

    move-object v8, v9

    check-cast v8, Lkotlinx/coroutines/flow/Flow;

    .line 240
    .end local v8    # "$i$f$unsafeFlow\\13\\240":I
    move-object v4, v8

    .line 242
    .end local v3    # "flows\\11":Ljava/lang/Iterable;
    .end local v4    # "$i$f$combine\\11\\236":I
    .end local v7    # "flowArray\\11":[Lkotlinx/coroutines/flow/Flow;
    :goto_2
    nop

    .line 193
    .end local v5    # "rows\\1":Ljava/util/List;
    .end local v6    # "$i$a$-flatMapLatest-AccountRepository$observeAccounts$1\\1\\193\\0":I
    .end local v17    # "$completion\\1":Lkotlin/coroutines/Continuation;
    .end local v18    # "effectiveRows\\1":Ljava/util/List;
    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$0:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$observeAccounts$$inlined$flatMapLatest$1;->label:I

    invoke-static {v2, v4, v3}, Lkotlinx/coroutines/flow/FlowKt;->emitAll(Lkotlinx/coroutines/flow/FlowCollector;Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_4

    .line 33
    return-object v1

    .line 193
    :cond_4
    move-object/from16 v1, v16

    .end local v16    # "it":Ljava/lang/Object;
    .restart local v1    # "it":Ljava/lang/Object;
    :goto_3
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
