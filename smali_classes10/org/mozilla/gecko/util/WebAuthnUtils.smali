.class public Lorg/mozilla/gecko/util/WebAuthnUtils;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;,
        Lorg/mozilla/gecko/util/WebAuthnUtils$AttestationPreference;
    }
.end annotation


# static fields
.field private static final AUTHENTICATOR_TRANSPORT_BLE:B = 0x4t

.field private static final AUTHENTICATOR_TRANSPORT_HYBRID:B = 0x10t

.field private static final AUTHENTICATOR_TRANSPORT_INTERNAL:B = 0x8t

.field private static final AUTHENTICATOR_TRANSPORT_NFC:B = 0x2t

.field private static final AUTHENTICATOR_TRANSPORT_USB:B = 0x1t

.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "WebAuthnUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getGetAssertionResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 495
    const-string v0, "second"

    const-string/jumbo v1, "written"

    const-string v2, "first"

    const-string v3, "blob"

    const-string v4, "results"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 496
    const-string p0, "response"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 497
    new-instance v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    invoke-direct {v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;-><init>()V

    .line 500
    const/16 v7, 0x8

    :try_start_0
    const-string/jumbo v8, "userHandle"

    invoke-virtual {p0, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setUserHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 503
    goto :goto_0

    .line 501
    :catch_0
    move-exception v8

    .line 506
    :goto_0
    :try_start_1
    const-string v8, "clientExtensionResults"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_3

    .line 508
    :try_start_2
    const-string v9, "prf"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 509
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 510
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 511
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 512
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setPrfFirst([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 514
    :cond_0
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 515
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setPrfSecond([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 520
    :cond_1
    goto :goto_1

    .line 518
    :catch_1
    move-exception v0

    .line 522
    :goto_1
    :try_start_3
    const-string v0, "largeBlob"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 523
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 524
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setLargeBlobBlob([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 526
    :cond_2
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 527
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setLargeBlobWritten(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 531
    :cond_3
    goto :goto_2

    .line 529
    :catch_2
    move-exception v0

    .line 534
    :goto_2
    goto :goto_3

    .line 532
    :catch_3
    move-exception v0

    .line 539
    :goto_3
    nop

    .line 540
    const-string v0, "rawId"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 541
    const-string v1, "authenticatorAttachment"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 542
    const-string v1, "authenticatorData"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthData([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 543
    const-string/jumbo v1, "signature"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setSignature([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object p0

    .line 544
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    move-result-object p0

    .line 539
    return-object p0
.end method

.method static getJSONTransportsForByte(B)Lorg/json/JSONArray;
    .locals 3

    .line 58
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 59
    and-int/lit8 v1, p0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 60
    const-string/jumbo v1, "usb"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 62
    :cond_0
    and-int/lit8 v1, p0, 0x2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 63
    const-string v1, "nfc"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 65
    :cond_1
    and-int/lit8 v1, p0, 0x4

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2

    .line 66
    const-string v1, "ble"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 68
    :cond_2
    and-int/lit8 v1, p0, 0x8

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3

    .line 69
    const-string v1, "internal"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 71
    :cond_3
    const/16 v1, 0x10

    and-int/2addr p0, v1

    if-ne p0, v1, :cond_4

    .line 72
    const-string p0, "hybrid"

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 74
    :cond_4
    return-object v0
.end method

.method public static getMakeCredentialResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 430
    const-string v0, "second"

    const-string v1, "first"

    const-string v2, "results"

    const-string/jumbo v3, "supported"

    const-string v4, "enabled"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 431
    const-string p0, "response"

    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 432
    const-string/jumbo v6, "transports"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 433
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    new-array v7, v7, [Ljava/lang/String;

    .line 434
    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 435
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    .line 434
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 438
    :cond_0
    new-instance v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    invoke-direct {v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;-><init>()V

    .line 441
    const/16 v8, 0x8

    :try_start_0
    const-string v9, "clientExtensionResults"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_3

    .line 443
    :try_start_1
    const-string v10, "credProps"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 444
    const-string v11, "rk"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    invoke-virtual {v6, v10}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setCredProps(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 447
    goto :goto_1

    .line 445
    :catch_0
    move-exception v10

    .line 449
    :goto_1
    :try_start_2
    const-string v10, "prf"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 450
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 451
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v6, v4}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setPrfEnabled(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 453
    :cond_1
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 454
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 455
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 456
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    invoke-virtual {v6, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setPrfFirst([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 458
    :cond_2
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 459
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setPrfSecond([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 464
    :cond_3
    goto :goto_2

    .line 462
    :catch_1
    move-exception v0

    .line 466
    :goto_2
    :try_start_3
    const-string v0, "largeBlob"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 467
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 468
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setLargeBlobSupported(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 472
    :cond_4
    goto :goto_3

    .line 470
    :catch_2
    move-exception v0

    .line 475
    :goto_3
    goto :goto_4

    .line 473
    :catch_3
    move-exception v0

    .line 484
    :goto_4
    nop

    .line 485
    const-string v0, "rawId"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object v0

    .line 487
    const-string v1, "attestationObject"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 486
    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAttestationObject([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p0

    .line 488
    invoke-virtual {p0, v7}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setTransports([Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p0

    .line 489
    const-string v0, "authenticatorAttachment"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p0

    .line 490
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    move-result-object p0

    .line 484
    return-object p0
.end method

.method public static getTransportsForByte(B)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)",
            "Ljava/util/List<",
            "Lcom/google/android/gms/fido/common/Transport;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    and-int/lit8 v1, p0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 40
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->USB:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    :cond_0
    and-int/lit8 v1, p0, 0x2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 43
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->NFC:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    :cond_1
    and-int/lit8 v1, p0, 0x4

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2

    .line 46
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->BLUETOOTH_LOW_ENERGY:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    :cond_2
    and-int/lit8 v1, p0, 0x8

    const/16 v2, 0x8

    if-ne v1, v2, :cond_3

    .line 49
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->INTERNAL:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    :cond_3
    const/16 v1, 0x10

    and-int/2addr p0, v1

    if-ne p0, v1, :cond_4

    .line 52
    sget-object p0, Lcom/google/android/gms/fido/common/Transport;->HYBRID:Lcom/google/android/gms/fido/common/Transport;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_4
    return-object v0
.end method
