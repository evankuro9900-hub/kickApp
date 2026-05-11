.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;
.super Ljava/lang/Object;
.source "Id3Decoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Id3Header"
.end annotation


# instance fields
.field private final framesSize:I

.field private final isUnsynchronized:Z

.field private final majorVersion:I


# direct methods
.method public constructor <init>(IZI)V
    .locals 0
    .param p1, "majorVersion"    # I
    .param p2, "isUnsynchronized"    # Z
    .param p3, "framesSize"    # I

    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 835
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->majorVersion:I

    .line 836
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->isUnsynchronized:Z

    .line 837
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->framesSize:I

    .line 838
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    .line 828
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->majorVersion:I

    return v0
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    .line 828
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->framesSize:I

    return v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;

    .line 828
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$Id3Header;->isUnsynchronized:Z

    return v0
.end method
