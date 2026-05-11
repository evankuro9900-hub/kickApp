.class public final Lorg/mozilla/geckoview/Autofill$Node;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field private final mAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mChildren:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private final mDimens:Landroid/graphics/Rect;

.field private final mDomain:Ljava/lang/String;

.field private final mEnabled:Z

.field private final mFocusable:Z

.field private final mHint:I

.field private final mInputType:I

.field private final mParent:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private final mScreenRect:Landroid/graphics/Rect;

.field private final mSessionId:Ljava/lang/String;

.field private final mTag:Ljava/lang/String;

.field private final mUuid:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 1

    .line 817
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 818
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 819
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 820
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 821
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 822
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 823
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 824
    new-instance p1, Landroidx/collection/ArrayMap;

    invoke-direct {p1}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 825
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 826
    iput-boolean p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 827
    const/4 p1, -0x1

    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 828
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 829
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 830
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 831
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 832
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 6

    .line 886
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 887
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 10

    .line 903
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 904
    const-string v0, "bounds"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 906
    iput-object p5, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 907
    const-string/jumbo v1, "uuid"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 908
    const-string v1, "origin"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 909
    new-instance v1, Landroid/graphics/Rect;

    .line 911
    const-string v3, "left"

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 912
    const-string/jumbo v4, "top"

    invoke-virtual {v0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 913
    const-string v5, "right"

    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 914
    const-string v6, "bottom"

    invoke-virtual {v0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v1, v3, v4, v5, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 915
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 918
    iput-object p4, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    goto :goto_0

    .line 920
    :cond_0
    iput-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    .line 922
    :goto_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    .line 924
    iput-object p3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    .line 926
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move-object p2, p0

    :goto_1
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 928
    const-string p2, "children"

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 929
    new-instance p3, Ljava/util/HashMap;

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    array-length v1, p2

    goto :goto_2

    :cond_2
    move v1, v0

    :goto_2
    invoke-direct {p3, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 931
    if-eqz p2, :cond_3

    .line 932
    array-length v1, p2

    move v3, v0

    :goto_3
    if-ge v3, v1, :cond_3

    aget-object v5, p2, v3

    .line 933
    new-instance v4, Lorg/mozilla/geckoview/Autofill$Node;

    iget-object v6, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    move-object v7, p0

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v4 .. v9}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$Node;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 934
    invoke-virtual {v4}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 932
    add-int/lit8 v3, v3, 0x1

    move-object p4, v8

    goto :goto_3

    .line 938
    :cond_3
    iput-object p3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    .line 940
    const-string/jumbo p2, "tag"

    invoke-virtual {p1, p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 942
    const-string p2, "attributes"

    invoke-virtual {p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 943
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    .line 945
    invoke-virtual {p2}, Lorg/mozilla/gecko/util/GeckoBundle;->keys()[Ljava/lang/String;

    move-result-object p4

    array-length p5, p4

    move v1, v0

    :goto_4
    if-ge v1, p5, :cond_4

    aget-object v3, p4, v1

    .line 946
    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 945
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 949
    :cond_4
    iput-object p3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 951
    iget-object p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 953
    const-string p3, "editable"

    invoke-virtual {p1, p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    const-string p4, "disabled"

    invoke-virtual {p1, p4, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p4

    .line 952
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/Autofill$Node;->enabledFromBundle(Ljava/lang/String;ZZ)Z

    move-result p2

    iput-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 954
    iget-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    iput-boolean p2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 956
    const-string/jumbo p2, "type"

    const-string/jumbo p3, "text"

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 957
    const-string p3, "autofillhint"

    invoke-virtual {p1, p3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 958
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 959
    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->hintFromBundle(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 960
    return-void
.end method

.method private enabledFromBundle(Ljava/lang/String;ZZ)Z
    .locals 3

    .line 964
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "input"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_1

    :sswitch_1
    const-string/jumbo v0, "textarea"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    .line 976
    return v2

    .line 974
    :pswitch_0
    xor-int/lit8 p1, p3, 0x1

    return p1

    .line 967
    :pswitch_1
    if-nez p2, :cond_1

    .line 969
    return v2

    .line 971
    :cond_1
    xor-int/lit8 p1, p3, 0x1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3bcc48c6 -> :sswitch_1
        0x5fb57ca -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private hintFromBundle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    .line 981
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "password"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v3

    goto :goto_1

    :sswitch_1
    const-string v0, "email"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v4

    goto :goto_1

    :sswitch_2
    const-string/jumbo v0, "text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_1

    :goto_0
    move p1, v5

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 990
    :pswitch_0
    const-string/jumbo p1, "username"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 991
    return v1

    .line 987
    :pswitch_1
    return v2

    .line 985
    :pswitch_2
    return v3

    .line 983
    :pswitch_3
    return v4

    .line 997
    :cond_1
    :goto_2
    return v5

    :sswitch_data_0
    .sparse-switch
        0x1c56f -> :sswitch_3
        0x36452d -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 808
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Node;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Landroid/graphics/Rect;Ljava/lang/String;)V

    return-object v0
.end method

.method private typeFromBundle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 1001
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "password"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v3

    goto :goto_1

    :sswitch_1
    const-string v0, "email"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :sswitch_2
    const-string/jumbo v0, "text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "tel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_5
    const-string v0, "number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :goto_0
    move p1, v4

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 1012
    :pswitch_0
    const-string/jumbo p1, "username"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1013
    return v3

    .line 1009
    :pswitch_1
    return v1

    .line 1007
    :pswitch_2
    return v2

    .line 1005
    :pswitch_3
    return v3

    .line 1019
    :cond_1
    :goto_2
    return v4

    :sswitch_data_0
    .sparse-switch
        -0x3da724b7 -> :sswitch_5
        0x1c01b -> :sswitch_4
        0x1c56f -> :sswitch_3
        0x36452d -> :sswitch_2
        0x5c24b9c -> :sswitch_1
        0x4889ba9b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    .line 715
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 716
    return-object p0
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 737
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getAttributes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 726
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    return-object v0
.end method

.method public getChildren()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation

    .line 704
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method getDimensions()Landroid/graphics/Rect;
    .locals 1

    .line 669
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDimens:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getDomain()Ljava/lang/String;
    .locals 1

    .line 797
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    return-object v0
.end method

.method public getEnabled()Z
    .locals 1

    .line 747
    iget-boolean v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    return v0
.end method

.method public getFocusable()Z
    .locals 1

    .line 757
    iget-boolean v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    return v0
.end method

.method public getHint()I
    .locals 1

    .line 767
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    return v0
.end method

.method public getInputType()I
    .locals 1

    .line 777
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    return v0
.end method

.method getParent()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 652
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 642
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method public getScreenRect()Landroid/graphics/Rect;
    .locals 1

    .line 680
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 787
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method getUuid()Ljava/lang/String;
    .locals 1

    .line 632
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    return-object v0
.end method

.method setScreenRect(Landroid/graphics/RectF;)V
    .locals 1

    .line 694
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Node;->mScreenRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 695
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 837
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Node {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 838
    nop

    .line 839
    const-string/jumbo v1, "uuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mUuid:Ljava/lang/String;

    .line 840
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 841
    const-string v2, ", sessionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mSessionId:Ljava/lang/String;

    .line 842
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 843
    const-string v2, ", parent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 844
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mParent:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 845
    const-string v2, ", root="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 846
    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 847
    const-string v2, ", dims="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 848
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 849
    const-string v2, ", screenRect="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 850
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 851
    const-string v2, ", children=["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 853
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Node;->mChildren:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/Autofill$Node;

    .line 854
    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 855
    goto :goto_1

    .line 857
    :cond_2
    nop

    .line 858
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 859
    const-string v2, ", attrs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mAttributes:Ljava/util/Map;

    .line 860
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 861
    const-string v2, ", enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mEnabled:Z

    .line 862
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 863
    const-string v2, ", focusable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mFocusable:Z

    .line 864
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 865
    const-string v2, ", hint="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mHint:I

    .line 866
    invoke-static {v2}, Lorg/mozilla/geckoview/Autofill$Hint;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 867
    const-string v2, ", type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mInputType:I

    .line 868
    invoke-static {v2}, Lorg/mozilla/geckoview/Autofill$InputType;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 869
    const-string v2, ", tag="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mTag:Ljava/lang/String;

    .line 870
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 871
    const-string v2, ", domain="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autofill$Node;->mDomain:Ljava/lang/String;

    .line 872
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 873
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 875
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
