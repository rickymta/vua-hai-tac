package user.view.userInfoBox
{
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class InfoToolTip extends UISprite
   {
      
      private var label:TextField;
      
      private var bgSkin:UISkin;
      
      private var timer:Timer;
      
      public function InfoToolTip()
      {
         super();
         this.bgSkin = UIManager.getUISkin("notice_bg");
         addChild(this.bgSkin);
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.label = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label.x = 10;
         this.label.y = 10;
         addChild(this.label);
         this.timer = new Timer(4000,1);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.completeHandler);
      }
      
      private function completeHandler(param1:TimerEvent) : void
      {
         this.timer.stop();
         parent && parent.removeChild(this);
      }
      
      public function setData(param1:String) : void
      {
         this.label.text = param1;
         this.bgSkin.width = this.label.textWidth + 20;
         this.bgSkin.height = 43;
         this.timer.reset();
         this.timer.start();
      }
   }
}

