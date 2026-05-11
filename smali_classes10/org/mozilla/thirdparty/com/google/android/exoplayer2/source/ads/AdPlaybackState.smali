.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
.super Ljava/lang/Object;
.source "AdPlaybackState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdState;
    }
.end annotation


# static fields
.field public static final AD_STATE_AVAILABLE:I = 0x1

.field public static final AD_STATE_ERROR:I = 0x4

.field public static final AD_STATE_PLAYED:I = 0x3

.field public static final AD_STATE_SKIPPED:I = 0x2

.field public static final AD_STATE_UNAVAILABLE:I

.field public static final NONE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;


# instance fields
.field public final adGroupCount:I

.field public final adGroupTimesUs:[J

.field public final adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

.field public final adResumePositionUs:J

.field public final contentDurationUs:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 270
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    const/4 v1, 0x0

    new-array v1, v1, [J

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->NONE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    return-void
.end method

.method public varargs constructor <init>([J)V
    .locals 4
    .param p1, "adGroupTimesUs"    # [J

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    array-length v0, p1

    .line 294
    .local v0, "count":I
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    .line 295
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    .line 296
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 297
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 298
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>()V

    aput-object v3, v2, v1

    .line 297
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 300
    .end local v1    # "i":I
    :cond_0
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    .line 301
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    .line 302
    return-void
.end method

.method private constructor <init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V
    .locals 1
    .param p1, "adGroupTimesUs"    # [J
    .param p2, "adGroups"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    .param p3, "adResumePositionUs"    # J
    .param p5, "contentDurationUs"    # J

    .line 305
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 306
    array-length v0, p2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    .line 307
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    .line 308
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 309
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    .line 310
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    .line 311
    return-void
.end method

.method private isPositionBeforeAdGroup(JI)Z
    .locals 10
    .param p1, "positionUs"    # J
    .param p3, "adGroupIndex"    # I

    .line 475
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 477
    return v3

    .line 479
    :cond_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    aget-wide v4, v2, p3

    .line 480
    .local v4, "adGroupPositionUs":J
    cmp-long v0, v4, v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 481
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v6, v8

    if-eqz v0, :cond_1

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    cmp-long v0, p1, v6

    if-gez v0, :cond_2

    :cond_1
    move v3, v1

    :cond_2
    return v3

    .line 483
    :cond_3
    cmp-long v0, p1, v4

    if-gez v0, :cond_4

    move v3, v1

    :cond_4
    return v3
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 450
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 451
    return v0

    .line 453
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 456
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    .line 457
    .local v2, "that":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    if-ne v3, v4, :cond_2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_2

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    .line 460
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 461
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 457
    :goto_0
    return v0

    .line 454
    .end local v2    # "that":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    :cond_3
    :goto_1
    return v1
.end method

.method public getAdGroupIndexAfterPositionUs(JJ)I
    .locals 7
    .param p1, "positionUs"    # J
    .param p3, "periodDurationUs"    # J

    .line 345
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    const/4 v3, -0x1

    if-eqz v2, :cond_4

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, p3, v4

    if-eqz v2, :cond_0

    cmp-long v2, p1, p3

    if-ltz v2, :cond_0

    goto :goto_1

    .line 351
    :cond_0
    const/4 v2, 0x0

    .line 352
    .local v2, "index":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    array-length v4, v4

    if-ge v2, v4, :cond_2

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    aget-wide v5, v4, v2

    cmp-long v4, v5, v0

    if-eqz v4, :cond_2

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    aget-wide v5, v4, v2

    cmp-long v4, p1, v5

    if-gez v4, :cond_1

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    aget-object v4, v4, v2

    .line 354
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->hasUnplayedAds()Z

    move-result v4

    if-nez v4, :cond_2

    .line 355
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 357
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    array-length v0, v0

    if-ge v2, v0, :cond_3

    move v3, v2

    :cond_3
    return v3

    .line 347
    .end local v2    # "index":I
    :cond_4
    :goto_1
    return v3
.end method

.method public getAdGroupIndexForPositionUs(J)I
    .locals 2
    .param p1, "positionUs"    # J

    .line 326
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .line 327
    .local v0, "index":I
    :goto_0
    if-ltz v0, :cond_0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->isPositionBeforeAdGroup(JI)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 328
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 330
    :cond_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->hasUnplayedAds()Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    const/4 v1, -0x1

    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 4

    .line 466
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    .line 467
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    long-to-int v2, v2

    add-int/2addr v1, v2

    .line 468
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    long-to-int v2, v2

    add-int/2addr v0, v2

    .line 469
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([J)I

    move-result v2

    add-int/2addr v1, v2

    .line 470
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    .line 471
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public withAdCount(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adGroupIndex"    # I
    .param p2, "adCount"    # I

    .line 366
    if-lez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 367
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    aget-object v0, v0, p1

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    if-ne v0, p2, :cond_1

    .line 368
    return-object p0

    .line 370
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 371
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAdCount(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v0

    aput-object v0, v3, p1

    .line 372
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withAdDurationsUs([[J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adDurationUs"    # [[J

    .line 421
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 422
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    const/4 v0, 0x0

    .local v0, "adGroupIndex":I
    :goto_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupCount:I

    if-ge v0, v1, :cond_0

    .line 423
    aget-object v1, v3, v0

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAdDurationsUs([J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v1

    aput-object v1, v3, v0

    .line 422
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 425
    .end local v0    # "adGroupIndex":I
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withAdLoadError(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adGroupIndex"    # I
    .param p2, "adIndexInAdGroup"    # I

    .line 402
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 403
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    aget-object v0, v3, p1

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAdState(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v0

    aput-object v0, v3, p1

    .line 404
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withAdResumePositionUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adResumePositionUs"    # J

    .line 431
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    .line 432
    return-object p0

    .line 434
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    move-wide v4, p1

    .end local p1    # "adResumePositionUs":J
    .local v4, "adResumePositionUs":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withAdUri(IILandroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adGroupIndex"    # I
    .param p2, "adIndexInAdGroup"    # I
    .param p3, "uri"    # Landroid/net/Uri;

    .line 378
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 379
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    aget-object v0, v3, p1

    invoke-virtual {v0, p3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAdUri(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v0

    aput-object v0, v3, p1

    .line 380
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withContentDurationUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "contentDurationUs"    # J

    .line 441
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    .line 442
    return-object p0

    .line 444
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    move-wide v6, p1

    .end local p1    # "contentDurationUs":J
    .local v6, "contentDurationUs":J
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withPlayedAd(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adGroupIndex"    # I
    .param p2, "adIndexInAdGroup"    # I

    .line 386
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 387
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    aget-object v0, v3, p1

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAdState(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v0

    aput-object v0, v3, p1

    .line 388
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withSkippedAd(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adGroupIndex"    # I
    .param p2, "adIndexInAdGroup"    # I

    .line 394
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 395
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    aget-object v0, v3, p1

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAdState(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v0

    aput-object v0, v3, p1

    .line 396
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method

.method public withSkippedAdGroup(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
    .locals 8
    .param p1, "adGroupIndex"    # I

    .line 413
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroups:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 414
    .local v3, "adGroups":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    aget-object v0, v3, p1

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->withAllAdsSkipped()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    move-result-object v0

    aput-object v0, v3, p1

    .line 415
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adGroupTimesUs:[J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->adResumePositionUs:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;->contentDurationUs:J

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;-><init>([J[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;JJ)V

    return-object v1
.end method
