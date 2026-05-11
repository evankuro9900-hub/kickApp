.class final Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession$Metadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 365
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 366
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/MediaSession$Metadata;)V
    .locals 0

    .line 368
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 369
    invoke-virtual {p1}, Lorg/mozilla/geckoview/MediaSession$Metadata;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 370
    return-void
.end method


# virtual methods
.method album(Ljava/lang/String;)Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    .locals 2

    .line 386
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "album"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    return-object p0
.end method

.method artist(Ljava/lang/String;)Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    .locals 2

    .line 380
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "artist"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    return-object p0
.end method

.method title(Ljava/lang/String;)Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;
    .locals 2

    .line 374
    iget-object v0, p0, Lorg/mozilla/geckoview/MediaSession$Metadata$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string/jumbo v1, "title"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    return-object p0
.end method
