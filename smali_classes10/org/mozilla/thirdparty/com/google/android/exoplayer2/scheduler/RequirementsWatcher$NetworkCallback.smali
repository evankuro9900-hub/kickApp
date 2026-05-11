.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "RequirementsWatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NetworkCallback"
.end annotation


# instance fields
.field networkValidated:Z

.field receivedCapabilitiesChange:Z

.field final synthetic this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$1;

    .line 163
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;)V

    return-void
.end method

.method private onNetworkCallback()V
    .locals 2

    .line 189
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 195
    return-void
.end method


# virtual methods
.method synthetic lambda$onNetworkCallback$0$org-mozilla-thirdparty-com-google-android-exoplayer2-scheduler-RequirementsWatcher$NetworkCallback()V
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->this$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher;)V

    .line 194
    :cond_0
    return-void
.end method

.method public onAvailable(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 169
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->onNetworkCallback()V

    .line 170
    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 2
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "networkCapabilities"    # Landroid/net/NetworkCapabilities;

    .line 179
    nop

    .line 180
    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    .line 181
    .local v0, "networkValidated":Z
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->receivedCapabilitiesChange:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->networkValidated:Z

    if-eq v1, v0, :cond_1

    .line 182
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->receivedCapabilitiesChange:Z

    .line 183
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->networkValidated:Z

    .line 184
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->onNetworkCallback()V

    .line 186
    :cond_1
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 0
    .param p1, "network"    # Landroid/net/Network;

    .line 174
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/scheduler/RequirementsWatcher$NetworkCallback;->onNetworkCallback()V

    .line 175
    return-void
.end method
