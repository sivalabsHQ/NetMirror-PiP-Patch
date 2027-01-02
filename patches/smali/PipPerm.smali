.class public final Lapp/netmirror/nmv2/PipPerm;
.super Ljava/lang/Object;
.source "PipPerm.java"
.implements Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->requestStoragePermissionNow()V

    return-void
.end method
