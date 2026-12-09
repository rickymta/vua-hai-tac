package game.modules.task.view
{
   import flash.display.MovieClip;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.utils.AutoLoadMovieClip;
   
   public class TaskTips extends UISprite
   {
      
      public static const accept:String = "MC_QuestAdd";
      
      public static const complete:String = "MC_QuestOK";
      
      public var count:int;
      
      public function TaskTips()
      {
         super();
      }
      
      public function show(param1:String) : void
      {
         var _loc2_:AutoLoadMovieClip = new AutoLoadMovieClip();
         _loc2_.setData(param1,UrlManager.getMcUrl(param1));
         AppFacade.instance.sendNotification(NoticeConst.SHOWTIPS_MC,_loc2_);
      }
      
      public function showChapter(param1:String) : void
      {
         var chapterMc:MovieClip;
         var url:String = param1;
         var bgmc:MovieClip = Core.dataLib.getObject(url) as MovieClip;
         if(!bgmc || !bgmc.numChildren)
         {
            trace(url,"不存在");
            return;
         }
         chapterMc = bgmc.getChildAt(0) as MovieClip;
         Core.mainView.addChild(chapterMc);
         chapterMc.gotoAndPlay(1);
         Core.frameAdv.delayedCall(chapterMc.totalFrames,function(param1:MovieClip):*
         {
            param1.parent && param1.parent.removeChild(param1);
            param1.stop();
         },[chapterMc]);
      }
      
      public function check() : void
      {
         if(this.count == 0)
         {
            this.parent && this.parent.removeChild(this);
         }
      }
   }
}

