.class public Lorg/mozilla/gecko/GeckoScreenOrientation;
.super Ljava/lang/Object;
.source "GeckoScreenOrientation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;,
        Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_ROTATION:I = 0x0

.field private static final LOGTAG:Ljava/lang/String; = "GeckoScreenOrientation"

.field private static sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;


# instance fields
.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListeners(Lorg/mozilla/gecko/GeckoScreenOrientation;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    return-object p0
.end method

.method private constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    .line 83
    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    .line 84
    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;
    .locals 1

    .line 75
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    if-nez v0, :cond_0

    .line 76
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenOrientation;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    .line 78
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation;->sInstance:Lorg/mozilla/gecko/GeckoScreenOrientation;

    return-object v0
.end method

.method private getRotation()I
    .locals 1

    .line 234
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getRotation()I

    move-result v0

    return v0
.end method

.method private getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 1

    .line 191
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p2, v0

    .line 192
    :goto_1
    if-ne p1, v0, :cond_3

    .line 193
    if-eqz p2, :cond_2

    .line 196
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 198
    :cond_2
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 200
    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    .line 201
    if-eqz p2, :cond_4

    .line 204
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 206
    :cond_4
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1

    .line 208
    :cond_5
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->NONE:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object p1
.end method

.method private notifyListeners(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V
    .locals 1

    .line 158
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenOrientation$1;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation$1;-><init>(Lorg/mozilla/gecko/GeckoScreenOrientation;Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V

    .line 168
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 169
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 171
    :cond_0
    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 173
    :goto_0
    return-void
.end method


# virtual methods
.method public addListener(Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;)V
    .locals 1

    .line 88
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 89
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    return-void
.end method

.method public getAngle()S
    .locals 3

    .line 215
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 225
    const-string v0, "GeckoScreenOrientation"

    const-string v2, "getAngle: unexpected rotation value"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    return v1

    .line 223
    :pswitch_0
    const/16 v0, 0x10e

    return v0

    .line 221
    :pswitch_1
    const/16 v0, 0xb4

    return v0

    .line 219
    :pswitch_2
    const/16 v0, 0x5a

    return v0

    .line 217
    :pswitch_3
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getScreenOrientation()Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    .locals 1

    .line 179
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    return-object v0
.end method

.method public removeListener(Lorg/mozilla/gecko/GeckoScreenOrientation$OrientationChangeListener;)V
    .locals 1

    .line 94
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 95
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 96
    return-void
.end method

.method public update()Z
    .locals 2

    .line 105
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 106
    if-nez v0, :cond_0

    .line 107
    const/4 v0, 0x0

    return v0

    .line 109
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v0

    .line 111
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lt v1, v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 112
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result v0

    return v0
.end method

.method public update(I)Z
    .locals 1

    .line 123
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getRotation()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation(II)Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized update(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)Z
    .locals 2

    monitor-enter p0

    .line 136
    :try_start_0
    iget-short v0, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 137
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 138
    :cond_0
    iget-short v0, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 139
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 140
    :cond_1
    iget-short v0, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v1, v1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 141
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 142
    :cond_2
    iget-short p1, p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    and-int/2addr p1, v0

    if-eqz p1, :cond_3

    .line 143
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    goto :goto_0

    .line 145
    :cond_3
    sget-object p1, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 147
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_4

    .line 148
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 150
    :cond_4
    :try_start_1
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    .line 151
    const-string p1, "GeckoScreenOrientation"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updating to new orientation "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoScreenOrientation;->mScreenOrientation:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->notifyListeners(Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;)V

    .line 153
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 154
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 135
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
