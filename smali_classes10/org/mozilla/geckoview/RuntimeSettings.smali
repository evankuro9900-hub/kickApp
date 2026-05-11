.class public abstract Lorg/mozilla/geckoview/RuntimeSettings;
.super Ljava/lang/Object;
.source "RuntimeSettings.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/RuntimeSettings$Pref;,
        Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;,
        Lorg/mozilla/geckoview/RuntimeSettings$Builder;
    }
.end annotation


# instance fields
.field private final mChildren:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/RuntimeSettings;",
            ">;"
        }
    .end annotation
.end field

.field private mParent:Lorg/mozilla/geckoview/RuntimeSettings;

.field private final mPrefs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 235
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings;-><init>(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 236
    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 1

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    .line 245
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mChildren:Ljava/util/ArrayList;

    .line 247
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->setParent(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 248
    return-void
.end method

.method private addChild(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 1

    .line 306
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mChildren:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 307
    return-void
.end method

.method private forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "*>;>;)V"
        }
    .end annotation

    .line 338
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mChildren:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings;

    .line 339
    invoke-direct {v1, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 340
    goto :goto_0

    .line 342
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 343
    invoke-interface {p1, v1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 344
    goto :goto_1

    .line 345
    :cond_1
    return-void
.end method

.method static synthetic lambda$commitResetPrefs$1(Ljava/util/ArrayList;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 1

    .line 359
    invoke-virtual {p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->hasDefault()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    move-result v0

    if-nez v0, :cond_0

    .line 360
    return-void

    .line 362
    :cond_0
    iget-object p1, p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 363
    return-void
.end method

.method static synthetic lambda$getPrefsMap$0(Landroidx/collection/ArrayMap;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 1

    .line 326
    iget-object v0, p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setParent(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 295
    iget-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    if-eqz p1, :cond_0

    .line 296
    iget-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/RuntimeSettings;->addChild(Lorg/mozilla/geckoview/RuntimeSettings;)V

    .line 298
    :cond_0
    return-void
.end method


# virtual methods
.method addPref(Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/RuntimeSettings$Pref<",
            "*>;)V"
        }
    .end annotation

    .line 315
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    return-void
.end method

.method commitResetPrefs()V
    .locals 3

    .line 354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 355
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda0;-><init>(Ljava/util/ArrayList;)V

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/RuntimeSettings;->forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 365
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 366
    const-string v2, "names"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;Ljava/util/Collection;)V

    .line 367
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v2, "GeckoView:ResetUserPrefs"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 368
    return-void
.end method

.method public describeContents()I
    .locals 1

    .line 373
    const/4 v0, 0x0

    return v0
.end method

.method getPrefsMap()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 325
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    .line 326
    new-instance v1, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda1;-><init>(Landroidx/collection/ArrayMap;)V

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/RuntimeSettings;->forAllPrefs(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 328
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 282
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mParent:Lorg/mozilla/geckoview/RuntimeSettings;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    return-object v0

    .line 285
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 3

    .line 392
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 393
    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->hasDefault()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 396
    nop

    .line 397
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 398
    goto :goto_1

    .line 402
    :cond_0
    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;

    .line 403
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v2

    .line 404
    if-eqz v2, :cond_1

    .line 405
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/RuntimeSettings$PrefWithoutDefault;->commit(Ljava/lang/Object;)V

    .line 408
    :cond_1
    :goto_1
    goto :goto_0

    .line 409
    :cond_2
    return-void
.end method

.method protected updatePrefs(Lorg/mozilla/geckoview/RuntimeSettings;)V
    .locals 4

    .line 257
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v2, "Settings must be compatible"

    if-ne v0, v1, :cond_3

    .line 261
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 262
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    iget-object v1, v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    iget-object v3, v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 265
    iget-object v1, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->isSet()Z

    move-result v1

    if-nez v1, :cond_0

    .line 266
    goto :goto_1

    .line 270
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 271
    iget-object v3, p1, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit(Ljava/lang/Object;)V

    .line 261
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 263
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 273
    :cond_2
    return-void

    .line 258
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 379
    iget-object p2, p0, Lorg/mozilla/geckoview/RuntimeSettings;->mPrefs:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    .line 380
    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 381
    goto :goto_0

    .line 382
    :cond_0
    return-void
.end method
