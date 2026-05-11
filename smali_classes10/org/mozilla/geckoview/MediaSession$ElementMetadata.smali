.class public Lorg/mozilla/geckoview/MediaSession$ElementMetadata;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ElementMetadata"
.end annotation


# instance fields
.field public final audioTrackCount:I

.field public final duration:D

.field public final height:J

.field public final source:Ljava/lang/String;

.field public final videoTrackCount:I

.field public final width:J


# direct methods
.method public constructor <init>(Ljava/lang/String;DJJII)V
    .locals 0

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->source:Ljava/lang/String;

    .line 308
    iput-wide p2, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->duration:D

    .line 309
    iput-wide p4, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->width:J

    .line 310
    iput-wide p6, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->height:J

    .line 311
    iput p8, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->audioTrackCount:I

    .line 312
    iput p9, p0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;->videoTrackCount:I

    .line 313
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$ElementMetadata;
    .locals 13

    .line 317
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;

    .line 318
    const-string/jumbo v1, "src"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 319
    const-string v2, "duration"

    const-wide/16 v3, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 320
    const-string/jumbo v4, "width"

    const-wide/16 v5, 0x0

    invoke-virtual {p0, v4, v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 321
    const-string v4, "height"

    invoke-virtual {p0, v4, v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 322
    const-string v6, "audioTrackCount"

    const/4 v9, 0x0

    invoke-virtual {p0, v6, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 323
    const-string/jumbo v10, "videoTrackCount"

    invoke-virtual {p0, v10, v9}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    move-wide v11, v7

    move v8, v6

    move-wide v6, v4

    move-wide v4, v11

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/geckoview/MediaSession$ElementMetadata;-><init>(Ljava/lang/String;DJJII)V

    .line 317
    return-object v0
.end method
