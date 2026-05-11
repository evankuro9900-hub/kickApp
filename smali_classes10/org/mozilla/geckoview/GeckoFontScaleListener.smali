.class final Lorg/mozilla/geckoview/GeckoFontScaleListener;
.super Landroid/database/ContentObserver;
.source "GeckoFontScaleListener.java"


# static fields
.field private static final DEFAULT_FONT_SCALE:F = 1.0f

.field private static final LOGTAG:Ljava/lang/String; = "GeckoFontScaleListener"

.field private static final sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;


# instance fields
.field private mApplicationContext:Landroid/content/Context;

.field private mAttached:Z

.field private mEnabled:Z

.field private mPrevGeckoFontScale:F

.field private mRunning:Z

.field private mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 47
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 48
    return-void
.end method

.method public static getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;
    .locals 1

    .line 42
    sget-object v0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->sInstance:Lorg/mozilla/geckoview/GeckoFontScaleListener;

    return-object v0
.end method

.method private onEnabledChange()V
    .locals 1

    .line 111
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    if-nez v0, :cond_0

    .line 112
    return-void

    .line 115
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    if-eqz v0, :cond_1

    .line 116
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->start()V

    goto :goto_0

    .line 118
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->stop()V

    .line 120
    :goto_0
    return-void
.end method

.method private onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V
    .locals 1

    .line 152
    if-nez p2, :cond_1

    .line 153
    nop

    .line 154
    const-string p2, "font_scale"

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p1

    .line 156
    const/4 p2, 0x0

    cmpg-float p2, p1, p2

    if-gez p2, :cond_0

    .line 157
    goto :goto_0

    .line 156
    :cond_0
    move v0, p1

    goto :goto_0

    .line 160
    :cond_1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mPrevGeckoFontScale:F

    .line 163
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactorInternal(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 164
    return-void
.end method

.method private start()V
    .locals 3

    .line 123
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    if-eqz v0, :cond_0

    .line 124
    return-void

    .line 127
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mPrevGeckoFontScale:F

    .line 128
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 129
    const-string v1, "font_scale"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 130
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 131
    invoke-direct {p0, v0, v2}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 134
    return-void
.end method

.method private stop()V
    .locals 2

    .line 137
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    if-nez v0, :cond_0

    .line 138
    return-void

    .line 141
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 142
    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 143
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 145
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mRunning:Z

    .line 146
    return-void
.end method


# virtual methods
.method public attachToContext(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V
    .locals 1

    .line 55
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 57
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    if-eqz v0, :cond_0

    .line 58
    const-string p1, "GeckoFontScaleListener"

    const-string p2, "Already attached!"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    return-void

    .line 62
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 63
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 64
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 65
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onEnabledChange()V

    .line 66
    return-void
.end method

.method public detachFromContext()V
    .locals 2

    .line 73
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 75
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    if-nez v0, :cond_0

    .line 76
    const-string v0, "GeckoFontScaleListener"

    const-string v1, "Already detached!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void

    .line 80
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->stop()V

    .line 81
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    .line 82
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 83
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mAttached:Z

    .line 84
    return-void
.end method

.method public getEnabled()Z
    .locals 1

    .line 107
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    return v0
.end method

.method public onChange(Z)V
    .locals 1

    .line 169
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onSystemFontScaleChange(Landroid/content/ContentResolver;Z)V

    .line 170
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 96
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 97
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoFontScaleListener;->mEnabled:Z

    .line 98
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->onEnabledChange()V

    .line 99
    return-void
.end method
