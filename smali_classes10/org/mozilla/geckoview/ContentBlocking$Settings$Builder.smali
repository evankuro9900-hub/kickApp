.class public Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
.super Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$Settings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/RuntimeSettings$Builder<",
        "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 115
    invoke-direct {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public allowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 403
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAllowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 404
    return-object p0
.end method

.method public allowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 416
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAllowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 417
    return-object p0
.end method

.method public antiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 168
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 169
    return-object p0
.end method

.method public bounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 391
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setBounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 392
    return-object p0
.end method

.method public cookieBannerGlobalRulesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 296
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerGlobalRulesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 297
    return-object p0
.end method

.method public cookieBannerGlobalRulesSubFramesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 308
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerGlobalRulesSubFramesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 309
    return-object p0
.end method

.method public cookieBannerHandlingDetectOnlyMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 379
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerDetectOnlyMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 380
    return-object p0
.end method

.method public cookieBannerHandlingMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 285
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 286
    return-object p0
.end method

.method public cookieBannerHandlingModePrivateBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 367
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBannerModePrivateBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 368
    return-object p0
.end method

.method public cookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 192
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 193
    return-object p0
.end method

.method public cookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 204
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 205
    return-object p0
.end method

.method public cookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 274
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 275
    return-object p0
.end method

.method public emailTrackerBlockingPrivateMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 246
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 247
    return-object p0
.end method

.method public enhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 234
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 235
    return-object p0
.end method

.method public enhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 217
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 218
    return-object p0
.end method

.method protected newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 118
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    return-object v0
.end method

.method protected bridge synthetic newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0

    .line 114
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->newSettings(Lorg/mozilla/geckoview/ContentBlocking$Settings;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    move-result-object p1

    return-object p1
.end method

.method public varargs queryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 343
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 344
    return-object p0
.end method

.method public queryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 320
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 321
    return-object p0
.end method

.method public queryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 332
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 333
    return-object p0
.end method

.method public varargs queryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 355
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 356
    return-object p0
.end method

.method public safeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 180
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 181
    return-object p0
.end method

.method public safeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 156
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 157
    return-object p0
.end method

.method public safeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 143
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 144
    return-object p0
.end method

.method public varargs safeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 130
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 131
    return-object p0
.end method

.method public strictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    .locals 1

    .line 260
    invoke-virtual {p0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;->getSettings()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 261
    return-object p0
.end method
