.class public final Lorg/mozilla/gecko/util/ThreadUtils;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ThreadUtils"

.field public static sGeckoHandler:Landroid/os/Handler;

.field public static volatile sGeckoThread:Ljava/lang/Thread;

.field private static final sUiHandler:Landroid/os/Handler;

.field private static final sUiThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiThread:Ljava/lang/Thread;

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static assertOnGeckoThread()V
    .locals 2

    .line 88
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoThread:Ljava/lang/Thread;

    sget-object v1, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->THROW:Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 89
    return-void
.end method

.method public static assertOnHandlerThread()V
    .locals 2

    .line 93
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    return-void

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "Must be ran on a thread with a Handler!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V
    .locals 1

    .line 106
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThreadComparison(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;Z)V

    .line 107
    return-void
.end method

.method private static assertOnThreadComparison(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;Z)V
    .locals 7

    .line 111
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    .line 113
    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    .line 115
    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    if-ne v5, p2, :cond_1

    .line 116
    return-void

    .line 120
    :cond_1
    const-string v5, " (\""

    if-eqz p2, :cond_2

    .line 121
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Expected thread "

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 125
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\"), but running on thread "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 129
    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\")"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 132
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Expected anything but "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 136
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\"), but running there."

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 140
    :goto_1
    new-instance p2, Ljava/lang/IllegalThreadStateException;

    invoke-direct {p2, p0}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    .line 142
    sget-object p0, Lorg/mozilla/gecko/util/ThreadUtils$1;->$SwitchMap$org$mozilla$gecko$util$ThreadUtils$AssertBehavior:[I

    invoke-virtual {p1}, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->ordinal()I

    move-result p1

    aget p0, p0, p1

    packed-switch p0, :pswitch_data_0

    .line 146
    const-string p0, "ThreadUtils"

    const-string p1, "Method called on wrong thread!"

    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    return-void

    .line 144
    :pswitch_0
    throw p2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public static assertOnUiThread()V
    .locals 2

    .line 83
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->THROW:Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 84
    return-void
.end method

.method public static assertOnUiThread(Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V
    .locals 1

    .line 79
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 80
    return-void
.end method

.method public static getBackgroundHandler()Landroid/os/Handler;
    .locals 1

    .line 71
    invoke-static {}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public static getUiHandler()Landroid/os/Handler;
    .locals 1

    .line 39
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public static getUiThread()Ljava/lang/Thread;
    .locals 1

    .line 35
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiThread:Ljava/lang/Thread;

    return-object v0
.end method

.method public static isOnThread(Ljava/lang/Thread;)Z
    .locals 4

    .line 156
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isOnUiThread()Z
    .locals 1

    .line 151
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnThread(Ljava/lang/Thread;)Z

    move-result v0

    return v0
.end method

.method public static postToBackgroundThread(Ljava/lang/Runnable;)V
    .locals 0

    .line 75
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->post(Ljava/lang/Runnable;)V

    .line 76
    return-void
.end method

.method public static postToUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 59
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 60
    return-void
.end method

.method public static postToUiThreadDelayed(Ljava/lang/Runnable;J)V
    .locals 1

    .line 63
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 64
    return-void
.end method

.method public static removeUiThreadCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    .line 67
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 68
    return-void
.end method

.method public static runOnUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 50
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 52
    return-void

    .line 55
    :cond_0
    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    .line 56
    return-void
.end method

.method public static warnOnHandlerThread()V
    .locals 2

    .line 100
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    .line 101
    const-string v0, "ThreadUtils"

    const-string v1, "The GeckoResult cannot be checked on this thread!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :cond_0
    return-void
.end method
