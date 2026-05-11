.class public Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CreateTabDetails"
.end annotation


# instance fields
.field public final active:Ljava/lang/Boolean;

.field public final cookieStoreId:Ljava/lang/String;

.field public final discarded:Ljava/lang/Boolean;

.field public final index:Ljava/lang/Integer;

.field public final openInReaderMode:Ljava/lang/Boolean;

.field public final pinned:Ljava/lang/Boolean;

.field public final url:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 755
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 756
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->active:Ljava/lang/Boolean;

    .line 757
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->cookieStoreId:Ljava/lang/String;

    .line 758
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->discarded:Ljava/lang/Boolean;

    .line 759
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->index:Ljava/lang/Integer;

    .line 760
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->openInReaderMode:Ljava/lang/Boolean;

    .line 761
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 762
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->url:Ljava/lang/String;

    .line 763
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 765
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 766
    const-string v0, "active"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->active:Ljava/lang/Boolean;

    .line 767
    const-string v0, "cookieStoreId"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->cookieStoreId:Ljava/lang/String;

    .line 768
    const-string v0, "discarded"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->discarded:Ljava/lang/Boolean;

    .line 769
    const-string v0, "index"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->index:Ljava/lang/Integer;

    .line 770
    const-string v0, "openInReaderMode"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->openInReaderMode:Ljava/lang/Boolean;

    .line 771
    const-string v0, "pinned"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->pinned:Ljava/lang/Boolean;

    .line 772
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;->url:Ljava/lang/String;

    .line 773
    return-void
.end method
