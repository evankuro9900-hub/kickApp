.class public Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
.super Ljava/lang/Object;
.source "AIFeaturesController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AIFeature"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    }
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final isAllowed:Z

.field public final isEnabled:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    .line 155
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 156
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 157
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)V
    .locals 1

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmId(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    .line 166
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmIsEnabled(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 167
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->-$$Nest$fgetmIsAllowed(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 168
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;Lorg/mozilla/geckoview/AIFeaturesController-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;-><init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)V

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
    .locals 4

    .line 229
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 230
    return-object v0

    .line 233
    :cond_0
    :try_start_0
    const-string v1, "featureId"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 234
    if-nez v1, :cond_1

    .line 235
    return-object v0

    .line 237
    :cond_1
    const-string v2, "isEnabled"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 238
    const-string v3, "isAllowed"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 239
    new-instance v3, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    invoke-direct {v3, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isEnabled(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isAllowed(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->build()Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 240
    :catch_0
    move-exception p0

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not deserialize AIFeature object: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "AIFeaturesController"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AIFeature { id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isAllowed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
