package mvc.view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RewardComponent extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var txt:Label;
      
      private var mouseKey:Number;
      
      private var mouseFrm:int = 40;
      
      private var flag:int = 2;
      
      public function RewardComponent()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.x = -40;
         _loc1_.y = 50;
         _loc1_.width = 128;
         _loc1_.height = 20;
         this.addChild(_loc1_);
      }
      
      public function setData(param1:String, param2:String, param3:Boolean) : void
      {
         var num:Number = NaN;
         var mc:MovieClip = null;
         var effectComplete:Function = null;
         var bg:String = param1;
         var txtStr:String = param2;
         var flag:Boolean = param3;
         effectComplete = function():void
         {
            mc && mc.parent && mc.parent.removeChild(mc);
         };
         if(this._bg != null)
         {
            this._bg.parent.removeChild(this._bg);
         }
         if(this.txt != null)
         {
            this.txt.parent.removeChild(this.txt);
         }
         this._bg = UIManager.getUISkin(bg);
         addChild(this._bg);
         this.txt = new Label(txtStr,TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.txt.x = -40;
         this.txt.y = 50;
         this.txt.width = 128;
         this.txt.height = 25;
         addChild(this.txt);
         num = setTimeout(function():void
         {
            runMouse();
            clearTimeout(num);
         },Math.random() * 1000);
         if(!flag)
         {
            return;
         }
         mc = AssetManager.getMc("gemInlayEffect");
         mc.x = 23;
         mc.y = 20;
         this.addChild(mc);
         mc.addFrameScript(mc.totalFrames - 1,effectComplete);
         mc.play();
      }
      
      public function runMouse() : void
      {
         var start:Function = null;
         start = function():void
         {
            flag = flag == 2 ? -2 : 2;
            if(_bg != null)
            {
               TweenLite.to(_bg,1,{"y":flag});
            }
         };
         this.stopMouse();
         this.mouseKey = Core.frameAdv.setInterval(this.mouseFrm,start);
      }
      
      private function stopMouse() : void
      {
         Core.frameAdv.clearForId(this.mouseKey);
         this.mouseKey = 0;
      }
   }
}

