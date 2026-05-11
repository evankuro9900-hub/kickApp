.class Lorg/mozilla/geckoview/GeckoEditable$6$1;
.super Ljava/lang/Object;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/mozilla/geckoview/GeckoEditable$6;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoEditable$6;)V
    .locals 0

    .line 1943
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1946
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fgetmIMEState(Lorg/mozilla/geckoview/GeckoEditable;)I

    move-result v0

    .line 1947
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v1, :cond_0

    .line 1951
    move v0, v2

    .line 1953
    :cond_0
    if-eqz v0, :cond_1

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fgetmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1957
    return-void

    .line 1961
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v1, v3}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$fputmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;Z)V

    .line 1965
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->val$reason:I

    if-ne v1, v3, :cond_2

    if-nez v0, :cond_2

    move v2, v3

    .line 1968
    :cond_2
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$6$1;->this$1:Lorg/mozilla/geckoview/GeckoEditable$6;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoEditable$6;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 1969
    return-void
.end method
