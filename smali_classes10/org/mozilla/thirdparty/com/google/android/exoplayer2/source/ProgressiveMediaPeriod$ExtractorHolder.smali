.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;
.super Ljava/lang/Object;
.source "ProgressiveMediaPeriod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ExtractorHolder"
.end annotation


# instance fields
.field private extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

.field private final extractors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)V
    .locals 0
    .param p1, "extractors"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 1050
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1051
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 1052
    return-void
.end method


# virtual methods
.method public release()V
    .locals 1

    .line 1100
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    if-eqz v0, :cond_0

    .line 1101
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->release()V

    .line 1102
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 1104
    :cond_0
    return-void
.end method

.method public selectExtractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 5
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p3, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1069
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    if-eqz v0, :cond_0

    .line 1070
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    return-object v0

    .line 1072
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    array-length v0, v0

    .line 1075
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 1072
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 1073
    aget-object v0, v1, v2

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    goto :goto_2

    .line 1075
    :cond_1
    array-length v0, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, v1, v2

    .line 1077
    .local v3, "extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    :try_start_0
    invoke-interface {v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1078
    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1084
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 1079
    goto :goto_1

    .line 1084
    :catchall_0
    move-exception v0

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 1085
    throw v0

    .line 1081
    :catch_0
    move-exception v4

    .line 1084
    :cond_2
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 1085
    nop

    .line 1075
    .end local v3    # "extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1087
    :cond_3
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    if-eqz v0, :cond_4

    .line 1095
    :goto_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    invoke-interface {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V

    .line 1096
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    return-object v0

    .line 1088
    :cond_4
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/UnrecognizedInputFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "None of the available extractors ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ProgressiveMediaPeriod$ExtractorHolder;->extractors:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 1090
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getCommaDelimitedSimpleClassNames([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") could read the stream."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/UnrecognizedInputFormatException;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    throw v0
.end method
