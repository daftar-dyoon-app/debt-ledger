.class Lcom/grocerydebts/MainActivity$9$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/grocerydebts/MainActivity$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/grocerydebts/MainActivity$9;


# direct methods
.method constructor <init>(Lcom/grocerydebts/MainActivity$9;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/grocerydebts/MainActivity$9$1;->this$1:Lcom/grocerydebts/MainActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/grocerydebts/MainActivity$9$1;->this$1:Lcom/grocerydebts/MainActivity$9;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$9;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/AppLock;->clearPin(Landroid/content/Context;)Z

    iget-object v0, p0, Lcom/grocerydebts/MainActivity$9$1;->this$1:Lcom/grocerydebts/MainActivity$9;

    iget-object v0, v0, Lcom/grocerydebts/MainActivity$9;->this$0:Lcom/grocerydebts/MainActivity;

    invoke-static {v0}, Lcom/grocerydebts/MainActivity;->access$200(Lcom/grocerydebts/MainActivity;)V

    return-void
.end method
