.class public Lorg/mozilla/gecko/GeckoNetworkManager;
.super Landroid/content/BroadcastReceiver;
.source "GeckoNetworkManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;,
        Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;
    }
.end annotation


# static fields
.field private static final LINK_DATA_CHANGED:Ljava/lang/String; = "changed"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoNetworkManager"

.field private static instance:Lorg/mozilla/gecko/GeckoNetworkManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field private mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

.field private mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

.field private mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field private mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field private mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

.field private mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 85
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 77
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 78
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 79
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 80
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 81
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 82
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 83
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 85
    return-void
.end method

.method public static destroy()V
    .locals 1

    .line 56
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    if-eqz v0, :cond_0

    .line 57
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->onDestroy()V

    .line 58
    const/4 v0, 0x0

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 60
    :cond_0
    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;
    .locals 1

    .line 92
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    if-nez v0, :cond_0

    .line 93
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 96
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    return-object v0
.end method

.method public static getNextState(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    .locals 2

    .line 249
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerState:[I

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 291
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown current state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 282
    :pswitch_0
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    sparse-switch p0, :sswitch_data_0

    .line 288
    return-object v1

    .line 286
    :sswitch_0
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 284
    :sswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 271
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    packed-switch p0, :pswitch_data_1

    .line 279
    return-object v1

    .line 275
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 277
    :pswitch_3
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 273
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 260
    :pswitch_5
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    packed-switch p0, :pswitch_data_2

    .line 268
    return-object v1

    .line 266
    :pswitch_6
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 262
    :pswitch_7
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 264
    :pswitch_8
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 251
    :pswitch_9
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerEvent:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p1

    aget p0, p0, p1

    packed-switch p0, :pswitch_data_3

    .line 257
    return-object v1

    .line 255
    :pswitch_a
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 253
    :pswitch_b
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_5
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method

.method private getProxyInfoAndReport(Landroid/content/Context;)V
    .locals 11

    .line 120
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    if-eq v0, v1, :cond_0

    .line 122
    return-void

    .line 125
    :cond_0
    nop

    .line 126
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 127
    if-nez p1, :cond_1

    .line 128
    return-void

    .line 131
    :cond_1
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object p1

    .line 132
    const-string v0, "onProxyChanged"

    const-class v1, Lorg/mozilla/gecko/GeckoNetworkManager;

    const-string v2, ""

    if-nez p1, :cond_3

    .line 133
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    .line 134
    new-array p1, v3, [Ljava/lang/String;

    invoke-static {v2, v3, v2, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_0

    .line 136
    :cond_2
    const-class v4, Ljava/lang/String;

    .line 141
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    const-class v9, [Ljava/lang/String;

    new-array v10, v3, [Ljava/lang/String;

    const-string v5, ""

    const-string v8, ""

    filled-new-array/range {v4 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    .line 136
    invoke-static {v1, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 147
    :goto_0
    return-void

    .line 150
    :cond_3
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 151
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPort()I

    move-result v4

    .line 152
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v8

    .line 154
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    move-object v6, v2

    .line 156
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 157
    invoke-static {v3, v4, v6, v8}, Lorg/mozilla/gecko/GeckoNetworkManager;->onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 159
    :cond_5
    const-class v2, Ljava/lang/String;

    .line 164
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-class v5, Ljava/lang/String;

    const-class v7, [Ljava/lang/String;

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    .line 159
    invoke-static {v1, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 170
    :goto_1
    return-void
.end method

.method private declared-synchronized handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z
    .locals 4

    monitor-enter p0

    .line 198
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getNextState(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    move-result-object v0

    .line 200
    const-string v1, "GeckoNetworkManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Incoming event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " for state "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 202
    const-string v0, "GeckoNetworkManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " for state "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    monitor-exit p0

    return v1

    .line 216
    :cond_0
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 217
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    goto :goto_0

    .line 219
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 222
    :goto_0
    if-nez v2, :cond_2

    .line 223
    const-string v0, "GeckoNetworkManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Context is not available while processing event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " for state "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 229
    monitor-exit p0

    return v1

    .line 232
    :cond_2
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-direct {p0, v2, v1, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->performActionsForStateEvent(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)V

    .line 233
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 235
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 197
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private static native onConnectionChanged(ILjava/lang/String;ZI)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private onDestroy()V
    .locals 1

    .line 88
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 89
    return-void
.end method

.method private static native onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native onStatusChanged(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private performActionsForStateEvent(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)V
    .locals 2

    .line 311
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$1;->$SwitchMap$org$mozilla$gecko$GeckoNetworkManager$ManagerState:[I

    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 351
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown current state: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 345
    :pswitch_0
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 346
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 335
    :pswitch_1
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_0

    .line 336
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 337
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->sendNetworkStateToListeners(Landroid/content/Context;)V

    .line 339
    :cond_0
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 340
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 322
    :pswitch_2
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_1

    .line 323
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 324
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->sendNetworkStateToListeners(Landroid/content/Context;)V

    .line 326
    :cond_1
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_2

    .line 327
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 328
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 330
    :cond_2
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 331
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 313
    :pswitch_3
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_3

    .line 314
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 315
    invoke-static {p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 317
    :cond_3
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 318
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 353
    :cond_4
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 2

    .line 446
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 447
    const-string v1, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 448
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 449
    return-void
.end method

.method private sendNetworkStateToListeners(Landroid/content/Context;)V
    .locals 6

    .line 389
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 392
    :goto_1
    const-class v1, Lorg/mozilla/gecko/GeckoNetworkManager;

    if-eqz v0, :cond_5

    .line 393
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 394
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 396
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    sget-object v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    if-ne v4, v5, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    .line 397
    :goto_2
    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->wifiDhcpGatewayAddress(Landroid/content/Context;)I

    move-result v3

    .line 399
    :goto_3
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    .line 403
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 399
    if-eqz p1, :cond_4

    .line 400
    iget p1, v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v4, v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    invoke-static {p1, v4, v2, v3}, Lorg/mozilla/gecko/GeckoNetworkManager;->onConnectionChanged(ILjava/lang/String;ZI)V

    goto :goto_4

    .line 403
    :cond_4
    iget p1, v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    .line 406
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-class v4, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v5, v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    .line 409
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 410
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v4, v5, v2, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 403
    const-string v2, "onConnectionChanged"

    invoke-static {v1, v2, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 415
    :cond_5
    :goto_4
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    if-ne p1, v2, :cond_6

    if-nez v0, :cond_6

    .line 416
    return-void

    .line 422
    :cond_6
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    if-ne p1, v0, :cond_7

    .line 423
    const-string p1, "changed"

    goto :goto_5

    .line 425
    :cond_7
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 426
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->value:Ljava/lang/String;

    .line 429
    :goto_5
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 430
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->onStatusChanged(Ljava/lang/String;)V

    goto :goto_6

    .line 432
    :cond_8
    const-class v0, Ljava/lang/String;

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onStatusChanged"

    invoke-static {v1, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 435
    :goto_6
    return-void
.end method

.method private static unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 0

    .line 440
    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 441
    return-void
.end method

.method private updateNetworkStateAndConnectionType(Landroid/content/Context;)V
    .locals 3

    .line 357
    nop

    .line 358
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 360
    const-string v0, "GeckoNetworkManager"

    if-nez p1, :cond_0

    .line 361
    const-string v1, "ConnectivityManager does not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getConnectionType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 364
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getNetworkStatus(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 365
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getConnectionSubType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 366
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New network state: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    return-void
.end method

.method private static wifiDhcpGatewayAddress(Landroid/content/Context;)I
    .locals 2

    .line 452
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 453
    return v0

    .line 457
    :cond_0
    nop

    .line 458
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "wifi"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 459
    if-nez p0, :cond_1

    .line 460
    return v0

    .line 464
    :cond_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object p0

    .line 465
    if-nez p0, :cond_2

    .line 466
    return v0

    .line 469
    :cond_2
    iget p0, p0, Landroid/net/DhcpInfo;->gateway:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 471
    :catch_0
    move-exception p0

    .line 475
    return v0
.end method


# virtual methods
.method public disableNotifications()V
    .locals 1

    .line 187
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->disableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 188
    return-void
.end method

.method public enableNotifications()V
    .locals 1

    .line 183
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 184
    return-void
.end method

.method public getCurrentInformation()[D
    .locals 9

    .line 100
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 101
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 102
    iget v2, v1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    int-to-double v2, v2

    .line 104
    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    const-wide/16 v5, 0x0

    if-ne v1, v4, :cond_0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_0
    move-wide v7, v5

    .line 105
    :goto_0
    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    if-ne v1, v4, :cond_1

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->wifiDhcpGatewayAddress(Landroid/content/Context;)I

    move-result v0

    int-to-double v5, v0

    :cond_1
    const/4 v0, 0x3

    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    aput-wide v7, v0, v1

    const/4 v1, 0x2

    aput-wide v5, v0, v1

    .line 102
    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 111
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 112
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getProxyInfoAndReport(Landroid/content/Context;)V

    .line 113
    return-void

    .line 116
    :cond_0
    sget-object p1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 117
    return-void
.end method

.method public start(Landroid/content/Context;)V
    .locals 1

    .line 173
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    .line 174
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 175
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getProxyInfoAndReport(Landroid/content/Context;)V

    .line 176
    return-void
.end method

.method public stop()V
    .locals 1

    .line 179
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 180
    return-void
.end method
