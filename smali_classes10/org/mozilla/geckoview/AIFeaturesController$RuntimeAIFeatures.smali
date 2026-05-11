.class public Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures;
.super Ljava/lang/Object;
.source "AIFeaturesController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RuntimeAIFeatures"
.end annotation


# static fields
.field private static final LIST_FEATURES_EVENT:Ljava/lang/String; = "GeckoView:AIFeature:ListFeatures"

.field private static final RESET_FEATURE_EVENT:Ljava/lang/String; = "GeckoView:AIFeature:Reset"

.field private static final SET_FEATURE_ENABLED_EVENT:Ljava/lang/String; = "GeckoView:AIFeature:SetEnabled"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$listFeatures$0(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 61
    :try_start_0
    const-string v1, "features"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 62
    if-eqz p0, :cond_1

    .line 63
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 64
    const-string v4, "featureId"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 65
    if-eqz v4, :cond_0

    .line 66
    invoke-static {v3}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    move-result-object v3

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 70
    :cond_1
    return-object v0

    .line 71
    :catch_0
    move-exception p0

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "An issue occurred while deserializing AI features: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AIFeaturesController"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    const/4 v0, -0x2

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    throw p0
.end method

.method static synthetic lambda$resetFeature$3(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 128
    return-object p0
.end method

.method static synthetic lambda$resetFeature$4(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 130
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 131
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 132
    const-string v0, "Unknown AI feature"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 133
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    const/4 v0, -0x3

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    return-object p0

    .line 135
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    const/4 v0, -0x5

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    return-object p0
.end method

.method static synthetic lambda$setFeatureEnablement$1(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 99
    return-object p0
.end method

.method static synthetic lambda$setFeatureEnablement$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 101
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 102
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 103
    const-string v0, "Unknown AI feature"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 104
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    const/4 v0, -0x3

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    throw p0

    .line 106
    :cond_0
    new-instance p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;

    const/4 v0, -0x4

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeaturesException;-><init>(I)V

    throw p0
.end method

.method public static listFeatures()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;",
            ">;>;"
        }
    .end annotation

    .line 51
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 55
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 56
    const-string v1, "GeckoView:AIFeature:ListFeatures"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda4;-><init>()V

    .line 57
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 55
    return-object v0
.end method

.method public static resetFeature(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 118
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 122
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 123
    const-string v1, "featureId"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 126
    const-string v1, "GeckoView:AIFeature:Reset"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda2;-><init>()V

    new-instance v1, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda3;-><init>()V

    .line 127
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 125
    return-object p0
.end method

.method public static setFeatureEnablement(Ljava/lang/String;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 88
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 92
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 93
    const-string v1, "featureId"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string p0, "isEnabled"

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 96
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 97
    const-string p1, "GeckoView:AIFeature:SetEnabled"

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda0;-><init>()V

    new-instance v0, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/AIFeaturesController$RuntimeAIFeatures$$ExternalSyntheticLambda1;-><init>()V

    .line 98
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    .line 96
    return-object p0
.end method
