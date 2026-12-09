package game.modules.task.view.com
{
   import flash.display.Bitmap;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.AutoLoadMovieClip;
   
   public class TargetTaskIcon extends UISprite
   {
      
      private var bgicon:UISkin;
      
      private var iconbg:Bitmap;
      
      private var icon:AutoLoadBmp;
      
      public var taskType:int;
      
      private var _enbale:Boolean;
      
      private var finishMc:AutoLoadMovieClip = new AutoLoadMovieClip();
      
      public function TargetTaskIcon()
      {
         super();
         this.mouseChildren = false;
         this.bgicon = UIManager.getUISkin("slot_bg");
         addChild(this.bgicon);
         this.iconbg = new Bitmap();
         this.iconbg.bitmapData = AssetManager.getImgData("daytask_icon");
         addChild(this.iconbg);
         this.icon = new AutoLoadBmp();
         addChild(this.icon);
         this.finishMc.mouseChildren = false;
         this.finishMc.mouseEnabled = false;
         this.finishMc.setData("MC_BAOSHITANSUO_50","swfs/mc/MC_BAOSHITANSUO.swf");
         this.finishMc.stop();
         this.finishMc.x = 48 / 2;
         this.finishMc.y = 48 / 2;
         addChild(this.finishMc);
      }
      
      public function setType(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         this.taskType = param1;
         if(param1 == -1)
         {
            this.icon.visible = false;
            this.iconbg.visible = true;
            this.unSetToolTip();
            this.finishMc.visible = false;
            this.finishMc.stop();
         }
         else
         {
            this.iconbg.visible = false;
            this.icon.visible = true;
            _loc2_ = "";
            for each(_loc3_ in XmlManager.dayTaskConf)
            {
               if(int(_loc3_.@type) == param1)
               {
                  _loc2_ = _loc3_.@taskname;
                  break;
               }
            }
            this.setToolTip(_loc2_);
            this.icon.setUrl(UrlManager.getDayTaskIcon(param1.toString()));
         }
      }
      
      public function set enable(param1:Boolean) : void
      {
         this._enbale;
         if(!param1)
         {
            this.filters = [FilterLib.enbaleFilter];
            this.finishMc.visible = false;
            this.finishMc.stop();
         }
         else
         {
            this.filters = [];
            this.finishMc.visible = true;
            this.finishMc.play(1,true);
         }
      }
      
      public function get enable() : Boolean
      {
         return this._enbale;
      }
   }
}

