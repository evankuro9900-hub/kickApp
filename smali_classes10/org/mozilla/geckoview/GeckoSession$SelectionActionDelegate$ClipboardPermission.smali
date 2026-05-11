.class public Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClipboardPermission"
.end annotation


# instance fields
.field public final screenPoint:Landroid/graphics/Point;

.field public final type:I

.field public final uri:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 4586
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4587
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->uri:Ljava/lang/String;

    .line 4588
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->type:I

    .line 4589
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    .line 4590
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 4592
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4593
    const-string/jumbo v0, "uri"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->uri:Ljava/lang/String;

    .line 4594
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->type:I

    .line 4595
    const-string v0, "screenPoint"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getPoint(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    .line 4596
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
