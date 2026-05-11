.class public Lorg/mozilla/geckoview/MediaSession$Metadata;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Metadata"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    }
.end annotation


# instance fields
.field public final album:Ljava/lang/String;

.field public final artist:Ljava/lang/String;

.field public final artwork:Lorg/mozilla/geckoview/Image;

.field public final title:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/Image;)V
    .locals 0

    .line 353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 354
    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->title:Ljava/lang/String;

    .line 355
    iput-object p2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artist:Ljava/lang/String;

    .line 356
    iput-object p3, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->album:Ljava/lang/String;

    .line 357
    iput-object p4, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artwork:Lorg/mozilla/geckoview/Image;

    .line 358
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/MediaSession$Metadata;
    .locals 5

    .line 392
    const-string v0, "artwork"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 394
    new-instance v1, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;

    invoke-direct {v1}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;-><init>()V

    .line 397
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 398
    invoke-static {v4}, Lorg/mozilla/gecko/util/ImageResource;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/ImageResource;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->add(Lorg/mozilla/gecko/util/ImageResource;)Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;

    .line 397
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 401
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$Metadata;

    .line 402
    const-string/jumbo v2, "title"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 403
    const-string v3, "artist"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 404
    const-string v4, "album"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Lorg/mozilla/geckoview/Image;

    .line 405
    invoke-virtual {v1}, Lorg/mozilla/gecko/util/ImageResource$Collection$Builder;->build()Lorg/mozilla/gecko/util/ImageResource$Collection;

    move-result-object v1

    invoke-direct {v4, v1}, Lorg/mozilla/geckoview/Image;-><init>(Lorg/mozilla/gecko/util/ImageResource$Collection;)V

    invoke-direct {v0, v2, v3, p0, v4}, Lorg/mozilla/geckoview/MediaSession$Metadata;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/Image;)V

    .line 401
    return-object v0
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 410
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 411
    const-string/jumbo v1, "title"

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    const-string v1, "artist"

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    const-string v1, "album"

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->album:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Metadata {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 420
    nop

    .line 421
    const-string/jumbo v1, "title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->title:Ljava/lang/String;

    .line 422
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 423
    const-string v2, ", artist="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artist:Ljava/lang/String;

    .line 424
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 425
    const-string v2, ", album="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->album:Ljava/lang/String;

    .line 426
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 427
    const-string v2, ", artwork="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/MediaSession$Metadata;->artwork:Lorg/mozilla/geckoview/Image;

    .line 428
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 429
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
