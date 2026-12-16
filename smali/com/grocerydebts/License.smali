.class public final Lcom/grocerydebts/License;
.super Ljava/lang/Object;
.source "License.java"


# static fields
.field static final PUB:Ljava/lang/String; = "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEaAGxdekj0E7lkJNACuRQpJNtQqcjtacCOX6zNsSEJsv8niTiQPGHzRKc9MVK3+QIeepFvcJxgSfVnM1oDJ5NTg=="


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activate(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 25
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xc8

    if-gt v1, v2, :cond_1

    invoke-static {p0, p1}, Lcom/grocerydebts/License;->valid(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    const-string v1, "lic"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "code"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0

    .line 25
    :cond_1
    :goto_0
    return v0
.end method

.method public static active(Landroid/content/Context;)Z
    .locals 4

    .line 21
    const-string v0, "lic"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "code"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 22
    if-eqz v0, :cond_0

    invoke-static {p0, v0}, Lcom/grocerydebts/License;->valid(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method static deviceCode(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 13
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "android_id"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 14
    if-nez p0, :cond_0

    const-string p0, "unknown"

    :cond_0
    invoke-static {p0}, Lcom/grocerydebts/LicenseCore;->deviceCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static info(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/grocerydebts/ShortLic;->info(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static valid(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 17
    invoke-static {p0}, Lcom/grocerydebts/License;->deviceCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/grocerydebts/ShortLic;->valid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    const-string v0, "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEaAGxdekj0E7lkJNACuRQpJNtQqcjtacCOX6zNsSEJsv8niTiQPGHzRKc9MVK3+QIeepFvcJxgSfVnM1oDJ5NTg=="

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/grocerydebts/LicenseCore;->verify(Ljava/lang/String;Ljava/lang/String;[B)Z

    move-result p0

    return p0
.end method
