.class public final enum Lcom/dpan/kickmultiviewer/ui/components/Screen;
.super Ljava/lang/Enum;
.source "BottomNav.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/dpan/kickmultiviewer/ui/components/Screen;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0019\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/ui/components/Screen;",
        "",
        "title",
        "",
        "icon",
        "Landroidx/compose/ui/graphics/vector/ImageVector;",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V",
        "getTitle",
        "()Ljava/lang/String;",
        "getIcon",
        "()Landroidx/compose/ui/graphics/vector/ImageVector;",
        "Viewer",
        "Accounts",
        "Tools",
        "Drops",
        "Settings",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/dpan/kickmultiviewer/ui/components/Screen;

.field public static final enum Accounts:Lcom/dpan/kickmultiviewer/ui/components/Screen;

.field public static final enum Drops:Lcom/dpan/kickmultiviewer/ui/components/Screen;

.field public static final enum Settings:Lcom/dpan/kickmultiviewer/ui/components/Screen;

.field public static final enum Tools:Lcom/dpan/kickmultiviewer/ui/components/Screen;

.field public static final enum Viewer:Lcom/dpan/kickmultiviewer/ui/components/Screen;


# instance fields
.field private final icon:Landroidx/compose/ui/graphics/vector/ImageVector;

.field private final title:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/dpan/kickmultiviewer/ui/components/Screen;
    .locals 5

    sget-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Viewer:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v1, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Accounts:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v2, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Tools:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v3, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Drops:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v4, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Settings:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/dpan/kickmultiviewer/ui/components/Screen;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 36
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v1, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v1}, Landroidx/compose/material/icons/outlined/PlayCircleKt;->getPlayCircle(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    const-string v2, "Viewer"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v2, v1}, Lcom/dpan/kickmultiviewer/ui/components/Screen;-><init>(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Viewer:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    .line 37
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v1, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v1}, Landroidx/compose/material/icons/outlined/GroupKt;->getGroup(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    const-string v2, "Accounts"

    const/4 v3, 0x1

    const-string v4, "Akun"

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/dpan/kickmultiviewer/ui/components/Screen;-><init>(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Accounts:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    .line 38
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v1, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v1}, Landroidx/compose/material/icons/outlined/BuildKt;->getBuild(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    const-string v2, "Tools"

    const/4 v3, 0x2

    const-string v4, "Alat"

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/dpan/kickmultiviewer/ui/components/Screen;-><init>(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Tools:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    .line 39
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v1, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v1}, Landroidx/compose/material/icons/outlined/CardGiftcardKt;->getCardGiftcard(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    const-string v2, "Drops"

    const/4 v3, 0x3

    invoke-direct {v0, v2, v3, v2, v1}, Lcom/dpan/kickmultiviewer/ui/components/Screen;-><init>(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Drops:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    .line 40
    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v1, Landroidx/compose/material/icons/Icons$Outlined;->INSTANCE:Landroidx/compose/material/icons/Icons$Outlined;

    invoke-static {v1}, Landroidx/compose/material/icons/outlined/SettingsKt;->getSettings(Landroidx/compose/material/icons/Icons$Outlined;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    const-string v2, "Settings"

    const/4 v3, 0x4

    const-string v4, "Pengaturan"

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/dpan/kickmultiviewer/ui/components/Screen;-><init>(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->Settings:Lcom/dpan/kickmultiviewer/ui/components/Screen;

    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/components/Screen;->$values()[Lcom/dpan/kickmultiviewer/ui/components/Screen;

    move-result-object v0

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->$VALUES:[Lcom/dpan/kickmultiviewer/ui/components/Screen;

    sget-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->$VALUES:[Lcom/dpan/kickmultiviewer/ui/components/Screen;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "icon"    # Landroidx/compose/ui/graphics/vector/ImageVector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroidx/compose/ui/graphics/vector/ImageVector;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->title:Ljava/lang/String;

    iput-object p4, p0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->icon:Landroidx/compose/ui/graphics/vector/ImageVector;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/dpan/kickmultiviewer/ui/components/Screen;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dpan/kickmultiviewer/ui/components/Screen;
    .locals 1

    const-class v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;

    return-object v0
.end method

.method public static values()[Lcom/dpan/kickmultiviewer/ui/components/Screen;
    .locals 1

    sget-object v0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->$VALUES:[Lcom/dpan/kickmultiviewer/ui/components/Screen;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dpan/kickmultiviewer/ui/components/Screen;

    return-object v0
.end method


# virtual methods
.method public final getIcon()Landroidx/compose/ui/graphics/vector/ImageVector;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->icon:Landroidx/compose/ui/graphics/vector/ImageVector;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/components/Screen;->title:Ljava/lang/String;

    return-object v0
.end method
