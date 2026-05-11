.class public Lorg/mozilla/geckoview/ContentBlocking$Settings;
.super Lorg/mozilla/geckoview/RuntimeSettings;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$Settings$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/ContentBlocking$Settings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# instance fields
.field final mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mSafeBrowsingProviders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation
.end field

.field final mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbHarmfulAddonList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 107
    const/4 v0, 0x3

    new-array v0, v0, [Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    const/4 v1, 0x0

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 1136
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 545
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    .line 546
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 1

    .line 554
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V

    .line 555
    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$Settings;)V
    .locals 8

    .line 565
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 105
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    .line 421
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 423
    const/16 v0, 0x2e

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "urlclassifier.trackingTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 424
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 425
    const/4 v0, 0x0

    .line 477
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 425
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "privacy.trackingprotection.cryptomining.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 426
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 429
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "urlclassifier.features.cryptomining.blacklistTables"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 430
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 431
    const-string v3, "privacy.trackingprotection.fingerprinting.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 432
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 435
    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "urlclassifier.features.fingerprinting.blacklistTables"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 436
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 437
    const-string v3, "privacy.socialtracking.block_cookies.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 438
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 439
    const-string v3, "privacy.trackingprotection.socialtracking.enabled"

    invoke-direct {p1, p0, v3, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 440
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 443
    const/16 v3, 0x100

    const-string/jumbo v4, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-static {v0, v3, v4}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "urlclassifier.features.socialtracking.annotate.blacklistTables"

    invoke-direct {p1, p0, v4, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 445
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 446
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v5, "browser.safebrowsing.malware.enabled"

    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 447
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 448
    const-string v5, "browser.safebrowsing.phishing.enabled"

    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 449
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 450
    const-string v5, "privacy.trackingprotection.harmfuladdon.enabled"

    invoke-direct {p1, p0, v5, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 451
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 453
    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "network.cookie.cookieBehavior"

    invoke-direct {p1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 454
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 457
    const-string v7, "network.cookie.cookieBehavior.pbmode"

    invoke-direct {p1, p0, v7, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 458
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 459
    const-string v6, "privacy.purge_trackers.enabled"

    invoke-direct {p1, p0, v6, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 461
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 462
    const-string v6, "privacy.trackingprotection.annotate_channels"

    invoke-direct {p1, p0, v6, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 463
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 464
    const-string v6, "privacy.annotate_channels.strict_list.enabled"

    invoke-direct {p1, p0, v6, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 466
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v6, "browser.contentblocking.category"

    const-string/jumbo v7, "standard"

    invoke-direct {p1, p0, v6, v7}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 469
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 470
    const-string v6, "privacy.trackingprotection.allow_list.baseline.enabled"

    invoke-direct {p1, p0, v6, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 472
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 473
    const-string v6, "privacy.trackingprotection.allow_list.convenience.enabled"

    invoke-direct {p1, p0, v6, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 475
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 477
    const-string v4, "cookiebanners.service.mode"

    invoke-direct {p1, p0, v4, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 478
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 481
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v6, "cookiebanners.service.mode.privateBrowsing"

    invoke-direct {p1, p0, v6, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 483
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 484
    const-string v4, "cookiebanners.service.detectOnly"

    invoke-direct {p1, p0, v4, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 486
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 487
    const-string v4, "cookiebanners.service.enableGlobalRules"

    invoke-direct {p1, p0, v4, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 489
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 490
    const-string v4, "cookiebanners.service.enableGlobalRules.subFrames"

    invoke-direct {p1, p0, v4, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 492
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 493
    const-string v4, "privacy.query_stripping.enabled"

    invoke-direct {p1, p0, v4, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 495
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 496
    const-string v4, "privacy.query_stripping.enabled.pbmode"

    invoke-direct {p1, p0, v4, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 498
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v4, "privacy.query_stripping.allow_list"

    const-string v6, ""

    invoke-direct {p1, p0, v4, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 501
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v4, "privacy.query_stripping.strip_list"

    invoke-direct {p1, p0, v4, v6}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 504
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 507
    const-string v4, "privacy.bounceTrackingProtection.mode"

    invoke-direct {p1, p0, v4, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 509
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 510
    const-string v1, "privacy.trackingprotection.emailtracking.enabled"

    invoke-direct {p1, p0, v1, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 512
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 513
    const-string v1, "privacy.trackingprotection.emailtracking.pbmode.enabled"

    invoke-direct {p1, p0, v1, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 515
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 518
    const/16 v1, 0x200

    const-string v2, "base-email-track-digest256"

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "urlclassifier.features.emailtracking.blocklistTables"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 520
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 523
    const/16 v1, 0x4000

    const-string v2, "harmful-addon-block-digest256"

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "urlclassifier.features.harmfuladdon.blocklistTables"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddonList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 525
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "goog-malware-proto"

    aput-object v2, v1, v0

    const-string v2, "goog-unwanted-proto"

    aput-object v2, v1, v3

    const-string v2, "moztest-harmful-simple"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const/4 v2, 0x3

    const-string v5, "moztest-malware-simple"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "moztest-unwanted-simple"

    aput-object v5, v1, v2

    .line 528
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "urlclassifier.malwareTable"

    invoke-direct {p1, p0, v2, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 534
    new-instance p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "goog-phish-proto"

    aput-object v2, v1, v0

    const-string v0, "moztest-phish-simple"

    aput-object v0, v1, v3

    .line 537
    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "urlclassifier.phishTable"

    invoke-direct {p1, p0, v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 567
    if-eqz p2, :cond_0

    .line 568
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    goto :goto_0

    .line 571
    :cond_0
    sget-object p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->DEFAULT_PROVIDERS:[Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$Settings;->setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 573
    :goto_0
    return-void
.end method


# virtual methods
.method public getAllowListBaselineTrackingProtection()Z
    .locals 1

    .line 1179
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getAllowListConvenienceTrackingProtection()Z
    .locals 1

    .line 1188
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getAntiTrackingCategories()I
    .locals 2

    .line 842
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->atListToAtCat(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 843
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->cmListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 844
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->fpListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 845
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->stListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 846
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->etbListToAtCat(Ljava/lang/String;)I

    move-result v1

    or-int/2addr v0, v1

    .line 842
    return v0
.end method

.method public getBounceTrackingProtectionMode()I
    .locals 1

    .line 1158
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smmapToBounceTrackingProtectionMode(I)I

    move-result v0

    return v0
.end method

.method public getCookieBannerDetectOnlyMode()Z
    .locals 1

    .line 1099
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBannerGlobalRulesEnabled()Z
    .locals 1

    .line 1008
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBannerGlobalRulesSubFramesEnabled()Z
    .locals 1

    .line 1090
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getCookieBannerMode()I
    .locals 1

    .line 1109
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBannerModePrivateBrowsing()I
    .locals 1

    .line 1132
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBehavior()I
    .locals 1

    .line 906
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookieBehaviorPrivateMode()I
    .locals 1

    .line 928
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCookiePurging()Z
    .locals 1

    .line 949
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getEmailTrackerBlockingPrivateBrowsingEnabled()Ljava/lang/Boolean;
    .locals 1

    .line 1029
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public getEnhancedTrackingProtectionCategory()I
    .locals 2

    .line 869
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 870
    const-string/jumbo v1, "strict"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 871
    const/4 v0, 0x1

    return v0

    .line 872
    :cond_0
    const-string/jumbo v1, "standard"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 873
    const/4 v0, 0x0

    return v0

    .line 875
    :cond_1
    const/4 v0, 0x2

    return v0
.end method

.method public getEnhancedTrackingProtectionLevel()I
    .locals 1

    .line 855
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 856
    const/4 v0, 0x2

    return v0

    .line 857
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 858
    const/4 v0, 0x1

    return v0

    .line 860
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getQueryParameterStrippingAllowList()[Ljava/lang/String;
    .locals 1

    .line 706
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getQueryParameterStrippingEnabled()Z
    .locals 1

    .line 1060
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getQueryParameterStrippingPrivateBrowsingEnabled()Z
    .locals 1

    .line 1081
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public getQueryParameterStrippingStripList()[Ljava/lang/String;
    .locals 1

    .line 728
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingCategories()I
    .locals 2

    .line 894
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->sbMalwareToSbCat(Z)I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 895
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->sbPhishingToSbCat(Z)I

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 896
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/geckoview/ContentBlocking;->sbHarmfulAddonToSbCat(Z)I

    move-result v1

    or-int/2addr v0, v1

    .line 894
    return v0
.end method

.method public getSafeBrowsingMalwareTable()[Ljava/lang/String;
    .locals 1

    .line 684
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingPhishingTable()[Ljava/lang/String;
    .locals 1

    .line 661
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingProviders()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;",
            ">;"
        }
    .end annotation

    .line 592
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getSafeBrowsingV5Enabled()Ljava/lang/Boolean;
    .locals 2

    .line 624
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    const-string v1, "google5"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 625
    const/4 v1, 0x0

    .line 626
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 625
    if-nez v0, :cond_0

    .line 626
    return-object v1

    .line 629
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getEnabled()Ljava/lang/Boolean;

    move-result-object v0

    .line 630
    if-nez v0, :cond_1

    .line 631
    return-object v1

    .line 634
    :cond_1
    return-object v0
.end method

.method public getStrictSocialTrackingProtection()Z
    .locals 1

    .line 885
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setAllowListBaselineTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1198
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListBaselineTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1199
    return-object p0
.end method

.method public setAllowListConvenienceTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1209
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAllowListConvenienceTrackingProtection:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1210
    return-object p0
.end method

.method public setAntiTracking(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 3

    .line 751
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mAt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToAtPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 753
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCm:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 754
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCmList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToCmListPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 756
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFp:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 757
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mFpList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToFpListPref(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 759
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSt:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToStPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 760
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x100

    const-string/jumbo v2, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 762
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtb:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToEtbPref(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 763
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/16 v1, 0x200

    const-string v2, "base-email-track-digest256"

    invoke-static {p1, v1, v2}, Lorg/mozilla/geckoview/ContentBlocking;->catToPref(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 764
    return-object p0
.end method

.method public setBounceTrackingProtectionMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1169
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mBounceTrackingProtectionMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1170
    return-object p0
.end method

.method public setCookieBannerDetectOnlyMode(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 986
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mChbDetectOnlyMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 987
    return-object p0
.end method

.method public setCookieBannerGlobalRulesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 998
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 999
    return-object p0
.end method

.method public setCookieBannerGlobalRulesSubFramesEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1019
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhGlobalRulesSubFramesEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1020
    return-object p0
.end method

.method public setCookieBannerMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 973
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 974
    return-object p0
.end method

.method public setCookieBannerModePrivateBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1121
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCbhModePrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1122
    return-object p0
.end method

.method public setCookieBehavior(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 917
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehavior:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 918
    return-object p0
.end method

.method public setCookieBehaviorPrivateMode(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 939
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookieBehaviorPrivateMode:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 940
    return-object p0
.end method

.method public setCookiePurging(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 962
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mCookiePurging:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 963
    return-object p0
.end method

.method public setEmailTrackerBlockingPrivateBrowsing(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1039
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtbPrivateBrowsing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1040
    return-object p0
.end method

.method public setEnhancedTrackingProtectionCategory(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 797
    if-nez p1, :cond_0

    .line 798
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string/jumbo v0, "standard"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    goto :goto_0

    .line 799
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 800
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string/jumbo v0, "strict"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    goto :goto_0

    .line 801
    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 802
    iget-object p1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpCategory:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const-string v0, "custom"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 805
    :cond_2
    :goto_0
    return-object p0
.end method

.method public setEnhancedTrackingProtectionLevel(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 5

    .line 782
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p1, v3, :cond_1

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v4, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v3

    .line 783
    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 782
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 784
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mEtpStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    if-ne p1, v2, :cond_2

    move v1, v3

    :cond_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 785
    return-object p0
.end method

.method public varargs setQueryParameterStrippingAllowList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 695
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingAllowList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 696
    return-object p0
.end method

.method public setQueryParameterStrippingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1050
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1051
    return-object p0
.end method

.method public setQueryParameterStrippingPrivateBrowsingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 1071
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingPrivateBrowsingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 1072
    return-object p0
.end method

.method public varargs setQueryParameterStrippingStripList([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 717
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mQueryParameterStrippingStripList:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 718
    return-object p0
.end method

.method public setSafeBrowsing(I)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 830
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbMalware:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbMalware(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 831
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbPhishing:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbPhishing(I)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 832
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSbHarmfulAddon:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->catToSbHarmfulAddon(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 833
    return-object p0
.end method

.method public varargs setSafeBrowsingMalwareTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 739
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingMalwareTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 740
    return-object p0
.end method

.method public varargs setSafeBrowsingPhishingTable([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 672
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingPhishingTable:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 673
    return-object p0
.end method

.method public varargs setSafeBrowsingProviders([Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 6

    .line 609
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 611
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 612
    iget-object v3, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v5, p0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 615
    :cond_0
    return-object p0
.end method

.method public setSafeBrowsingV5Enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 2

    .line 644
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    const-string v1, "google5"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 645
    if-nez v0, :cond_0

    .line 646
    return-object p0

    .line 649
    :cond_0
    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 650
    return-object p0
.end method

.method public setStrictSocialTrackingProtection(Z)Lorg/mozilla/geckoview/ContentBlocking$Settings;
    .locals 1

    .line 818
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mStStrict:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 819
    return-object p0
.end method

.method protected updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 4

    .line 577
    invoke-super {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 579
    check-cast p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;

    .line 580
    iget-object p1, p1, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 581
    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$Settings;->mSafeBrowsingProviders:Ljava/util/Map;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v3, p0, v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    goto :goto_0

    .line 583
    :cond_0
    return-void
.end method
