.class public final Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
.super Ljava/lang/Object;
.source "SettingsRepository.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSettingsRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsRepository.kt\ncom/dpan/kickmultiviewer/data/repo/SettingsRepository\n+ 2 Transform.kt\nkotlinx/coroutines/flow/FlowKt__TransformKt\n+ 3 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt\n+ 4 SafeCollector.common.kt\nkotlinx/coroutines/flow/internal/SafeCollector_commonKt\n*L\n1#1,80:1\n53#2:81\n55#2:85\n53#2:86\n55#2:90\n50#3:82\n55#3:84\n50#3:87\n55#3:89\n107#4:83\n107#4:88\n*S KotlinDebug\n*F\n+ 1 SettingsRepository.kt\ncom/dpan/kickmultiviewer/data/repo/SettingsRepository\n*L\n33#1:81\n33#1:85\n52#1:86\n52#1:90\n33#1:82\n33#1:84\n52#1:87\n52#1:89\n33#1:83\n52#1:88\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u0017B\u0015\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\"\u0010\u000f\u001a\u00020\u00102\u0012\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\u0012H\u0086@\u00a2\u0006\u0002\u0010\u0013J\u0018\u0010\u0014\u001a\u00020\u00102\u0008\u0010\u0015\u001a\u0004\u0018\u00010\rH\u0086@\u00a2\u0006\u0002\u0010\u0016R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0019\u0010\u000c\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\r0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000b\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;",
        "",
        "store",
        "Landroidx/datastore/core/DataStore;",
        "Landroidx/datastore/preferences/core/Preferences;",
        "<init>",
        "(Landroidx/datastore/core/DataStore;)V",
        "settings",
        "Lkotlinx/coroutines/flow/Flow;",
        "Lcom/dpan/kickmultiviewer/data/AppSettings;",
        "getSettings",
        "()Lkotlinx/coroutines/flow/Flow;",
        "activeAccountId",
        "",
        "getActiveAccountId",
        "update",
        "",
        "transform",
        "Lkotlin/Function1;",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "setActiveAccountId",
        "id",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "K",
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
.field private final activeAccountId:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final settings:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            ">;"
        }
    .end annotation
.end field

.field private final store:Landroidx/datastore/core/DataStore;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/datastore/core/DataStore<",
            "Landroidx/datastore/preferences/core/Preferences;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroidx/datastore/core/DataStore;)V
    .locals 6
    .param p1, "store"    # Landroidx/datastore/core/DataStore;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/datastore/core/DataStore<",
            "Landroidx/datastore/preferences/core/Preferences;",
            ">;)V"
        }
    .end annotation

    const-string v0, "store"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->store:Landroidx/datastore/core/DataStore;

    .line 33
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->store:Landroidx/datastore/core/DataStore;

    invoke-interface {v0}, Landroidx/datastore/core/DataStore;->getData()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .local v0, "$this$map\\1":Lkotlinx/coroutines/flow/Flow;
    const/4 v1, 0x0

    .line 81
    .local v1, "$i$f$map\\1\\33":I
    move-object v2, v0

    .local v2, "$this$unsafeTransform\\2":Lkotlinx/coroutines/flow/Flow;
    const/4 v3, 0x0

    .line 82
    .local v3, "$i$f$unsafeTransform\\2\\81":I
    const/4 v4, 0x0

    .line 83
    .local v4, "$i$f$unsafeFlow\\3\\82":I
    new-instance v5, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1;

    invoke-direct {v5, v2, p0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;)V

    check-cast v5, Lkotlinx/coroutines/flow/Flow;

    .line 84
    .end local v4    # "$i$f$unsafeFlow\\3\\82":I
    nop

    .line 85
    .end local v2    # "$this$unsafeTransform\\2":Lkotlinx/coroutines/flow/Flow;
    .end local v3    # "$i$f$unsafeTransform\\2\\81":I
    nop

    .line 33
    .end local v0    # "$this$map\\1":Lkotlinx/coroutines/flow/Flow;
    .end local v1    # "$i$f$map\\1\\33":I
    iput-object v5, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->settings:Lkotlinx/coroutines/flow/Flow;

    .line 52
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->store:Landroidx/datastore/core/DataStore;

    invoke-interface {v0}, Landroidx/datastore/core/DataStore;->getData()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .local v0, "$this$map\\4":Lkotlinx/coroutines/flow/Flow;
    const/4 v1, 0x0

    .line 86
    .local v1, "$i$f$map\\4\\52":I
    move-object v2, v0

    .local v2, "$this$unsafeTransform\\5":Lkotlinx/coroutines/flow/Flow;
    const/4 v3, 0x0

    .line 87
    .local v3, "$i$f$unsafeTransform\\5\\86":I
    const/4 v4, 0x0

    .line 88
    .local v4, "$i$f$unsafeFlow\\6\\87":I
    new-instance v5, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$2;

    invoke-direct {v5, v2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$2;-><init>(Lkotlinx/coroutines/flow/Flow;)V

    check-cast v5, Lkotlinx/coroutines/flow/Flow;

    .line 89
    .end local v4    # "$i$f$unsafeFlow\\6\\87":I
    nop

    .line 90
    .end local v2    # "$this$unsafeTransform\\5":Lkotlinx/coroutines/flow/Flow;
    .end local v3    # "$i$f$unsafeTransform\\5\\86":I
    nop

    .line 52
    .end local v0    # "$this$map\\4":Lkotlinx/coroutines/flow/Flow;
    .end local v1    # "$i$f$map\\4\\52":I
    iput-object v5, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->activeAccountId:Lkotlinx/coroutines/flow/Flow;

    .line 15
    return-void
.end method


# virtual methods
.method public final getActiveAccountId()Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->activeAccountId:Lkotlinx/coroutines/flow/Flow;

    return-object v0
.end method

.method public final getSettings()Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            ">;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->settings:Lkotlinx/coroutines/flow/Flow;

    return-object v0
.end method

.method public final setActiveAccountId(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->store:Landroidx/datastore/core/DataStore;

    new-instance v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$setActiveAccountId$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$setActiveAccountId$2;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Landroidx/datastore/preferences/core/PreferencesKt;->edit(Landroidx/datastore/core/DataStore;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 78
    return-object v0
.end method

.method public final update(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p1, "transform"    # Lkotlin/jvm/functions/Function1;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;

    iget v1, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->label:I

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;

    invoke-direct {v0, p0, p2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;-><init>(Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;Lkotlin/coroutines/Continuation;)V

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 54
    iget v3, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->label:I

    packed-switch v3, :pswitch_data_0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v2, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$2:Ljava/lang/Object;

    check-cast v2, Lcom/dpan/kickmultiviewer/data/AppSettings;

    .local v2, "next":Lcom/dpan/kickmultiviewer/data/AppSettings;
    iget-object v3, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcom/dpan/kickmultiviewer/data/AppSettings;

    .local v3, "current":Lcom/dpan/kickmultiviewer/data/AppSettings;
    iget-object v4, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$0:Ljava/lang/Object;

    move-object p1, v4

    check-cast p1, Lkotlin/jvm/functions/Function1;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    .end local v2    # "next":Lcom/dpan/kickmultiviewer/data/AppSettings;
    .end local v3    # "current":Lcom/dpan/kickmultiviewer/data/AppSettings;
    :pswitch_1
    iget-object v3, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$0:Ljava/lang/Object;

    move-object p1, v3

    check-cast p1, Lkotlin/jvm/functions/Function1;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v1

    goto :goto_1

    :pswitch_2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 55
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->settings:Lkotlinx/coroutines/flow/Flow;

    iput-object p1, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$0:Ljava/lang/Object;

    const/4 v4, 0x1

    iput v4, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->label:I

    invoke-static {v3, v0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_1

    .line 54
    return-object v2

    :cond_1
    :goto_1
    check-cast v3, Lcom/dpan/kickmultiviewer/data/AppSettings;

    .line 56
    .restart local v3    # "current":Lcom/dpan/kickmultiviewer/data/AppSettings;
    invoke-interface {p1, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/dpan/kickmultiviewer/data/AppSettings;

    .line 57
    .local v4, "next":Lcom/dpan/kickmultiviewer/data/AppSettings;
    iget-object v5, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;->store:Landroidx/datastore/core/DataStore;

    new-instance v6, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v7}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$2;-><init>(Lcom/dpan/kickmultiviewer/data/AppSettings;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->L$2:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$update$1;->label:I

    invoke-static {v5, v6, v0}, Landroidx/datastore/preferences/core/PreferencesKt;->edit(Landroidx/datastore/core/DataStore;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v2, :cond_2

    .line 54
    return-object v2

    .line 57
    :cond_2
    move-object v2, v4

    .line 72
    .end local v4    # "next":Lcom/dpan/kickmultiviewer/data/AppSettings;
    .restart local v2    # "next":Lcom/dpan/kickmultiviewer/data/AppSettings;
    :goto_2
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
