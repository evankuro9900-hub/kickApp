.class public Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;
.super Ljava/lang/Object;
.source "GeckoPreferenceController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoPreferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GeckoPreference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final pref:Ljava/lang/String;

.field public final type:I

.field public final userValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ITT;TT;)V"
        }
    .end annotation

    .line 623
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 624
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->pref:Ljava/lang/String;

    .line 625
    iput p2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->type:I

    .line 626
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->defaultValue:Ljava/lang/Object;

    .line 627
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->userValue:Ljava/lang/Object;

    .line 628
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;"
        }
    .end annotation

    .line 697
    const-string v0, "GeckoPreference"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 698
    const-string p0, "Bundle is null when attempting to deserialize a GeckoPreference."

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    return-object v1

    .line 702
    :cond_0
    :try_start_0
    const-string v2, "pref"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 703
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 704
    const-string p0, "Deserialized an empty preference name."

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    return-object v1

    .line 707
    :cond_1
    const-string/jumbo v3, "type"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 708
    const-string/jumbo v4, "userValue"

    const-string v5, "defaultValue"

    sparse-switch v3, :sswitch_data_0

    .line 733
    goto :goto_0

    .line 721
    :sswitch_0
    :try_start_1
    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v5

    .line 722
    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBooleanObject(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    .line 723
    new-instance v4, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    invoke-direct {v4, v2, v3, v5, p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;-><init>(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    return-object v4

    .line 727
    :sswitch_1
    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 728
    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    .line 729
    new-instance v4, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    invoke-direct {v4, v2, v3, v5, p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;-><init>(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    return-object v4

    .line 715
    :sswitch_2
    invoke-virtual {p0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 716
    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 717
    new-instance v4, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    invoke-direct {v4, v2, v3, v5, p0}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;-><init>(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    return-object v4

    .line 711
    :sswitch_3
    new-instance p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    invoke-direct {p0, v2, v3, v1, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;-><init>(Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 733
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deserialized an unexpected preference type of "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "."

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 734
    return-object v1

    .line 737
    :catch_0
    move-exception p0

    .line 738
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not deserialize GeckoPreference object: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x20 -> :sswitch_2
        0x40 -> :sswitch_1
        0x80 -> :sswitch_0
    .end sparse-switch
.end method

.method static fromBundleArray(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference<",
            "*>;>;"
        }
    .end annotation

    .line 664
    const/4 v0, 0x0

    const-string v1, "GeckoPreference"

    if-eqz p0, :cond_3

    .line 666
    :try_start_0
    const-string v2, "prefs"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 667
    if-eqz p0, :cond_2

    .line 668
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, p0

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 669
    array-length v3, p0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, p0, v4

    .line 670
    invoke-static {v5}, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    move-result-object v5

    .line 671
    if-nez v5, :cond_0

    .line 672
    const-string p0, "An issue occurred when deserializing one of the GeckoPreferences."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    return-object v0

    .line 675
    :cond_0
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 669
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 677
    :cond_1
    return-object v2

    .line 682
    :cond_2
    goto :goto_1

    .line 679
    :catch_0
    move-exception p0

    .line 680
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "An issue occurred when deserializing a map of GeckoPreferences: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    return-object v0

    .line 684
    :cond_3
    :goto_1
    const-string p0, "The bundle was null when deserializing a map of GeckoPreferences."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    return-object v0
.end method


# virtual methods
.method public getHasUserChangedValue()Z
    .locals 1

    .line 608
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->userValue:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 595
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->userValue:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 596
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->userValue:Ljava/lang/Object;

    return-object v0

    .line 598
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->defaultValue:Ljava/lang/Object;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 638
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GeckoPreference {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 639
    nop

    .line 640
    const-string v1, "pref="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->pref:Ljava/lang/String;

    .line 641
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 642
    const-string v2, ", type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->type:I

    .line 643
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoPreferenceController;->toTypeString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 644
    const-string v2, ", defaultValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->defaultValue:Ljava/lang/Object;

    .line 645
    const-string v3, "null"

    invoke-static {v2, v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 646
    const-string v2, ", userValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;->userValue:Ljava/lang/Object;

    .line 647
    invoke-static {v2, v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 648
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 649
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
