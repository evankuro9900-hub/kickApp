.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;
.super Ljava/lang/Object;
.source "BasePlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1c
    name = "ListenerHolder"
.end annotation


# instance fields
.field public final listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

.field private released:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    .line 169
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "other"    # Ljava/lang/Object;

    .line 188
    if-ne p0, p1, :cond_0

    .line 189
    const/4 v0, 0x1

    return v0

    .line 191
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 194
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 192
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 199
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public invoke(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;)V
    .locals 1
    .param p1, "listenerInvocation"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;

    .line 181
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->released:Z

    if-nez v0, :cond_0

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;

    invoke-interface {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerInvocation;->invokeListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Player$EventListener;)V

    .line 184
    :cond_0
    return-void
.end method

.method public release()V
    .locals 1

    .line 173
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BasePlayer$ListenerHolder;->released:Z

    .line 174
    return-void
.end method
