.class public final Lorg/mozilla/geckoview/Autofill$Hint;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hint"
.end annotation


# static fields
.field public static final EMAIL_ADDRESS:I = 0x0

.field public static final NONE:I = -0x1

.field public static final PASSWORD:I = 0x1

.field public static final URI:I = 0x2

.field public static final USERNAME:I = 0x3


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 5

    .line 68
    const/4 v0, 0x1

    add-int/2addr p0, v0

    .line 69
    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "NONE"

    aput-object v4, v2, v3

    const-string v3, "EMAIL"

    aput-object v3, v2, v0

    const/4 v0, 0x2

    const-string v3, "PASSWORD"

    aput-object v3, v2, v0

    const/4 v0, 0x3

    const-string v3, "URI"

    aput-object v3, v2, v0

    const/4 v0, 0x4

    const-string v3, "USERNAME"

    aput-object v3, v2, v0

    .line 71
    if-ltz p0, :cond_1

    if-lt p0, v1, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    aget-object p0, v2, p0

    return-object p0

    .line 72
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method
