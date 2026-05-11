.class public final Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2;
.super Ljava/lang/Object;
.source "Emitters.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmitters.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt$unsafeTransform$1$1\n+ 2 Transform.kt\nkotlinx/coroutines/flow/FlowKt__TransformKt\n+ 3 SettingsRepository.kt\ncom/dpan/kickmultiviewer/data/repo/SettingsRepository\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,222:1\n54#2:223\n34#3,15:224\n49#3:240\n1#4:239\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002\"\u0004\u0008\u0001\u0010\u00032\u0006\u0010\u0004\u001a\u0002H\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "R",
        "value",
        "emit",
        "(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "kotlinx/coroutines/flow/FlowKt__EmittersKt$unsafeTransform$1$1",
        "kotlinx/coroutines/flow/FlowKt__TransformKt$map$$inlined$unsafeTransform$1$2"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

.field final synthetic this$0:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;)V
    .locals 0

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2;->this$0:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 29
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    instance-of v0, v2, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;

    if-eqz v0, :cond_0

    move-object v0, v2

    check-cast v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;

    iget v3, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v3, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->label:I

    sub-int/2addr v3, v4

    iput v3, v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;

    invoke-direct {v0, v1, v2}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;-><init>(Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v3, v0

    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v4, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->result:Ljava/lang/Object;

    .local v4, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 32
    iget v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->label:I

    packed-switch v0, :pswitch_data_0

    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v4    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v4    # "$result":Ljava/lang/Object;
    :pswitch_0
    iget v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->I$0:I

    .local v0, "$i$a$-unsafeTransform-FlowKt__TransformKt$map$1\\1\\53\\0":I
    iget-object v5, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$3:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    .local v5, "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    iget-object v6, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$2:Ljava/lang/Object;

    .local v6, "value":Ljava/lang/Object;
    iget-object v7, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$1:Ljava/lang/Object;

    check-cast v7, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;

    .local v7, "$completion":Lkotlin/coroutines/Continuation;
    iget-object v8, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$0:Ljava/lang/Object;

    .end local p1    # "value":Ljava/lang/Object;
    .local v8, "value":Ljava/lang/Object;
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c

    .end local v0    # "$i$a$-unsafeTransform-FlowKt__TransformKt$map$1\\1\\53\\0":I
    .end local v5    # "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    .end local v6    # "value":Ljava/lang/Object;
    .end local v7    # "$completion":Lkotlin/coroutines/Continuation;
    .end local v8    # "value":Ljava/lang/Object;
    .restart local p1    # "value":Ljava/lang/Object;
    :pswitch_1
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 53
    iget-object v0, v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    .local v0, "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    move-object v7, v3

    .restart local v7    # "$completion":Lkotlin/coroutines/Continuation;
    move-object v6, v0

    .end local v0    # "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    .local v6, "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    move-object/from16 v8, p1

    .restart local v8    # "value":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 223
    .local v9, "$i$a$-unsafeTransform-FlowKt__TransformKt$map$1\\1\\53\\0":I
    move-object v10, v3

    check-cast v10, Lkotlin/coroutines/Continuation;

    .local v10, "$completion\\1":Lkotlin/coroutines/Continuation;
    move-object v11, v8

    check-cast v11, Landroidx/datastore/preferences/core/Preferences;

    .local v11, "p\\1":Landroidx/datastore/preferences/core/Preferences;
    const/4 v12, 0x0

    .line 224
    .local v12, "$i$a$-map-SettingsRepository$settings$1\\1\\223\\0":I
    new-instance v13, Lcom/dpan/kickmultiviewer/data/AppSettings;

    const/16 v27, 0x1fff

    const/16 v28, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-direct/range {v13 .. v28}, Lcom/dpan/kickmultiviewer/data/AppSettings;-><init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 225
    .local v13, "defaults\\1":Lcom/dpan/kickmultiviewer/data/AppSettings;
    nop

    .line 226
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getVOLUME()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_1

    :cond_1
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getGlobalVolume()F

    move-result v0

    :goto_1
    move v15, v0

    .line 227
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getSYNC_REFRESH()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_2

    :cond_2
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getSyncRefresh()Z

    move-result v0

    :goto_2
    move/from16 v16, v0

    .line 228
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getMUTE_INACTIVE()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_3

    :cond_3
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getMuteInactiveTabs()Z

    move-result v0

    :goto_3
    move/from16 v17, v0

    .line 229
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getAUTO_CLAIM_DROPS()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_4

    :cond_4
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getAutoClaimDrops()Z

    move-result v0

    :goto_4
    move/from16 v18, v0

    .line 230
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getAUTO_RECONNECT()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_5

    :cond_5
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getAutoReconnect()Z

    move-result v0

    :goto_5
    move/from16 v19, v0

    .line 231
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getPREVENT_SLEEP()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_6

    :cond_6
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getPreventSleep()Z

    move-result v0

    :goto_6
    move/from16 v20, v0

    .line 232
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getBACKGROUND_PLAYBACK()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_7

    :cond_7
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getBackgroundPlayback()Z

    move-result v0

    :goto_7
    move/from16 v21, v0

    .line 233
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getWEBRTC_DISABLED()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_8

    :cond_8
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getWebrtcDisabled()Z

    move-result v0

    :goto_8
    move/from16 v22, v0

    .line 234
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getFINGERPRINT_PROTECTION()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_9

    :cond_9
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getFingerprintProtection()Z

    move-result v0

    :goto_9
    move/from16 v23, v0

    .line 235
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getUSER_AGENT()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_a

    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v0

    :cond_a
    move-object/from16 v24, v0

    .line 236
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getQUALITY()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_b

    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getDefaultQuality()Ljava/lang/String;

    move-result-object v0

    :cond_b
    move-object/from16 v25, v0

    .line 237
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getPROXY_GLOBAL()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_a

    :cond_c
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getProxyEnabledGlobally()Z

    move-result v0

    :goto_a
    move/from16 v26, v0

    .line 238
    iget-object v0, v1, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2;->this$0:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    :try_start_0
    sget-object v14, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 239
    .local v0, "$this$settings_u24lambda_u241_u24lambda_u240\\2":Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
    const/4 v14, 0x0

    .line 238
    .local v14, "$i$a$-runCatching-SettingsRepository$settings$1$1\\2\\238\\1":I
    sget-object v27, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->INSTANCE:Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;

    move-object/from16 v28, v0

    .end local v0    # "$this$settings_u24lambda_u241_u24lambda_u240\\2":Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
    .local v28, "$this$settings_u24lambda_u241_u24lambda_u240\\2":Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
    invoke-virtual/range {v27 .. v27}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$K;->getLAYOUT()Landroidx/datastore/preferences/core/Preferences$Key;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroidx/datastore/preferences/core/Preferences;->get(Landroidx/datastore/preferences/core/Preferences$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_d

    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getLayout()Lcom/dpan/kickmultiviewer/data/LayoutKind;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/LayoutKind;->name()Ljava/lang/String;

    move-result-object v0

    :cond_d
    invoke-static {v0}, Lcom/dpan/kickmultiviewer/data/LayoutKind;->valueOf(Ljava/lang/String;)Lcom/dpan/kickmultiviewer/data/LayoutKind;

    move-result-object v0

    .end local v14    # "$i$a$-runCatching-SettingsRepository$settings$1$1\\2\\238\\1":I
    .end local v28    # "$this$settings_u24lambda_u241_u24lambda_u240\\2":Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_b

    :catchall_0
    move-exception v0

    sget-object v14, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_b
    invoke-virtual {v13}, Lcom/dpan/kickmultiviewer/data/AppSettings;->getLayout()Lcom/dpan/kickmultiviewer/data/LayoutKind;

    move-result-object v14

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_e

    move-object v0, v14

    :cond_e
    move-object/from16 v27, v0

    check-cast v27, Lcom/dpan/kickmultiviewer/data/LayoutKind;

    .line 225
    new-instance v14, Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-direct/range {v14 .. v27}, Lcom/dpan/kickmultiviewer/data/AppSettings;-><init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;)V

    .line 240
    nop

    .line 223
    .end local v10    # "$completion\\1":Lkotlin/coroutines/Continuation;
    .end local v11    # "p\\1":Landroidx/datastore/preferences/core/Preferences;
    .end local v12    # "$i$a$-map-SettingsRepository$settings$1\\1\\223\\0":I
    .end local v13    # "defaults\\1":Lcom/dpan/kickmultiviewer/data/AppSettings;
    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$1:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->L$3:Ljava/lang/Object;

    iput v9, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->I$0:I

    const/4 v0, 0x1

    iput v0, v3, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository$special$$inlined$map$1$2$1;->label:I

    invoke-interface {v6, v14, v3}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_f

    .line 32
    return-object v5

    .line 223
    :cond_f
    move-object v5, v6

    move-object v6, v8

    move v0, v9

    move-object/from16 v8, p1

    .line 53
    .end local v9    # "$i$a$-unsafeTransform-FlowKt__TransformKt$map$1\\1\\53\\0":I
    .end local p1    # "value":Ljava/lang/Object;
    .local v0, "$i$a$-unsafeTransform-FlowKt__TransformKt$map$1\\1\\53\\0":I
    .restart local v5    # "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    .local v6, "value":Ljava/lang/Object;
    :goto_c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v0    # "$i$a$-unsafeTransform-FlowKt__TransformKt$map$1\\1\\53\\0":I
    .end local v5    # "$this$map_u24lambda_u245":Lkotlinx/coroutines/flow/FlowCollector;
    .end local v6    # "value":Ljava/lang/Object;
    .end local v7    # "$completion":Lkotlin/coroutines/Continuation;
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
