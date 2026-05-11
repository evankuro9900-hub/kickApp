.class public Lorg/mozilla/geckoview/ContentBlocking;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsing;,
        Lorg/mozilla/geckoview/ContentBlocking$AntiTracking;,
        Lorg/mozilla/geckoview/ContentBlocking$CookieBehavior;,
        Lorg/mozilla/geckoview/ContentBlocking$BounceTrackingProtectionMode;,
        Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCBounceTrackingProtectionMode;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCookieBannerMode;,
        Lorg/mozilla/geckoview/ContentBlocking$CookieBannerMode;,
        Lorg/mozilla/geckoview/ContentBlocking$Delegate;,
        Lorg/mozilla/geckoview/ContentBlocking$BlockEvent;,
        Lorg/mozilla/geckoview/ContentBlocking$EtpCategory;,
        Lorg/mozilla/geckoview/ContentBlocking$CBEtpCategory;,
        Lorg/mozilla/geckoview/ContentBlocking$EtpLevel;,
        Lorg/mozilla/geckoview/ContentBlocking$CBEtpLevel;,
        Lorg/mozilla/geckoview/ContentBlocking$CBCookieBehavior;,
        Lorg/mozilla/geckoview/ContentBlocking$CBSafeBrowsing;,
        Lorg/mozilla/geckoview/ContentBlocking$CBAntiTracking;,
        Lorg/mozilla/geckoview/ContentBlocking$Settings;
    }
.end annotation


# static fields
.field private static final AD:Ljava/lang/String; = "ads-track-digest256"

.field private static final ANALYTIC:Ljava/lang/String; = "analytics-track-digest256"

.field private static final CONTENT:Ljava/lang/String; = "content-track-digest256"

.field private static final CRYPTOMINING:Ljava/lang/String; = "base-cryptomining-track-digest256"

.field private static final EMAIL:Ljava/lang/String; = "base-email-track-digest256"

.field private static final FINGERPRINTING:Ljava/lang/String; = "base-fingerprinting-track-digest256"

.field public static final GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field public static final GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field public static final GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

.field private static final HARMFULADDON:Ljava/lang/String; = "harmful-addon-block-digest256"

.field private static final SOCIAL:Ljava/lang/String; = "social-track-digest256"

.field private static final STATE_COOKIES_BLOCKED_ALL:J = 0x40000000L

.field private static final STATE_COOKIES_BLOCKED_FOREIGN:J = 0x80L

.field private static final STATE_COOKIES_BLOCKED_SOCIALTRACKER:J = 0x1000000L

.field private static final STATE_COOKIES_BLOCKED_TRACKER:J = 0x20000000L

.field private static final STATE_COOKIES_LOADED:J = 0x8000L

.field private static final STATE_COOKIES_LOADED_SOCIALTRACKER:J = 0x80000L

.field private static final STATE_COOKIES_LOADED_TRACKER:J = 0x40000L

.field private static final STP:Ljava/lang/String; = "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

.field private static final TEST:Ljava/lang/String; = "moztest-track-simple"


# direct methods
.method static bridge synthetic -$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->listsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmapToBounceTrackingProtectionMode(I)I
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->mapToBounceTrackingProtectionMode(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smprefToLists(Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/ContentBlocking;->prefToLists(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 22

    .line 28
    nop

    .line 29
    const-string v0, "google"

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 30
    const-string v1, "2.2"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "goog-badbinurl-shavar"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "goog-downloadwhite-digest256"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "goog-phish-shavar"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-string v3, "googpub-phish-shavar"

    const/4 v7, 0x3

    aput-object v3, v2, v7

    const-string v3, "goog-malware-shavar"

    const/4 v8, 0x4

    aput-object v3, v2, v8

    const-string v3, "goog-unwanted-shavar"

    const/4 v9, 0x5

    aput-object v3, v2, v9

    .line 31
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 38
    const-string v2, "https://safebrowsing.google.com/safebrowsing/downloads?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2&key=%GOOGLE_SAFEBROWSING_API_KEY%"

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 40
    const-string v2, "https://safebrowsing.google.com/safebrowsing/gethash?client=SAFEBROWSING_ID&appver=%MAJOR_VERSION%&pver=2.2"

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 42
    const-string v2, "https://safebrowsing.google.com/safebrowsing/diagnostic?site="

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 43
    const-string v3, "https://%LOCALE%.phish-error.mozilla.com/?url="

    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 44
    const-string v10, "https://%LOCALE%.malware-error.mozilla.com/?url="

    invoke-virtual {v0, v10}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 45
    const-string v11, "https://developers.google.com/safe-browsing/v4/advisory"

    invoke-virtual {v0, v11}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 46
    const-string v12, "Google Safe Browsing"

    invoke-virtual {v0, v12}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_LEGACY_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 50
    nop

    .line 51
    const-string v0, "google4"

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 52
    const-string v13, "4"

    invoke-virtual {v0, v13}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    const/4 v13, 0x7

    new-array v14, v13, [Ljava/lang/String;

    const-string v15, "goog-badbinurl-proto"

    aput-object v15, v14, v4

    const-string v16, "goog-downloadwhite-proto"

    aput-object v16, v14, v5

    const-string v17, "goog-phish-proto"

    aput-object v17, v14, v6

    const-string v18, "googpub-phish-proto"

    aput-object v18, v14, v7

    const-string v19, "goog-malware-proto"

    aput-object v19, v14, v8

    const-string v20, "goog-unwanted-proto"

    aput-object v20, v14, v9

    const-string v21, "goog-harmful-proto"

    aput-object v21, v14, v1

    .line 53
    invoke-virtual {v0, v14}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 61
    const-string v14, "https://safebrowsing.googleapis.com/v4/threatListUpdates:fetch?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    invoke-virtual {v0, v14}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 63
    const-string v14, "https://safebrowsing.googleapis.com/v4/fullHashes:find?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    invoke-virtual {v0, v14}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 65
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 67
    invoke-virtual {v0, v10}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 68
    invoke-virtual {v0, v11}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 69
    invoke-virtual {v0, v12}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 70
    const-string v14, "https://safebrowsing.googleapis.com/v4/threatHits?$ct=application/x-protobuf&key=%GOOGLE_SAFEBROWSING_API_KEY%&$httpMethod=POST"

    invoke-virtual {v0, v14}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->dataSharingUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 72
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->dataSharingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 76
    nop

    .line 77
    const-string v0, "google5"

    invoke-static {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->withName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    const/16 v14, 0x8

    new-array v14, v14, [Ljava/lang/String;

    aput-object v15, v14, v4

    aput-object v16, v14, v5

    aput-object v17, v14, v6

    aput-object v18, v14, v7

    aput-object v19, v14, v8

    aput-object v20, v14, v9

    aput-object v21, v14, v1

    const-string v1, "goog-globalcache-proto"

    aput-object v1, v14, v13

    .line 78
    invoke-virtual {v0, v14}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 87
    const-string v1, "https://safebrowsing.googleapis.com/v5/hashLists:batchGet?key=%GOOGLE_SAFEBROWSING_API_KEY%"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 89
    const-string v1, "https://safebrowsing.googleapis.com/v5/hashes:search?key=%GOOGLE_SAFEBROWSING_API_KEY%"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 92
    invoke-virtual {v0, v3}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v10}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 94
    invoke-virtual {v0, v11}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0, v12}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 96
    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/ContentBlocking;->GOOGLE_SAFE_BROWSING_V5_PROVIDER:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 76
    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static atListToAtCat(Ljava/lang/String;)I
    .locals 3

    .line 2162
    nop

    .line 2164
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2165
    return v0

    .line 2167
    :cond_0
    const-string v1, "moztest-track-simple"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 2168
    const/16 v0, 0x20

    .line 2170
    :cond_1
    const-string v1, "ads-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_2

    .line 2171
    or-int/lit8 v0, v0, 0x2

    .line 2173
    :cond_2
    const-string v1, "analytics-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_3

    .line 2174
    or-int/lit8 v0, v0, 0x4

    .line 2176
    :cond_3
    const-string/jumbo v1, "social-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v1, v2, :cond_4

    .line 2177
    or-int/lit8 v0, v0, 0x8

    .line 2179
    :cond_4
    const-string v1, "content-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-eq p0, v2, :cond_5

    .line 2180
    or-int/lit8 v0, v0, 0x10

    .line 2182
    :cond_5
    return v0
.end method

.method static catToAtPref(I)Ljava/lang/String;
    .locals 3

    .line 2075
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2077
    and-int/lit8 v1, p0, 0x20

    const/16 v2, 0x2c

    if-eqz v1, :cond_0

    .line 2078
    const-string v1, "moztest-track-simple"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2080
    :cond_0
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_1

    .line 2081
    const-string v1, "ads-track-digest256"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2083
    :cond_1
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_2

    .line 2084
    const-string v1, "analytics-track-digest256"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2086
    :cond_2
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_3

    .line 2087
    const-string/jumbo v1, "social-track-digest256"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2089
    :cond_3
    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_4

    .line 2090
    const-string p0, "content-track-digest256"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2092
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_5

    .line 2093
    const-string p0, ""

    return-object p0

    .line 2096
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static catToCmListPref(I)Ljava/lang/String;
    .locals 1

    .line 2104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2106
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_0

    .line 2107
    const-string p0, "base-cryptomining-track-digest256"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2109
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static catToCmPref(I)Z
    .locals 0

    .line 2100
    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToEtbPref(I)Z
    .locals 0

    .line 2141
    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToFpListPref(I)Ljava/lang/String;
    .locals 1

    .line 2117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2119
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_0

    .line 2120
    const-string p0, "base-fingerprinting-track-digest256"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2122
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static catToFpPref(I)Z
    .locals 0

    .line 2113
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToPref(IILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2154
    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    .line 2155
    return-object p2

    .line 2157
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method static catToSbHarmfulAddon(I)Z
    .locals 0

    .line 2071
    and-int/lit16 p0, p0, 0x4000

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToSbMalware(I)Z
    .locals 0

    .line 2063
    and-int/lit16 p0, p0, 0x1c00

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToSbPhishing(I)Z
    .locals 0

    .line 2067
    and-int/lit16 p0, p0, 0x2000

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static catToStPref(I)Z
    .locals 0

    .line 2137
    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static cmListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2186
    nop

    .line 2187
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2188
    return v0

    .line 2190
    :cond_0
    const-string v1, "base-cryptomining-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2191
    const/16 v0, 0x40

    .line 2193
    :cond_1
    return v0
.end method

.method static errorToSbCat(J)I
    .locals 2

    .line 2220
    const-wide v0, 0x805d001fL

    cmp-long v0, p0, v0

    if-nez v0, :cond_0

    .line 2221
    const/16 p0, 0x2000

    return p0

    .line 2223
    :cond_0
    const-wide v0, 0x805d001eL

    cmp-long v0, p0, v0

    if-nez v0, :cond_1

    .line 2224
    const/16 p0, 0x400

    return p0

    .line 2226
    :cond_1
    const-wide/32 v0, -0x7fa2ffd2

    cmp-long v0, p0, v0

    if-nez v0, :cond_2

    .line 2227
    const/16 p0, 0x4000

    return p0

    .line 2229
    :cond_2
    const-wide v0, 0x805d0023L

    cmp-long v0, p0, v0

    if-nez v0, :cond_3

    .line 2230
    const/16 p0, 0x800

    return p0

    .line 2232
    :cond_3
    const-wide v0, 0x805d0026L

    cmp-long p0, p0, v0

    if-nez p0, :cond_4

    .line 2233
    const/16 p0, 0x1000

    return p0

    .line 2235
    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method static etbListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2208
    nop

    .line 2209
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2210
    return v0

    .line 2212
    :cond_0
    const-string v1, "base-email-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2213
    const/16 v0, 0x200

    .line 2215
    :cond_1
    return v0
.end method

.method static fpListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2126
    nop

    .line 2127
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2128
    return v0

    .line 2130
    :cond_0
    const-string v1, "base-fingerprinting-track-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2131
    const/16 v0, 0x80

    .line 2133
    :cond_1
    return v0
.end method

.method static geckoCatToCbCat(J)I
    .locals 6

    .line 2257
    const-wide/32 v0, 0x8000

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 2260
    return v1

    .line 2262
    :cond_0
    const-wide/16 v4, 0x80

    and-long/2addr v4, p0

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1

    .line 2263
    const/4 p0, 0x1

    return p0

    .line 2267
    :cond_1
    const-wide/32 v4, 0x210c0000

    and-long/2addr v4, p0

    cmp-long v0, v4, v2

    if-eqz v0, :cond_2

    .line 2273
    const/4 p0, 0x4

    return p0

    .line 2275
    :cond_2
    const-wide/32 v4, 0x40000000

    and-long/2addr p0, v4

    cmp-long p0, p0, v2

    if-eqz p0, :cond_3

    .line 2276
    return v1

    .line 2279
    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method static isBlockingGeckoCbCat(J)Z
    .locals 2

    .line 2248
    const-wide/32 v0, 0x61000080

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static varargs listsToPref([Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1699
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1701
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 1702
    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1708
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1709
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1701
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1705
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "List name cannot contain \',\' character."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1713
    :cond_1
    array-length p0, p0

    if-lez p0, :cond_2

    .line 1714
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1717
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final mapToBounceTrackingProtectionMode(I)I
    .locals 0

    .line 2344
    packed-switch p0, :pswitch_data_0

    .line 2351
    const/4 p0, 0x0

    return p0

    .line 2349
    :pswitch_0
    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static prefToLists(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 1721
    if-eqz p0, :cond_0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method static sbHarmfulAddonToSbCat(Z)I
    .locals 0

    .line 2059
    if-eqz p0, :cond_0

    const/16 p0, 0x4000

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static sbMalwareToSbCat(Z)I
    .locals 0

    .line 2049
    if-eqz p0, :cond_0

    .line 2050
    const/16 p0, 0x1c00

    goto :goto_0

    .line 2051
    :cond_0
    const/4 p0, 0x0

    .line 2049
    :goto_0
    return p0
.end method

.method static sbPhishingToSbCat(Z)I
    .locals 0

    .line 2055
    if-eqz p0, :cond_0

    const/16 p0, 0x2000

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static stListToAtCat(Ljava/lang/String;)I
    .locals 2

    .line 2197
    nop

    .line 2198
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2199
    return v0

    .line 2201
    :cond_0
    const-string/jumbo v1, "social-tracking-protection-facebook-digest256,social-tracking-protection-linkedin-digest256,social-tracking-protection-twitter-digest256"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    .line 2202
    const/16 v0, 0x100

    .line 2204
    :cond_1
    return v0
.end method
