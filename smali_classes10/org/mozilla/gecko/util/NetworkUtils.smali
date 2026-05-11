.class public Lorg/mozilla/gecko/util/NetworkUtils;
.super Ljava/lang/Object;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;,
        Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;,
        Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConnectionSubType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 1

    .line 79
    if-nez p0, :cond_0

    .line 80
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 83
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 85
    if-nez p0, :cond_1

    .line 86
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 89
    :cond_1
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 99
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 91
    :sswitch_0
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 95
    :sswitch_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIMAX:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 97
    :sswitch_2
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 93
    :sswitch_3
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result p0

    invoke-static {p0}, Lorg/mozilla/gecko/util/NetworkUtils;->getGenericMobileSubtype(I)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x6 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getConnectionType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;
    .locals 0

    .line 104
    if-nez p0, :cond_0

    .line 105
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 108
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 109
    if-nez p0, :cond_1

    .line 110
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 113
    :cond_1
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    .line 125
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->OTHER:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 117
    :sswitch_0
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 115
    :sswitch_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->BLUETOOTH:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 123
    :sswitch_2
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    .line 121
    :sswitch_3
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->CELLULAR:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x6 -> :sswitch_3
        0x7 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getGenericMobileSubtype(I)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 0

    .line 141
    packed-switch p0, :pswitch_data_0

    .line 164
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 162
    :pswitch_0
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_4G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 159
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_3G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    .line 148
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_2G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static getNetworkStatus(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;
    .locals 0

    .line 130
    if-nez p0, :cond_0

    .line 131
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-object p0

    .line 134
    :cond_0
    invoke-static {p0}, Lorg/mozilla/gecko/util/NetworkUtils;->isConnected(Landroid/net/ConnectivityManager;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 135
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UP:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-object p0

    .line 137
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->DOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    return-object p0
.end method

.method public static isConnected(Landroid/net/ConnectivityManager;)Z
    .locals 1

    .line 68
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 69
    return v0

    .line 72
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    .line 73
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method
