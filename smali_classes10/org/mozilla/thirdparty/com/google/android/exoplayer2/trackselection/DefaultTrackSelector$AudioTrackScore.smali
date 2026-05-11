.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;
.super Ljava/lang/Object;
.source "DefaultTrackSelector.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1c
    name = "AudioTrackScore"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;",
        ">;"
    }
.end annotation


# instance fields
.field private final bitrate:I

.field private final channelCount:I

.field private final isDefaultSelectionFlag:Z

.field public final isWithinConstraints:Z

.field private final isWithinRendererCapabilities:Z

.field private final language:Ljava/lang/String;

.field private final localeLanguageMatchIndex:I

.field private final localeLanguageScore:I

.field private final parameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

.field private final preferredLanguageScore:I

.field private final sampleRate:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;I)V
    .locals 6
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "parameters"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;
    .param p3, "formatSupport"    # I

    .line 2624
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2625
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->parameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    .line 2626
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->normalizeUndeterminedLanguageToNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->language:Ljava/lang/String;

    .line 2627
    const/4 v0, 0x0

    invoke-static {p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->isSupported(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinRendererCapabilities:Z

    .line 2628
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->preferredAudioLanguage:Ljava/lang/String;

    .line 2629
    invoke-static {p1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getFormatLanguageScore(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;Z)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->preferredLanguageScore:I

    .line 2633
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isDefaultSelectionFlag:Z

    .line 2634
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->channelCount:I

    .line 2635
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleRate:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->sampleRate:I

    .line 2636
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->bitrate:I

    .line 2637
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->bitrate:I

    iget v4, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioBitrate:I

    if-gt v1, v4, :cond_2

    :cond_1
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    if-eq v1, v3, :cond_3

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->channelCount:I

    iget v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->maxAudioChannelCount:I

    if-gt v1, v3, :cond_2

    goto :goto_1

    :cond_2
    move v2, v0

    :cond_3
    :goto_1
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinConstraints:Z

    .line 2641
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getSystemLanguageCodes()[Ljava/lang/String;

    move-result-object v1

    .line 2642
    .local v1, "localeLanguages":[Ljava/lang/String;
    const v2, 0x7fffffff

    .line 2643
    .local v2, "bestMatchIndex":I
    const/4 v3, 0x0

    .line 2644
    .local v3, "bestMatchScore":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    array-length v5, v1

    if-ge v4, v5, :cond_5

    .line 2645
    aget-object v5, v1, v4

    .line 2646
    invoke-static {p1, v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->getFormatLanguageScore(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/lang/String;Z)I

    move-result v5

    .line 2648
    .local v5, "score":I
    if-lez v5, :cond_4

    .line 2649
    move v2, v4

    .line 2650
    move v3, v5

    .line 2651
    goto :goto_3

    .line 2644
    .end local v5    # "score":I
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 2654
    .end local v4    # "i":I
    :cond_5
    :goto_3
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageMatchIndex:I

    .line 2655
    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageScore:I

    .line 2656
    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 2605
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;)I
    .locals 4
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;

    .line 2667
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinRendererCapabilities:Z

    iget-boolean v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinRendererCapabilities:Z

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v0, v1, :cond_1

    .line 2668
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinRendererCapabilities:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    return v2

    .line 2670
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->preferredLanguageScore:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->preferredLanguageScore:I

    if-eq v0, v1, :cond_2

    .line 2671
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->preferredLanguageScore:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->preferredLanguageScore:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$300(II)I

    move-result v0

    return v0

    .line 2673
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinConstraints:Z

    iget-boolean v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinConstraints:Z

    if-eq v0, v1, :cond_4

    .line 2674
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinConstraints:Z

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    :goto_1
    return v2

    .line 2676
    :cond_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->parameters:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    iget-boolean v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->forceLowestBitrate:Z

    if-eqz v0, :cond_6

    .line 2677
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->bitrate:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->bitrate:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$400(II)I

    move-result v0

    .line 2678
    .local v0, "bitrateComparison":I
    if-eqz v0, :cond_6

    .line 2679
    if-lez v0, :cond_5

    move v2, v3

    :cond_5
    return v2

    .line 2682
    .end local v0    # "bitrateComparison":I
    :cond_6
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isDefaultSelectionFlag:Z

    iget-boolean v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isDefaultSelectionFlag:Z

    if-eq v0, v1, :cond_8

    .line 2683
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isDefaultSelectionFlag:Z

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_7
    move v2, v3

    :goto_2
    return v2

    .line 2685
    :cond_8
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageMatchIndex:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageMatchIndex:I

    if-eq v0, v1, :cond_9

    .line 2686
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageMatchIndex:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageMatchIndex:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$300(II)I

    move-result v0

    neg-int v0, v0

    return v0

    .line 2688
    :cond_9
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageScore:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageScore:I

    if-eq v0, v1, :cond_a

    .line 2689
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageScore:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->localeLanguageScore:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$300(II)I

    move-result v0

    return v0

    .line 2693
    :cond_a
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinConstraints:Z

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->isWithinRendererCapabilities:Z

    if-eqz v0, :cond_b

    goto :goto_3

    :cond_b
    move v2, v3

    .line 2694
    .local v2, "resultSign":I
    :goto_3
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->channelCount:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->channelCount:I

    if-eq v0, v1, :cond_c

    .line 2695
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->channelCount:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->channelCount:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$300(II)I

    move-result v0

    mul-int/2addr v0, v2

    return v0

    .line 2697
    :cond_c
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->sampleRate:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->sampleRate:I

    if-eq v0, v1, :cond_d

    .line 2698
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->sampleRate:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->sampleRate:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$300(II)I

    move-result v0

    mul-int/2addr v0, v2

    return v0

    .line 2700
    :cond_d
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->language:Ljava/lang/String;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->language:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 2702
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->bitrate:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector$AudioTrackScore;->bitrate:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/DefaultTrackSelector;->access$300(II)I

    move-result v0

    mul-int/2addr v0, v2

    return v0

    .line 2704
    :cond_e
    const/4 v0, 0x0

    return v0
.end method
