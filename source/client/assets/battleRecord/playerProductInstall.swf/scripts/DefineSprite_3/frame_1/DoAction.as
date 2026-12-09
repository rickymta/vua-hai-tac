function checkLoaded()
{
   if(loaderClip.startUpdate.toString() == "[type Function]")
   {
      clearInterval(id);
      loadComplete();
   }
}
function loadComplete()
{
   var _loc1_ = _root;
   loaderClip.redirectURL = _loc1_.MMredirectURL;
   loaderClip.MMplayerType = _loc1_.MMplayerType;
   loaderClip.MMdoctitle = _loc1_.MMdoctitle;
   loaderClip.startUpdate();
}
function installStatus(statusValue)
{
   var _loc1_ = statusValue;
   if(_loc1_ != "Download.Complete")
   {
      if(_loc1_ != "Download.Cancelled")
      {
         if(_loc1_ == "Download.Failed")
         {
         }
      }
   }
}
System.security.allowDomain("fpdownload.macromedia.com");
var cacheBuster = Math.random();
var updateSWF = "http://fpdownload.macromedia.com/pub/flashplayer/update/current/swf/autoUpdater.swf?" + cacheBuster;
loaderClip.loadMovie(updateSWF);
var id = setInterval(checkLoaded,10);
