.class public Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GetAssertionResponse"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final authData:[B

.field public final authenticatorAttachment:Ljava/lang/String;

.field public final clientDataJson:[B

.field public final keyHandle:[B

.field public final largeBlobBlob:[B

.field public final largeBlobWritten:Ljava/lang/Boolean;

.field public final prfFirst:[B

.field public final prfSecond:[B

.field public final signature:[B

.field public final userHandle:[B


# direct methods
.method protected constructor <init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 352
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->clientDataJson:[B

    .line 353
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->keyHandle:[B

    .line 354
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmAuthData(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authData:[B

    .line 355
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmSignature(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->signature:[B

    .line 356
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmUserHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    if-nez v0, :cond_0

    .line 357
    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    goto :goto_0

    .line 359
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmUserHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    .line 361
    :goto_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 362
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmPrfFirst(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfFirst:[B

    .line 363
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmPrfSecond(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfSecond:[B

    .line 364
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmLargeBlobBlob(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobBlob:[B

    .line 365
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmLargeBlobWritten(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobWritten:Ljava/lang/Boolean;

    .line 366
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 372
    const-string v1, "clientDataJson="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->clientDataJson:[B

    .line 374
    const/16 v3, 0xb

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 373
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 376
    const-string v2, ", keyHandle="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->keyHandle:[B

    .line 378
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 377
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 380
    const-string v2, ", authData="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authData:[B

    .line 382
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 381
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 384
    const-string v2, ", signature="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->signature:[B

    .line 386
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 385
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 388
    const-string v2, ", userHandle="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 390
    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    array-length v2, v2

    if-lez v2, :cond_0

    .line 391
    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 393
    :cond_0
    const-string v2, "(empty)"

    .line 389
    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 394
    const-string v2, ", authenticatorAttachment="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 395
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 396
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfFirst:[B

    if-eqz v1, :cond_1

    .line 397
    const-string v1, ", prfFirst="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfFirst:[B

    .line 399
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 398
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfSecond:[B

    if-eqz v1, :cond_2

    .line 403
    const-string v1, ", prfSecond="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfSecond:[B

    .line 405
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 404
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    :cond_2
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobBlob:[B

    if-eqz v1, :cond_3

    .line 409
    const-string v1, ", largeBlobBlob="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobBlob:[B

    .line 411
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 410
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    :cond_3
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobWritten:Ljava/lang/Boolean;

    if-eqz v1, :cond_4

    .line 415
    const-string v1, ", largeBlobWritten="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobWritten:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 417
    :cond_4
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
