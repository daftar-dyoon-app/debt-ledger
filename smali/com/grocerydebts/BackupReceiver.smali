.class public Lcom/grocerydebts/BackupReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BackupReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 9
    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 10
    :goto_0
    const-string v0, "com.grocerydebts.app.DAILY_BACKUP"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/grocerydebts/Backup;->run(Landroid/content/Context;)Z

    goto :goto_1

    .line 11
    :cond_1
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "android.intent.action.MY_PACKAGE_REPLACED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    return-void

    .line 12
    :cond_2
    :goto_1
    invoke-static {p1}, Lcom/grocerydebts/Backup;->catchUp(Landroid/content/Context;)V

    .line 13
    invoke-static {p1}, Lcom/grocerydebts/Backup;->schedule(Landroid/content/Context;)V

    .line 14
    invoke-static {p1}, Lcom/grocerydebts/Notifier;->schedule(Landroid/content/Context;)V

    .line 15
    return-void
.end method
