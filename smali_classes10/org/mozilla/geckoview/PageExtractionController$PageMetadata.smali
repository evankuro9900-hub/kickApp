.class public Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;
.super Ljava/lang/Object;
.source "PageExtractionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PageMetadata"
.end annotation


# instance fields
.field public final language:Ljava/lang/String;

.field public final structuredDataTypes:[Ljava/lang/String;

.field public final wordCount:I


# direct methods
.method public constructor <init>([Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->structuredDataTypes:[Ljava/lang/String;

    .line 38
    iput p2, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->wordCount:I

    .line 39
    iput-object p3, p0, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;->language:Ljava/lang/String;

    .line 40
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;
    .locals 3

    .line 43
    const-string/jumbo v0, "structuredDataTypes"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 44
    const-string/jumbo v1, "wordCount"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 45
    const-string v2, "language"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 47
    new-instance v2, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;

    invoke-direct {v2, v0, v1, p0}, Lorg/mozilla/geckoview/PageExtractionController$PageMetadata;-><init>([Ljava/lang/String;ILjava/lang/String;)V

    return-object v2
.end method
