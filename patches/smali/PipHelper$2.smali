.class Lapp/netmirror/nmv2/PipHelper$2;
.super Ljava/lang/Object;
.source "PipHelper.java"
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    invoke-static {v1}, Lapp/netmirror/nmv2/PipHelper;->setPlaying(Z)V

    return-void

    :cond_1
    const-string v1, "(function(){try{if(window.__sivaPip){return}window.__sivaPip=true;function rep(){var p=false;var h=false;var docs=[document];var fr=document.getElementsByTagName('iframe');for(var j=0;j<fr.length;j++){try{if(fr[j].contentDocument){docs.push(fr[j].contentDocument)}}catch(e){}}for(var k=0;k<docs.length;k++){var vs=docs[k].getElementsByTagName('video');for(var i=0;i<vs.length;i++){var v=vs[i];if(v){if(v.readyState>0||!v.paused){h=true}if(!v.paused&&!v.ended&&v.readyState>2){p=true}}}}try{SivaPip.setPlaying(p)}catch(e){}try{SivaPip.setHasVideo(h)}catch(e){}try{var st=(document.body&&document.body.innerText)?document.body.innerText:'';SivaPip.setSupport(st.indexOf('We Need Support')>=0)}catch(e){}}var ev=['play','playing','pause','ended','emptied','stalled'];for(var n=0;n<ev.length;n++){document.addEventListener(ev[n],rep,true)}document.addEventListener('click',function(ev){try{var n=ev.target;for(var i=0;i<5&&n;i++){var t=((n.innerText||n.textContent||'')+'').trim().toLowerCase();if(t.length>0&&t.length<30&&t.indexOf('download')>=0){ev.preventDefault();ev.stopPropagation();ev.stopImmediatePropagation();SivaPip.downloadClick();break}n=n.parentElement}}catch(e){}},true);setInterval(rep,1000);rep()}catch(e){}})();"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, p0, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
