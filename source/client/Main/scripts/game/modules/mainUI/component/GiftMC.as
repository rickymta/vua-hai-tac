package game.modules.mainUI.component
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.data.gift.GiftData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GiftMC extends Sprite
   {
      
      public var lbl:Label;
      
      public var timer:CountTimer;
      
      private var btn:SpecialImgButton;
      
      private var curStepNeedTime:Number;
      
      private var _gift:GiftData;
      
      private var effectMC:MovieClip;
      
      public function GiftMC()
      {
         super();
         this.btn = new SpecialImgButton(UIManager.getMultiUISkin("online_gift"));
         addChild(this.btn);
         this.lbl = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.lbl.autoSize = "center";
         this.lbl.x = 0;
         this.lbl.width = 66;
         this.btn.addChild(this.lbl);
         this.timer = new CountTimer();
         this.timer.addEventListener(CountTimer.EVENT_TIMER,this.updateCountTimer);
         this.timer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeCountTimer);
      }
      
      private function completeCountTimer(param1:Event) : void
      {
         this.timer && this.timer.stop();
         this.testTime();
      }
      
      private function updateCountTimer(param1:Event) : void
      {
         this.lbl.text = this.timer.nextTimeFormat;
      }
      
      public function setData(param1:GiftData) : void
      {
         this._gift = param1;
         this.curStepNeedTime = XmlManager.gift[param1.id].attribute("phase_" + param1.step) * 1000;
         this.lbl.y = 60;
         this.testTime();
      }
      
      private function testTime() : void
      {
         var _loc1_:Number = TimeManager.getInstance().getTime() - this._gift.begin_time + this._gift.accumulate_time * 1000;
         if(_loc1_ >= this.curStepNeedTime)
         {
            this.lbl.text = Globalization.getString("sign.18");
            this.lbl.textColor = ColorLib.green;
            this.showRuningEffect();
         }
         else
         {
            this.timer.start(Math.ceil((this.curStepNeedTime - _loc1_) / 1000));
            this.lbl.textColor = ColorLib.color_FFED89;
            this.hideEffect();
         }
      }
      
      private function showRuningEffect() : void
      {
         this.effectMC = AssetManager.getMc("RightLight50");
         this.effectMC.x = 32.5;
         this.effectMC.y = 33.5;
         this.btn.showEffect(this.effectMC);
      }
      
      public function hideEffect() : void
      {
         this.btn.hideEffect();
      }
      
      override public function get height() : Number
      {
         return this.btn.height;
      }
      
      override public function get width() : Number
      {
         return this.btn.width;
      }
   }
}

