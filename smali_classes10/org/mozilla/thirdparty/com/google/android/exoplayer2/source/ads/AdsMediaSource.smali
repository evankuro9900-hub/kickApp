.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;
.source "AdsMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdLoadException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;",
        ">;"
    }
.end annotation


# static fields
.field private static final DUMMY_CONTENT_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;


# instance fields
.field private adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

.field private final adMediaSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

.field private adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

.field private final adViewProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;

.field private final adsLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;

.field private componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

.field private final contentMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

.field private contentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

.field private final mainHandler:Landroid/os/Handler;

.field private final maskingMediaPeriodByAdMediaSource:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;",
            ">;>;"
        }
    .end annotation
.end field

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 123
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->DUMMY_CONTENT_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;)V
    .locals 2
    .param p1, "contentMediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "adMediaSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
    .param p3, "adsLoader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;
    .param p4, "adViewProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;

    .line 175
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;-><init>()V

    .line 176
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 177
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adMediaSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

    .line 178
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adsLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;

    .line 179
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adViewProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;

    .line 180
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->mainHandler:Landroid/os/Handler;

    .line 181
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maskingMediaPeriodByAdMediaSource:Ljava/util/Map;

    .line 182
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 183
    const/4 v0, 0x0

    new-array v1, v0, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 184
    new-array v0, v0, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 185
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;->getSupportedTypes()[I

    move-result-object v0

    invoke-interface {p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;->setSupportedContentTypes([I)V

    .line 186
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;)V
    .locals 1
    .param p1, "contentMediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "dataSourceFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;
    .param p3, "adsLoader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;
    .param p4, "adViewProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;

    .line 155
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;

    invoke-direct {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaSource$Factory;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V

    invoke-direct {p0, p1, v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;)V

    .line 160
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 57
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->createEventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 57
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->onAdPlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;)V

    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;
    .param p1, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 57
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->createEventDispatcher(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;

    .line 57
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->mainHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;

    .line 57
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adsLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;

    return-object v0
.end method

.method private static getAdDurations([[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)[[J
    .locals 6
    .param p0, "adTimelines"    # [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p1, "period"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 343
    array-length v0, p0

    new-array v0, v0, [[J

    .line 344
    .local v0, "adDurations":[[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 345
    aget-object v2, p0, v1

    array-length v2, v2

    new-array v2, v2, [J

    aput-object v2, v0, v1

    .line 346
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_1
    aget-object v3, p0, v1

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 347
    aget-object v3, v0, v1

    .line 348
    aget-object v4, p0, v1

    aget-object v4, v4, v2

    if-nez v4, :cond_0

    .line 349
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_2

    .line 350
    :cond_0
    aget-object v4, p0, v1

    aget-object v4, v4, v2

    const/4 v5, 0x0

    invoke-virtual {v4, v5, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriod(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->getDurationUs()J

    move-result-wide v4

    :goto_2
    aput-wide v4, v3, v2

    .line 346
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 344
    .end local v2    # "j":I
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 353
    .end local v1    # "i":I
    :cond_2
    return-object v0
.end method

.method private maybeUpdateSourceInfo()V
    .locals 4

    .line 330
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 331
    .local v0, "contentTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 332
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->getAdDurations([[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)[[J

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->withAdDurationsUs([[J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 334
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    if-nez v1, :cond_0

    .line 335
    move-object v1, v0

    goto :goto_0

    .line 336
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    invoke-direct {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/SinglePeriodAdTimeline;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;)V

    :goto_0
    nop

    .line 337
    .local v1, "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->refreshSourceInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 339
    .end local v1    # "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    :cond_1
    return-void
.end method

.method private onAdPlaybackState(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;)V
    .locals 3
    .param p1, "adPlaybackState"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 296
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    if-nez v0, :cond_0

    .line 297
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    new-array v0, v0, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 298
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    const/4 v1, 0x0

    new-array v2, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 299
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    new-array v0, v0, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 300
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 302
    :cond_0
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 303
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maybeUpdateSourceInfo()V

    .line 304
    return-void
.end method

.method private onAdSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 7
    .param p1, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 314
    invoke-virtual {p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 315
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    aget-object v0, v0, p2

    aput-object p4, v0, p3

    .line 316
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maskingMediaPeriodByAdMediaSource:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 317
    .local v0, "mediaPeriods":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;>;"
    if-eqz v0, :cond_1

    .line 318
    invoke-virtual {p4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object v1

    .line 319
    .local v1, "periodUid":Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 320
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    .line 321
    .local v3, "mediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->id:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    invoke-direct {v4, v1, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;J)V

    .line 323
    .local v4, "adSourceMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 319
    .end local v3    # "mediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    .end local v4    # "adSourceMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 326
    .end local v1    # "periodUid":Ljava/lang/Object;
    .end local v2    # "i":I
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maybeUpdateSourceInfo()V

    .line 327
    return-void
.end method

.method private onContentSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 2
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 307
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 308
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 309
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maybeUpdateSourceInfo()V

    .line 310
    return-void
.end method


# virtual methods
.method public createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;
    .locals 12
    .param p1, "id"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "allocator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;
    .param p3, "startPositionUs"    # J

    .line 205
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 206
    .local v6, "adPlaybackState":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    iget v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    if-lez v0, :cond_3

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 207
    iget v7, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 208
    .local v7, "adGroupIndex":I
    iget v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    .line 209
    .local v8, "adIndexInAdGroup":I
    iget-object v0, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    aget-object v0, v0, v7

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    aget-object v0, v0, v8

    .line 210
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/net/Uri;

    .line 211
    .local v9, "adUri":Landroid/net/Uri;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v0, v0, v7

    array-length v0, v0

    if-gt v0, v8, :cond_0

    .line 212
    add-int/lit8 v0, v8, 0x1

    .line 213
    .local v0, "adCount":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v3, v3, v7

    .line 214
    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aput-object v3, v1, v7

    .line 215
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    aget-object v3, v3, v7

    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    aput-object v3, v1, v7

    .line 217
    .end local v0    # "adCount":I
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v0, v0, v7

    aget-object v0, v0, v8

    .line 218
    .local v0, "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    if-nez v0, :cond_1

    .line 219
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adMediaSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;

    invoke-interface {v1, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;->createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-result-object v0

    .line 220
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    aget-object v1, v1, v7

    aput-object v0, v1, v8

    .line 221
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maskingMediaPeriodByAdMediaSource:Ljava/util/Map;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    move-object v1, v0

    goto :goto_0

    .line 218
    :cond_1
    move-object v1, v0

    .line 224
    .end local v0    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .local v1, "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    :goto_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)V

    .line 226
    .local v0, "maskingMediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;

    invoke-direct {v3, p0, v9, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$AdPrepareErrorListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Landroid/net/Uri;II)V

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->setPrepareErrorListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod$PrepareErrorListener;)V

    .line 228
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maskingMediaPeriodByAdMediaSource:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 229
    .local v3, "mediaPeriods":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;>;"
    if-nez v3, :cond_2

    .line 230
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    aget-object v4, v4, v7

    aget-object v4, v4, v8

    .line 231
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 232
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getUidOfPeriod(I)Ljava/lang/Object;

    move-result-object v4

    .line 233
    .local v4, "periodUid":Ljava/lang/Object;
    new-instance v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v10, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    invoke-direct {v5, v4, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;J)V

    .line 234
    .local v5, "adSourceMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 235
    .end local v4    # "periodUid":Ljava/lang/Object;
    .end local v5    # "adSourceMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    goto :goto_1

    .line 238
    :cond_2
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    :goto_1
    return-object v0

    .line 242
    .end local v0    # "maskingMediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    .end local v1    # "mediaSource":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .end local v3    # "mediaPeriods":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;>;"
    .end local v7    # "adGroupIndex":I
    .end local v8    # "adIndexInAdGroup":I
    .end local v9    # "adUri":Landroid/net/Uri;
    :cond_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Allocator;J)V

    .line 244
    .local v0, "mediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->createPeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 245
    return-object v0
.end method

.method protected bridge synthetic getMediaPeriodIdForChildMediaPeriodId(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 0

    .line 57
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->getMediaPeriodIdForChildMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object p1

    return-object p1
.end method

.method protected getMediaPeriodIdForChildMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .locals 1
    .param p1, "childId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 290
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;->getTag()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$prepareSourceInternal$0$org-mozilla-thirdparty-com-google-android-exoplayer2-source-ads-AdsMediaSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;)V
    .locals 2
    .param p1, "componentListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

    .line 200
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adsLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adViewProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;

    invoke-interface {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;->start(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$EventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader$AdViewProvider;)V

    return-void
.end method

.method protected bridge synthetic onChildSourceInfoRefreshed(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 0

    .line 57
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->onChildSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    return-void
.end method

.method protected onChildSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V
    .locals 2
    .param p1, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .param p2, "mediaSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .param p3, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 276
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 277
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    .line 278
    .local v0, "adGroupIndex":I
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    .line 279
    .local v1, "adIndexInAdGroup":I
    invoke-direct {p0, p2, v0, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->onAdSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 280
    .end local v0    # "adGroupIndex":I
    .end local v1    # "adIndexInAdGroup":I
    goto :goto_0

    .line 281
    :cond_0
    invoke-direct {p0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->onContentSourceInfoRefreshed(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)V

    .line 283
    :goto_0
    return-void
.end method

.method protected prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 3
    .param p1, "mediaTransferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 196
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->prepareSourceInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 197
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;)V

    .line 198
    .local v0, "componentListener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

    .line 199
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->DUMMY_CONTENT_MEDIA_PERIOD_ID:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentMediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->prepareChildSource(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;)V

    .line 200
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 201
    return-void
.end method

.method public releasePeriod(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;)V
    .locals 3
    .param p1, "mediaPeriod"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaPeriod;

    .line 251
    move-object v0, p1

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;

    .line 252
    .local v0, "maskingMediaPeriod":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maskingMediaPeriodByAdMediaSource:Ljava/util/Map;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->mediaSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 253
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 254
    .local v1, "mediaPeriods":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;>;"
    if-eqz v1, :cond_0

    .line 255
    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 257
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MaskingMediaPeriod;->releasePeriod()V

    .line 258
    return-void
.end method

.method protected releaseSourceInternal()V
    .locals 3

    .line 262
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeMediaSource;->releaseSourceInternal()V

    .line 263
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;->release()V

    .line 264
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->componentListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$ComponentListener;

    .line 265
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->maskingMediaPeriodByAdMediaSource:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 266
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->contentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 267
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adPlaybackState:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 268
    const/4 v0, 0x0

    new-array v1, v0, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupMediaSources:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;

    .line 269
    new-array v0, v0, [[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adGroupTimelines:[[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 270
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource;->adsLoader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsMediaSource$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdsLoader;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    return-void
.end method
