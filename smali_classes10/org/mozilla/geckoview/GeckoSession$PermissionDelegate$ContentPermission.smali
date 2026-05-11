.class public Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContentPermission"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission$Value;
    }
.end annotation


# static fields
.field public static final VALUE_ALLOW:I = 0x1

.field public static final VALUE_DENY:I = 0x2

.field public static final VALUE_PROMPT:I = 0x3


# instance fields
.field public final contextId:Ljava/lang/String;

.field private final mPrincipal:Ljava/lang/String;

.field public final permission:I

.field public final privateMode:Z

.field public final thirdPartyOrigin:Ljava/lang/String;

.field public final uri:Ljava/lang/String;

.field public final value:I


# direct methods
.method protected constructor <init>()V
    .locals 3

    .line 7232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7233
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    .line 7234
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    .line 7235
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    .line 7236
    iput v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 7237
    const/4 v2, 0x1

    iput v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    .line 7238
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mPrincipal:Ljava/lang/String;

    .line 7239
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->contextId:Ljava/lang/String;

    .line 7240
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 7242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7243
    const-string/jumbo v0, "uri"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    .line 7244
    const-string v0, "principal"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mPrincipal:Ljava/lang/String;

    .line 7245
    const-string v0, "privateMode"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    .line 7247
    const-string v0, "perm"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7248
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->convertType(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 7249
    const-string v1, "3rdPartyStorage^"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7252
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    goto :goto_0

    .line 7253
    :cond_0
    const-string v1, "3rdPartyFrameStorage^"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 7257
    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    goto :goto_0

    .line 7259
    :cond_1
    const-string/jumbo v0, "thirdPartyOrigin"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    .line 7262
    :goto_0
    const-string/jumbo v0, "value"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    .line 7263
    nop

    .line 7264
    const-string v0, "contextId"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/StorageController;->retrieveUnsafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->contextId:Ljava/lang/String;

    .line 7265
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method private static convertType(Ljava/lang/String;)I
    .locals 1

    .line 7299
    const-string v0, "geolocation"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7300
    const/4 p0, 0x0

    return p0

    .line 7301
    :cond_0
    const-string v0, "desktop-notification"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7302
    const/4 p0, 0x1

    return p0

    .line 7303
    :cond_1
    const-string v0, "persistent-storage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7304
    const/4 p0, 0x2

    return p0

    .line 7305
    :cond_2
    const-string/jumbo v0, "xr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7306
    const/4 p0, 0x3

    return p0

    .line 7307
    :cond_3
    const-string v0, "autoplay-media-inaudible"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 7308
    const/4 p0, 0x4

    return p0

    .line 7309
    :cond_4
    const-string v0, "autoplay-media-audible"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 7310
    const/4 p0, 0x5

    return p0

    .line 7311
    :cond_5
    const-string v0, "media-key-system-access"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 7312
    const/4 p0, 0x6

    return p0

    .line 7313
    :cond_6
    const-string/jumbo v0, "trackingprotection"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string/jumbo v0, "trackingprotection-pb"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_1

    .line 7315
    :cond_7
    const-string/jumbo v0, "storage-access"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 7316
    const-string v0, "3rdPartyStorage^"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 7317
    const-string v0, "3rdPartyFrameStorage^"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_0

    .line 7319
    :cond_8
    const-string v0, "loopback-network"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 7320
    const/16 p0, 0x9

    return p0

    .line 7321
    :cond_9
    const-string v0, "local-network"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 7322
    const/16 p0, 0xa

    return p0

    .line 7324
    :cond_a
    const/4 p0, -0x1

    return p0

    .line 7318
    :cond_b
    :goto_0
    const/16 p0, 0x8

    return p0

    .line 7314
    :cond_c
    :goto_1
    const/4 p0, 0x7

    return p0
.end method

.method static convertType(IZ)Ljava/lang/String;
    .locals 0

    .line 7330
    packed-switch p0, :pswitch_data_0

    .line 7354
    const-string p0, ""

    return-object p0

    .line 7352
    :pswitch_0
    const-string p0, "local-network"

    return-object p0

    .line 7350
    :pswitch_1
    const-string p0, "loopback-network"

    return-object p0

    .line 7348
    :pswitch_2
    const-string/jumbo p0, "storage-access"

    return-object p0

    .line 7346
    :pswitch_3
    if-eqz p1, :cond_0

    const-string/jumbo p0, "trackingprotection-pb"

    goto :goto_0

    :cond_0
    const-string/jumbo p0, "trackingprotection"

    :goto_0
    return-object p0

    .line 7344
    :pswitch_4
    const-string p0, "media-key-system-access"

    return-object p0

    .line 7342
    :pswitch_5
    const-string p0, "autoplay-media-audible"

    return-object p0

    .line 7340
    :pswitch_6
    const-string p0, "autoplay-media-inaudible"

    return-object p0

    .line 7338
    :pswitch_7
    const-string/jumbo p0, "xr"

    return-object p0

    .line 7336
    :pswitch_8
    const-string p0, "persistent-storage"

    return-object p0

    .line 7334
    :pswitch_9
    const-string p0, "desktop-notification"

    return-object p0

    .line 7332
    :pswitch_a
    const-string p0, "geolocation"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;"
        }
    .end annotation

    .line 7360
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7361
    if-nez p0, :cond_0

    .line 7362
    return-object v0

    .line 7365
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 7366
    new-instance v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;

    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 7367
    iget v3, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v5, -0x1

    if-eq v3, v5, :cond_2

    iget v3, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    const/4 v5, 0x1

    if-lt v3, v5, :cond_2

    iget v3, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    const/4 v5, 0x3

    if-le v3, v5, :cond_1

    .line 7368
    goto :goto_1

    .line 7370
    :cond_1
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7365
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 7372
    :cond_3
    return-object v0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;
    .locals 2

    .line 7276
    nop

    .line 7278
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;

    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7281
    goto :goto_0

    .line 7279
    :catch_0
    move-exception p0

    .line 7280
    const-string v0, "GeckoSession"

    const-string v1, "Failed to create ContentPermission; invalid JSONObject."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 7282
    :goto_0
    return-object v0
.end method


# virtual methods
.method toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 7377
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 7378
    const-string/jumbo v1, "uri"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 7379
    const-string/jumbo v1, "thirdPartyOrigin"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 7380
    const-string v1, "principal"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mPrincipal:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 7381
    const-string v1, "privateMode"

    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 7382
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    invoke-static {v1, v2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->convertType(IZ)Ljava/lang/String;

    move-result-object v1

    const-string v2, "perm"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 7383
    const-string/jumbo v1, "value"

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 7384
    const-string v1, "contextId"

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->contextId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 7385
    return-object v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 7295
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
