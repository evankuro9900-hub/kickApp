.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;
.super Ljava/lang/Object;
.source "RendererCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities$Capabilities;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities$TunnelingSupport;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities$AdaptiveSupport;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities$FormatSupport;
    }
.end annotation


# static fields
.field public static final ADAPTIVE_NOT_SEAMLESS:I = 0x8

.field public static final ADAPTIVE_NOT_SUPPORTED:I = 0x0

.field public static final ADAPTIVE_SEAMLESS:I = 0x10

.field public static final ADAPTIVE_SUPPORT_MASK:I = 0x18

.field public static final FORMAT_EXCEEDS_CAPABILITIES:I = 0x3

.field public static final FORMAT_HANDLED:I = 0x4

.field public static final FORMAT_SUPPORT_MASK:I = 0x7

.field public static final FORMAT_UNSUPPORTED_DRM:I = 0x2

.field public static final FORMAT_UNSUPPORTED_SUBTYPE:I = 0x1

.field public static final FORMAT_UNSUPPORTED_TYPE:I = 0x0

.field public static final TUNNELING_NOT_SUPPORTED:I = 0x0

.field public static final TUNNELING_SUPPORTED:I = 0x20

.field public static final TUNNELING_SUPPORT_MASK:I = 0x20


# direct methods
.method public static create(I)I
    .locals 1
    .param p0, "formatSupport"    # I

    .line 179
    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(III)I

    move-result v0

    return v0
.end method

.method public static create(III)I
    .locals 1
    .param p0, "formatSupport"    # I
    .param p1, "adaptiveSupport"    # I
    .param p2, "tunnelingSupport"    # I

    .line 198
    or-int v0, p0, p1

    or-int/2addr v0, p2

    return v0
.end method

.method public static getAdaptiveSupport(I)I
    .locals 1
    .param p0, "supportFlags"    # I

    .line 224
    and-int/lit8 v0, p0, 0x18

    return v0
.end method

.method public static getFormatSupport(I)I
    .locals 1
    .param p0, "supportFlags"    # I

    .line 211
    and-int/lit8 v0, p0, 0x7

    return v0
.end method

.method public static getFormatSupportString(I)Ljava/lang/String;
    .locals 1
    .param p0, "formatSupport"    # I

    .line 247
    packed-switch p0, :pswitch_data_0

    .line 259
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 249
    :pswitch_0
    const-string v0, "YES"

    return-object v0

    .line 251
    :pswitch_1
    const-string v0, "NO_EXCEEDS_CAPABILITIES"

    return-object v0

    .line 253
    :pswitch_2
    const-string v0, "NO_UNSUPPORTED_DRM"

    return-object v0

    .line 255
    :pswitch_3
    const-string v0, "NO_UNSUPPORTED_TYPE"

    return-object v0

    .line 257
    :pswitch_4
    const-string v0, "NO"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getTunnelingSupport(I)I
    .locals 1
    .param p0, "supportFlags"    # I

    .line 237
    and-int/lit8 v0, p0, 0x20

    return v0
.end method


# virtual methods
.method public abstract getTrackType()I
.end method

.method public abstract supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation
.end method

.method public abstract supportsMixedMimeTypeAdaptation()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
        }
    .end annotation
.end method
