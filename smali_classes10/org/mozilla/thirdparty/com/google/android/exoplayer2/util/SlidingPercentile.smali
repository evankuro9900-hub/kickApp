.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;
.super Ljava/lang/Object;
.source "SlidingPercentile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    }
.end annotation


# static fields
.field private static final INDEX_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_RECYCLED_SAMPLES:I = 0x5

.field private static final SORT_ORDER_BY_INDEX:I = 0x1

.field private static final SORT_ORDER_BY_VALUE:I = 0x0

.field private static final SORT_ORDER_NONE:I = -0x1

.field private static final VALUE_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private currentSortOrder:I

.field private final maxWeight:I

.field private nextSampleIndex:I

.field private recycledSampleCount:I

.field private final recycledSamples:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

.field private final samples:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;",
            ">;"
        }
    .end annotation
.end field

.field private totalWeight:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->INDEX_COMPARATOR:Ljava/util/Comparator;

    .line 39
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->VALUE_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "maxWeight"    # I

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->maxWeight:I

    .line 63
    const/4 v0, 0x5

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSamples:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    .line 65
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->currentSortOrder:I

    .line 66
    return-void
.end method

.method private ensureSortedByIndex()V
    .locals 3

    .line 134
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->currentSortOrder:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 135
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->INDEX_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 136
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->currentSortOrder:I

    .line 138
    :cond_0
    return-void
.end method

.method private ensureSortedByValue()V
    .locals 2

    .line 144
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->currentSortOrder:I

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->VALUE_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 146
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->currentSortOrder:I

    .line 148
    :cond_0
    return-void
.end method

.method static synthetic lambda$static$0(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;)I
    .locals 2
    .param p0, "a"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    .param p1, "b"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    .line 38
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->index:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->index:I

    sub-int/2addr v0, v1

    return v0
.end method

.method static synthetic lambda$static$1(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;)I
    .locals 2
    .param p0, "a"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    .param p1, "b"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    .line 40
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->value:F

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->value:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    return v0
.end method


# virtual methods
.method public addSample(IF)V
    .locals 6
    .param p1, "weight"    # I
    .param p2, "value"    # F

    .line 83
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->ensureSortedByIndex()V

    .line 85
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSampleCount:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSamples:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSampleCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSampleCount:I

    aget-object v0, v0, v1

    goto :goto_0

    .line 86
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$1;)V

    :goto_0
    nop

    .line 87
    .local v0, "newSample":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->nextSampleIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->nextSampleIndex:I

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->index:I

    .line 88
    iput p1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->weight:I

    .line 89
    iput p2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->value:F

    .line 90
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    add-int/2addr v1, p1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    .line 93
    :goto_1
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->maxWeight:I

    if-le v1, v2, :cond_3

    .line 94
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->maxWeight:I

    sub-int/2addr v1, v2

    .line 95
    .local v1, "excessWeight":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    .line 96
    .local v2, "oldestSample":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->weight:I

    if-gt v4, v1, :cond_1

    .line 97
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    iget v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->weight:I

    sub-int/2addr v4, v5

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    .line 98
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 99
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSampleCount:I

    const/4 v4, 0x5

    if-ge v3, v4, :cond_2

    .line 100
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSamples:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSampleCount:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->recycledSampleCount:I

    aput-object v2, v3, v4

    goto :goto_2

    .line 103
    :cond_1
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->weight:I

    sub-int/2addr v3, v1

    iput v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->weight:I

    .line 104
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    sub-int/2addr v3, v1

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    .line 106
    .end local v1    # "excessWeight":I
    .end local v2    # "oldestSample":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    :cond_2
    :goto_2
    goto :goto_1

    .line 107
    :cond_3
    return-void
.end method

.method public getPercentile(F)F
    .locals 5
    .param p1, "percentile"    # F

    .line 116
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->ensureSortedByValue()V

    .line 117
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 118
    .local v0, "desiredWeight":F
    const/4 v1, 0x0

    .line 119
    .local v1, "accumulatedWeight":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 127
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    .line 119
    if-ge v2, v3, :cond_1

    .line 120
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    .line 121
    .local v3, "currentSample":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->weight:I

    add-int/2addr v1, v4

    .line 122
    int-to-float v4, v1

    cmpl-float v4, v4, v0

    if-ltz v4, :cond_0

    .line 123
    iget v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->value:F

    return v4

    .line 119
    .end local v3    # "currentSample":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 127
    .end local v2    # "i":I
    :cond_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const/high16 v2, 0x7fc00000    # Float.NaN

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile$Sample;->value:F

    :goto_1
    return v2
.end method

.method public reset()V
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->samples:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 71
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->currentSortOrder:I

    .line 72
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->nextSampleIndex:I

    .line 73
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->totalWeight:I

    .line 74
    return-void
.end method
