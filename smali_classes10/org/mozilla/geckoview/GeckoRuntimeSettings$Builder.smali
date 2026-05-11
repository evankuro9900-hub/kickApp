.class public final Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "GeckoRuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoRuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/GeckoRuntimeSettings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public aboutConfigEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 533
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAboutConfig:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 534
    return-object p0
.end method

.method public allowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 556
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setAllowInsecureConnections(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 557
    return-object p0
.end method

.method public appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 2

    .line 718
    if-eqz p1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    .line 719
    const-string p1, "GeckoRuntimeSettings"

    const-string v0, "Cannot set app Zygote preloading to true below SDK 29 (Android 10)!"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 721
    return-object p0

    .line 723
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mAppZygoteProcess:Z

    .line 725
    return-object p0
.end method

.method public arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 53
    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mArgs:[Ljava/lang/String;

    .line 57
    return-object p0

    .line 54
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Arguments must not  be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public automaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 238
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setAutomaticFontSizeAdjustment(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 239
    return-object p0
.end method

.method public configFilePath(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 83
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConfigFilePath:Ljava/lang/String;

    .line 84
    return-object p0
.end method

.method public consoleOutput(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 225
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleOutput:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 226
    return-object p0
.end method

.method public contentBlocking(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 448
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mContentBlocking:Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 449
    return-object p0
.end method

.method public crashHandler(Ljava/lang/Class;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;"
        }
    .end annotation

    .line 426
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mCrashHandler:Ljava/lang/Class;

    .line 427
    return-object p0
.end method

.method public crashPullNeverShowAgain(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 374
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteSettingCrashPullNeverShowAgain:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 375
    return-object p0
.end method

.method public debugLogging(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 2

    .line 518
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDevToolsConsoleToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 519
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mConsoleServiceToLogcat:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 520
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGeckoViewLogLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-eqz p1, :cond_0

    const-string p1, "Debug"

    goto :goto_0

    :cond_0
    const-string p1, "Fatal"

    :goto_0
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 521
    return-object p0
.end method

.method public defaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 640
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setDefaultRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 641
    return-object p0
.end method

.method public disableShip(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .annotation runtime Lorg/mozilla/geckoview/DeprecationSchedule;
        id = "disable-ship-removal"
        version = 0x99
    .end annotation

    .line 387
    return-object p0
.end method

.method public displayDensityOverride(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 304
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDensityOverride:F

    .line 305
    return-object p0
.end method

.method public displayDpiOverride(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 315
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDisplayDpiOverride:I

    .line 316
    return-object p0
.end method

.method public doubleTapZoomingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 482
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDoubleTapZooming:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 483
    return-object p0
.end method

.method public enterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 270
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setEnterpriseRootsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 271
    return-object p0
.end method

.method public experimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 506
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExperimentDelegate:Lorg/mozilla/geckoview/ExperimentDelegate;

    .line 507
    return-object p0
.end method

.method public extensionsProcessCrashThreshold(Ljava/lang/Integer;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 107
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashThreshold:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 108
    return-object p0
.end method

.method public extensionsProcessCrashTimeframe(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 121
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcessCrashTimeframe:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 122
    return-object p0
.end method

.method public extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 95
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsProcess:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 96
    return-object p0
.end method

.method public extensionsWebAPIEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 567
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtensionsWebAPIEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 568
    return-object p0
.end method

.method public extras(Landroid/os/Bundle;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 67
    if-eqz p1, :cond_0

    .line 70
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mExtras:Landroid/os/Bundle;

    .line 71
    return-object p0

    .line 68
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Extras must not  be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public fissionEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 351
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mFissionEnabled:Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->set(Ljava/lang/Object;)V

    .line 352
    return-object p0
.end method

.method public fontInflation(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 293
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontInflationEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 294
    return-object p0
.end method

.method public fontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 256
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setFontSizeFactor(F)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 257
    return-object p0
.end method

.method public forceUserScalableEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 545
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mForceUserScalable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 546
    return-object p0
.end method

.method public glMsaaLevel(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 493
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mGlMsaaLevel:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 494
    return-object p0
.end method

.method public globalPrivacyControlEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 146
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setGlobalPrivacyControl(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 147
    return-object p0
.end method

.method public inputAutoZoomEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 471
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mInputAutoZoom:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 472
    return-object p0
.end method

.method public isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 703
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mIsolatedProcess:Z

    .line 704
    return-object p0
.end method

.method public javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 132
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mJavaScript:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 133
    return-object p0
.end method

.method public largeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 652
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLargeKeepaliveFactor(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 653
    return-object p0
.end method

.method public locales([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 437
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRequestedLocales:[Ljava/lang/String;

    .line 438
    return-object p0
.end method

.method public loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 340
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLoginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 341
    return-object p0
.end method

.method public lowMemoryDetection(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 664
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mLowMemoryDetection:Z

    .line 665
    return-object p0
.end method

.method protected newSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 43
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    return-object v0
.end method

.method protected bridge synthetic newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0

    .line 38
    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->newSettings(Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object p1

    return-object p1
.end method

.method public pauseForDebugger(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 181
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mDebugPause:Z

    .line 182
    return-object p0
.end method

.method public preferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 460
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setPreferredColorScheme(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 461
    return-object p0
.end method

.method public remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 157
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mRemoteDebugging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 158
    return-object p0
.end method

.method public screenSizeOverride(II)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 327
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenWidthOverride:I

    .line 328
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput p2, p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mScreenHeightOverride:I

    .line 329
    return-object p0
.end method

.method public setLnaBlockTrackers(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 593
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaBlockTrackers(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 594
    return-object p0
.end method

.method public setLnaBlocking(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 580
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaBlocking(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 581
    return-object p0
.end method

.method public setLnaEnabled(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 605
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setLnaEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 606
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 676
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setSameDocumentNavigationOverridesLoadType(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 677
    return-object p0
.end method

.method public setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 691
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setSameDocumentNavigationOverridesLoadTypeForceDisable(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 692
    return-object p0
.end method

.method public translationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 362
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTranslationsOfferPopup(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 363
    return-object p0
.end method

.method public trustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 618
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTrustedRecursiveResolverMode(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 619
    return-object p0
.end method

.method public trustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 629
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setTrustedRecursiveResolverUri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 630
    return-object p0
.end method

.method public useMaxScreenDepth(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 196
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-boolean p1, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mUseMaxScreenDepth:Z

    .line 197
    return-object p0
.end method

.method public webFontsEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 168
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebFonts:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 169
    return-object p0
.end method

.method public webManifest(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;
    .locals 1

    .line 210
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->mWebManifest:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 211
    return-object p0
.end method
