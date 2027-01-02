.class public final Lapp/netmirror/nmv2/PipHelper;
.super Ljava/lang/Object;
.source "PipHelper.java"


# static fields
.field public static sActivity:Landroid/app/Activity;

.field public static sHasVideo:Z

.field public static sPlaying:Z

.field public static sWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMenuButton(Landroid/view/ViewGroup;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V
    .locals 8

    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41600000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, 0xcc4d4d4d

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x42c80000

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x1a

    const/16 v2, 0xc

    const/16 v3, 0x1a

    const/16 v4, 0xc

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x33

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v2, 0x0

    invoke-virtual {v1, p2, p3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static addPipButton(Landroid/app/Activity;)V
    .locals 2

    sput-object p0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    const-string v0, "SivaPiP"

    const-string v1, "activity stored"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static attachWebView(Landroid/webkit/WebView;)V
    .locals 3

    const-string v0, "SivaPiP"

    const-string v1, "attachWebView: JS bridge injected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sput-object p0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    new-instance v0, Lapp/netmirror/nmv2/PipBridge;

    invoke-direct {v0}, Lapp/netmirror/nmv2/PipBridge;-><init>()V

    const-string v1, "SivaPip"

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lapp/netmirror/nmv2/PipHelper$2;

    invoke-direct {v0}, Lapp/netmirror/nmv2/PipHelper$2;-><init>()V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static enterPip(Landroid/app/Activity;)V
    .locals 4

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    if-nez v0, :has_video

    const-string v0, "SivaPiP"

    const-string v1, "enterPip skipped: no video playing"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :has_video
    const-string v0, "SivaPiP"

    const-string v1, "enterPip called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_1

    const-string v0, "SivaPiP"

    const-string v1, "enterPip: API < 26, skip"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "SivaPiP"

    const-string v1, "enterPip: already in PiP"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    new-instance v0, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v0}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    new-instance v1, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v1

    const-string v0, "SivaPiP"

    if-eqz v1, :cond_9

    const-string v1, "enterPip: entered PiP"

    goto :goto_9

    :cond_9
    const-string v1, "enterPip: enterPictureInPictureMode returned false"

    :goto_9
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static onModalShow(Landroid/app/Dialog;)V
    .locals 6

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    if-nez v0, :cond_0

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow: no video loaded, no buttons"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_2

    return-void

    :cond_2
    check-cast v1, Landroid/view/ViewGroup;

    const-string v2, "PiP"

    new-instance v3, Lapp/netmirror/nmv2/PipMenuClick;

    invoke-direct {v3, v0, p0}, Lapp/netmirror/nmv2/PipMenuClick;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    const/16 v4, 0x28

    const/16 v5, 0x28

    invoke-static {v1, v2, v4, v5, v3}, Lapp/netmirror/nmv2/PipHelper;->addMenuButton(Landroid/view/ViewGroup;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow: PiP button added to gear menu"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setHasVideo(Z)V
    .locals 2

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    sput-boolean p0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    const-string v0, "SivaPiP"

    if-eqz p0, :cond_1

    const-string v1, "video playing = true"

    goto :goto_0

    :cond_1
    const-string v1, "video playing = false"

    :goto_0
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setPlaying(Z)V
    .locals 2

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sPlaying:Z

    sput-boolean p0, Lapp/netmirror/nmv2/PipHelper;->sPlaying:Z

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    const-string v0, "SivaPiP"

    if-eqz p0, :cond_1

    const-string v1, "playing = true"

    goto :goto_0

    :cond_1
    const-string v1, "playing = false"

    :goto_0
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
