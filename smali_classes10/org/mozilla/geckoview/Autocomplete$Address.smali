.class public Lorg/mozilla/geckoview/Autocomplete$Address;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Address"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    }
.end annotation


# static fields
.field private static final ADDITIONAL_NAME_KEY:Ljava/lang/String; = "additionalName"

.field private static final ADDRESS_LEVEL1_KEY:Ljava/lang/String; = "addressLevel1"

.field private static final ADDRESS_LEVEL2_KEY:Ljava/lang/String; = "addressLevel2"

.field private static final ADDRESS_LEVEL3_KEY:Ljava/lang/String; = "addressLevel3"

.field private static final COUNTRY_KEY:Ljava/lang/String; = "country"

.field private static final EMAIL_KEY:Ljava/lang/String; = "email"

.field private static final FAMILY_NAME_KEY:Ljava/lang/String; = "familyName"

.field private static final GIVEN_NAME_KEY:Ljava/lang/String; = "givenName"

.field private static final GUID_KEY:Ljava/lang/String; = "guid"

.field private static final NAME_KEY:Ljava/lang/String; = "name"

.field private static final ORGANIZATION_KEY:Ljava/lang/String; = "organization"

.field private static final POSTAL_CODE_KEY:Ljava/lang/String; = "postalCode"

.field private static final STREET_ADDRESS_KEY:Ljava/lang/String; = "streetAddress"

.field private static final TEL_KEY:Ljava/lang/String; = "tel"

.field private static final bundleCapacity:B = 0xet


# instance fields
.field public final additionalName:Ljava/lang/String;

.field public final addressLevel1:Ljava/lang/String;

.field public final addressLevel2:Ljava/lang/String;

.field public final addressLevel3:Ljava/lang/String;

.field public final country:Ljava/lang/String;

.field public final email:Ljava/lang/String;

.field public final familyName:Ljava/lang/String;

.field public final givenName:Ljava/lang/String;

.field public final guid:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final organization:Ljava/lang/String;

.field public final postalCode:Ljava/lang/String;

.field public final streetAddress:Ljava/lang/String;

.field public final tel:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 356
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 357
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->name:Ljava/lang/String;

    .line 358
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 359
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 360
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 361
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 362
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 363
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 364
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 365
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 366
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 367
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 368
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 369
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    .line 370
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    const-string v0, "guid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 380
    const-string v0, "name"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->name:Ljava/lang/String;

    .line 381
    const-string v0, "givenName"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 382
    const-string v0, "additionalName"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 383
    const-string v0, "familyName"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 384
    const-string v0, "organization"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 385
    const-string/jumbo v0, "streetAddress"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 386
    const-string v0, "addressLevel1"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 387
    const-string v0, "addressLevel2"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 388
    const-string v0, "addressLevel3"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 389
    const-string v0, "postalCode"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 390
    const-string v0, "country"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 391
    const-string/jumbo v0, "tel"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 392
    const-string v0, "email"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    .line 393
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 438
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 439
    const-string v1, "guid"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    const-string v1, "name"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    const-string v1, "givenName"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    const-string v1, "additionalName"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    const-string v1, "familyName"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    const-string v1, "organization"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    const-string/jumbo v1, "streetAddress"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    const-string v1, "addressLevel1"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    const-string v1, "addressLevel2"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    const-string v1, "addressLevel3"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    const-string v1, "postalCode"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    const-string v1, "country"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    const-string/jumbo v1, "tel"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    const-string v1, "email"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Address {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 399
    nop

    .line 400
    const-string v1, "guid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 401
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 402
    const-string v2, ", givenName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 403
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 404
    const-string v2, ", additionalName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 405
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 406
    const-string v2, ", familyName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 407
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 408
    const-string v2, ", organization="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 409
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 410
    const-string v2, ", streetAddress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 411
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 412
    const-string v2, ", addressLevel1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 413
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 414
    const-string v2, ", addressLevel2="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 415
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 416
    const-string v2, ", addressLevel3="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 417
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 418
    const-string v2, ", postalCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 419
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 420
    const-string v2, ", country="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 421
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 422
    const-string v2, ", tel="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 423
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 424
    const-string v2, ", email="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    .line 425
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 426
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
