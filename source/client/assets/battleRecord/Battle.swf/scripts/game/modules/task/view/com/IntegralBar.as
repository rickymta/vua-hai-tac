package game.modules.task.view.com
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   
   public class IntegralBar extends UISprite
   {
      
      private var bar:ProgressBar;
      
      private var lbl:Label;
      
      private var bg:UISkin;
      
      private var mc:MovieClip;
      
      public function IntegralBar()
      {
         super();
         this.bg = UIManager.getUISkin("integralBar");
         addChild(this.bg);
         this.mc = AssetManager.getMc("MC_daytaskProBlue");
         addChild(this.mc);
         this.mc.x = this.bg.x + 9;
         this.mc.y = 23;
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(0);
         _loc1_.graphics.drawRoundRect(0,0,17,247,17,17);
         _loc1_.y = 23;
         _loc1_.x = this.bg.x + 9;
         addChild(_loc1_);
         this.mc.mask = _loc1_;
         this.lbl = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lbl);
         this.lbl.x = this.bg.width - this.lbl.width >> 1;
         this.lbl.y = 270;
         this.updateValue(0,1);
      }
      
      public function updateValue(param1:int, param2:int, param3:Boolean = false) : void
      {
         this.lbl.text = param1.toString();
         TweenLite.killTweensOf(this.mc);
         var _loc4_:int = 25 + 247 - 247 * param1 / param2;
         if(param3)
         {
            TweenLite.to(this.mc,0.6,{"y":_loc4_});
         }
         else
         {
            this.mc.y = _loc4_;
         }
         this.lbl.x = this.bg.width - this.lbl.width >> 1;
      }
   }
}

