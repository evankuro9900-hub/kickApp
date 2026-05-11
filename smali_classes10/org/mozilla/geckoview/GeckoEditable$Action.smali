.class final Lorg/mozilla/geckoview/GeckoEditable$Action;
.super Ljava/lang/Object;
.source "GeckoEditable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoEditable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Action"
.end annotation


# static fields
.field static final TYPE_EVENT:I = 0x0

.field static final TYPE_REMOVE_SPAN:I = 0x3

.field static final TYPE_REPLACE_TEXT:I = 0x1

.field static final TYPE_SET_HANDLER:I = 0x4

.field static final TYPE_SET_SPAN:I = 0x2


# instance fields
.field mEnd:I

.field mHandler:Landroid/os/Handler;

.field mSequence:Ljava/lang/CharSequence;

.field mSpanFlags:I

.field mSpanObject:Ljava/lang/Object;

.field mStart:I

.field final mType:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 538
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 539
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    .line 540
    return-void
.end method

.method static newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;
    .locals 2

    .line 606
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    .line 607
    iput-object p0, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 608
    return-object v0
.end method

.method static newReplaceText(Ljava/lang/CharSequence;II)Lorg/mozilla/geckoview/GeckoEditable$Action;
    .locals 2

    .line 580
    if-ltz p1, :cond_0

    if-gt p1, p2, :cond_0

    .line 585
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    .line 586
    iput-object p0, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 587
    iput p1, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 588
    iput p2, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 589
    return-object v0

    .line 581
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "invalid replace text offsets: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " to "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GeckoEditable"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid replace text offsets"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static newSetHandler(Landroid/os/Handler;)Lorg/mozilla/geckoview/GeckoEditable$Action;
    .locals 2

    .line 612
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    .line 613
    iput-object p0, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mHandler:Landroid/os/Handler;

    .line 614
    return-object v0
.end method

.method static newSetSpan(Ljava/lang/Object;III)Lorg/mozilla/geckoview/GeckoEditable$Action;
    .locals 2

    .line 593
    if-ltz p1, :cond_0

    if-gt p1, p2, :cond_0

    .line 597
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    .line 598
    iput-object p0, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 599
    iput p1, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 600
    iput p2, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 601
    iput p3, v0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 602
    return-object v0

    .line 594
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "invalid span offsets: "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " to "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GeckoEditable"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid span offsets"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 6

    .line 544
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Action(mType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 545
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Lorg/mozilla/geckoview/GeckoEditable$Action;

    const-string v3, "TYPE_"

    invoke-static {v2, v3, v1}, Lorg/mozilla/geckoview/GeckoEditable;->getConstantName(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const-string v2, ", mSpanFlags="

    const-string v3, ", mSpanObject="

    const-string v4, ", mEnd="

    const-string v5, ", mStart="

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 558
    :pswitch_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 559
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 560
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 561
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 562
    goto :goto_0

    .line 548
    :pswitch_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    .line 549
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 550
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 551
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 552
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 553
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 554
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 555
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 556
    goto :goto_0

    .line 564
    :pswitch_2
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 565
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 566
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 567
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 568
    const-string v2, ", mSequence=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 569
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 570
    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 571
    nop

    .line 575
    :goto_0
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
