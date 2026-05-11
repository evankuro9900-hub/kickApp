.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
.super Ljava/lang/Object;
.source "AdPlaybackState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AdGroup"
.end annotation


# instance fields
.field public final count:I

.field public final durationsUs:[J

.field public final states:[I

.field public final uris:[Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 59
    const/4 v0, 0x0

    new-array v1, v0, [I

    new-array v2, v0, [Landroid/net/Uri;

    new-array v0, v0, [J

    const/4 v3, -0x1

    invoke-direct {p0, v3, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    .line 64
    return-void
.end method

.method private constructor <init>(I[I[Landroid/net/Uri;[J)V
    .locals 2
    .param p1, "count"    # I
    .param p2, "states"    # [I
    .param p3, "uris"    # [Landroid/net/Uri;
    .param p4, "durationsUs"    # [J

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    array-length v0, p2

    array-length v1, p3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 69
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    .line 70
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    .line 71
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    .line 72
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    .line 73
    return-void
.end method

.method private static copyDurationsUsWithSpaceForAdCount([JI)[J
    .locals 4
    .param p0, "durationsUs"    # [J
    .param p1, "count"    # I

    .line 235
    array-length v0, p0

    .line 236
    .local v0, "oldDurationsUsCount":I
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 237
    .local v1, "newDurationsUsCount":I
    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p0

    .line 238
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {p0, v0, v1, v2, v3}, Ljava/util/Arrays;->fill([JIIJ)V

    .line 239
    return-object p0
.end method

.method private static copyStatesWithSpaceForAdCount([II)[I
    .locals 3
    .param p0, "states"    # [I
    .param p1, "count"    # I

    .line 226
    array-length v0, p0

    .line 227
    .local v0, "oldStateCount":I
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 228
    .local v1, "newStateCount":I
    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    .line 229
    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Ljava/util/Arrays;->fill([IIII)V

    .line 230
    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 106
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 107
    return v0

    .line 109
    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 112
    :cond_1
    move-object v2, p1

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    .line 113
    .local v2, "adGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    .line 114
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    .line 115
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    .line 116
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 113
    :goto_0
    return v0

    .line 110
    .end local v2    # "adGroup":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    :cond_3
    :goto_1
    return v1
.end method

.method public getFirstAdIndexToPlay()I
    .locals 1

    .line 80
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->getNextAdIndexToPlay(I)I

    move-result v0

    return v0
.end method

.method public getNextAdIndexToPlay(I)I
    .locals 3
    .param p1, "lastPlayedAdIndex"    # I

    .line 88
    add-int/lit8 v0, p1, 0x1

    .line 89
    .local v0, "nextAdIndexToPlay":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 90
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, v0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, v0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 92
    goto :goto_1

    .line 94
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 96
    :cond_1
    :goto_1
    return v0
.end method

.method public hasUnplayedAds()Z
    .locals 2

    .line 101
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->getFirstAdIndexToPlay()I

    move-result v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 121
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    .line 122
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    .line 123
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v2

    add-int/2addr v0, v2

    .line 124
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([J)I

    move-result v2

    add-int/2addr v1, v2

    .line 125
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public withAdCount(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    .locals 4
    .param p1, "count"    # I

    .line 134
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    array-length v0, v0

    if-gt v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 135
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyStatesWithSpaceForAdCount([II)[I

    move-result-object v0

    .line 136
    .local v0, "states":[I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    invoke-static {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyDurationsUsWithSpaceForAdCount([JI)[J

    move-result-object v1

    .line 137
    .local v1, "durationsUs":[J
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    invoke-static {v2, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/Uri;

    .line 138
    .local v2, "uris":[Landroid/net/Uri;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    invoke-direct {v3, p1, v0, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    return-object v3
.end method

.method public withAdDurationsUs([J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    .locals 4
    .param p1, "durationsUs"    # [J

    .line 194
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    array-length v0, p1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    array-length v1, v1

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 195
    array-length v0, p1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 196
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    array-length v0, v0

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyDurationsUsWithSpaceForAdCount([JI)[J

    move-result-object p1

    .line 198
    :cond_2
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    invoke-direct {v0, v1, v2, v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    return-object v0
.end method

.method public withAdState(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    .locals 5
    .param p1, "state"    # I
    .param p2, "index"    # I

    .line 174
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    if-ge p2, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 175
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    add-int/lit8 v1, p2, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyStatesWithSpaceForAdCount([II)[I

    move-result-object v0

    .line 176
    .local v0, "states":[I
    aget v1, v0, p2

    if-eqz v1, :cond_2

    aget v1, v0, p2

    if-eq v1, v3, :cond_2

    aget v1, v0, p2

    if-ne v1, p1, :cond_3

    :cond_2
    move v2, v3

    :cond_3
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 181
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    array-length v1, v1

    array-length v2, v0

    .line 183
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    .line 181
    if-ne v1, v2, :cond_4

    .line 182
    goto :goto_2

    .line 183
    :cond_4
    array-length v1, v0

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyDurationsUsWithSpaceForAdCount([JI)[J

    move-result-object v3

    :goto_2
    nop

    .line 186
    .local v3, "durationsUs":[J
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    array-length v1, v1

    array-length v2, v0

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    if-ne v1, v2, :cond_5

    goto :goto_3

    :cond_5
    array-length v1, v0

    invoke-static {v4, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, [Landroid/net/Uri;

    .line 187
    .local v4, "uris":[Landroid/net/Uri;
    :goto_3
    aput p1, v0, p2

    .line 188
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    invoke-direct {v1, v2, v0, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    return-object v1
.end method

.method public withAdUri(Landroid/net/Uri;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "index"    # I

    .line 151
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    if-ge p2, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    :goto_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 152
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    add-int/lit8 v1, p2, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyStatesWithSpaceForAdCount([II)[I

    move-result-object v0

    .line 153
    .local v0, "states":[I
    aget v1, v0, p2

    if-nez v1, :cond_2

    move v2, v3

    :cond_2
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 155
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    array-length v1, v1

    array-length v2, v0

    .line 157
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    .line 155
    if-ne v1, v2, :cond_3

    .line 156
    goto :goto_2

    .line 157
    :cond_3
    array-length v1, v0

    invoke-static {v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->copyDurationsUsWithSpaceForAdCount([JI)[J

    move-result-object v4

    :goto_2
    nop

    .line 158
    .local v4, "durationsUs":[J
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    array-length v2, v0

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/Uri;

    .line 159
    .local v1, "uris":[Landroid/net/Uri;
    aput-object p1, v1, p2

    .line 160
    aput v3, v0, p2

    .line 161
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    invoke-direct {v2, v3, v0, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    return-object v2
.end method

.method public withAllAdsSkipped()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;
    .locals 5

    .line 207
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->count:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 208
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    const/4 v1, 0x0

    new-array v2, v1, [I

    new-array v3, v1, [Landroid/net/Uri;

    new-array v4, v1, [J

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    return-object v0

    .line 214
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    array-length v0, v0

    .line 215
    .local v0, "count":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->states:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    .line 216
    .local v1, "states":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_3

    .line 217
    aget v3, v1, v2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    aget v3, v1, v2

    if-nez v3, :cond_2

    .line 218
    :cond_1
    const/4 v3, 0x2

    aput v3, v1, v2

    .line 216
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 221
    .end local v2    # "i":I
    :cond_3
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->uris:[Landroid/net/Uri;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;->durationsUs:[J

    invoke-direct {v2, v0, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ads/AdPlaybackState$AdGroup;-><init>(I[I[Landroid/net/Uri;[J)V

    return-object v2
.end method
