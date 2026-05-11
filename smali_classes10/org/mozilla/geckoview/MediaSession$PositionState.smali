.class public Lorg/mozilla/geckoview/MediaSession$PositionState;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PositionState"
.end annotation


# instance fields
.field public final duration:D

.field public final playbackRate:D

.field public final position:D


# direct methods
.method protected constructor <init>(DDD)V
    .locals 0

    .line 456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 457
    iput-wide p1, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 458
    iput-wide p3, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 459
    iput-wide p5, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 460
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$PositionState;
    .locals 7

    .line 463
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$PositionState;

    .line 464
    const-string v1, "duration"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 465
    const-string v3, "position"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    .line 466
    const-string v5, "playbackRate"

    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/MediaSession$PositionState;-><init>(DDD)V

    .line 463
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PositionState {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 472
    nop

    .line 473
    const-string v1, "duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->duration:D

    .line 474
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 475
    const-string v2, ", position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->position:D

    .line 476
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 477
    const-string v2, ", playbackRate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/geckoview/MediaSession$PositionState;->playbackRate:D

    .line 478
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 479
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
