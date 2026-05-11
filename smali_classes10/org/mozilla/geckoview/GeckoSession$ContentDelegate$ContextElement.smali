.class public Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContextElement"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement$Type;
    }
.end annotation


# static fields
.field public static final TYPE_AUDIO:I = 0x3

.field public static final TYPE_IMAGE:I = 0x1

.field public static final TYPE_NONE:I = 0x0

.field public static final TYPE_VIDEO:I = 0x2


# instance fields
.field public final altText:Ljava/lang/String;

.field public final baseUri:Ljava/lang/String;

.field final extensionMenus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$Menu;",
            ">;"
        }
    .end annotation
.end field

.field public final linkText:Ljava/lang/String;

.field public final linkUri:Ljava/lang/String;

.field public final srcUri:Ljava/lang/String;

.field public final textContent:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .annotation runtime Lorg/mozilla/geckoview/DeprecationSchedule;
        id = "context-element-api-updates"
        version = 0x97
    .end annotation
.end field

.field public final title:Ljava/lang/String;

.field public final type:I


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .annotation runtime Lorg/mozilla/geckoview/DeprecationSchedule;
        id = "context-element-api-updates"
        version = 0x97
    .end annotation

    .line 4088
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4089
    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 4055
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4056
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->baseUri:Ljava/lang/String;

    .line 4057
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkUri:Ljava/lang/String;

    .line 4058
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->title:Ljava/lang/String;

    .line 4059
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->altText:Ljava/lang/String;

    .line 4060
    invoke-static {p5}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->getType(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->type:I

    .line 4061
    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->srcUri:Ljava/lang/String;

    .line 4062
    iput-object p7, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->textContent:Ljava/lang/String;

    .line 4063
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->extensionMenus:Ljava/util/List;

    .line 4064
    iput-object p8, p0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkText:Ljava/lang/String;

    .line 4065
    return-void
.end method

.method private static getType(Ljava/lang/String;)I
    .locals 1

    .line 4092
    const-string v0, "HTMLImageElement"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4093
    const/4 p0, 0x1

    return p0

    .line 4094
    :cond_0
    const-string v0, "HTMLVideoElement"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4095
    const/4 p0, 0x2

    return p0

    .line 4096
    :cond_1
    const-string v0, "HTMLAudioElement"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 4097
    const/4 p0, 0x3

    return p0

    .line 4099
    :cond_2
    const/4 p0, 0x0

    return p0
.end method
