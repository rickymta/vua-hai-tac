package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FailComp extends PopUpWindow
   {
      
      public static const NAME:String = "attackongeneralsfightmodule.mvc.view.components.FailComp";
      
      public static const BTN_FIGHT_AGAIN:String = "BTNFIGHTAGAINFailComp";
      
      public static const BTN_FIGHT_OVER:String = "BTNFIGHTOVERFailComp";
      
      private var _w:Number = 400;
      
      private var _cd:UISprite;
      
      private var _btn_fight_again:Button;
      
      private var _btn_fight_over:Button;
      
      private var _countTimer:CountTimer;
      
      public function FailComp(param1:String, param2:int, param3:Number)
      {
         super(this._w,180,UIManager.getUISkin(Texture.TEXT_BG_BIG),false);
         this.isLive = false;
         var _loc4_:Label = addChild(new Label(param1,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc4_.x = 0;
         _loc4_.y = 20;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         _loc4_.width = this._w;
         var _loc5_:Label = addChild(new Label(StringUtil.substitute(Globalization.getString("AttackOnGenerals.13"),param2),TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc5_.x = 0;
         _loc5_.y = 55;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc5_.width = this._w;
         this._cd = addChild(new UISprite()) as UISprite;
         this._cd.mouseChildren = false;
         this._cd.mouseEnabled = false;
         this._cd.y = _loc5_.y + _loc5_.textHeight + 15;
         var _loc6_:Number = 110;
         this._btn_fight_again = addChild(new Button(Globalization.getString("AttackOnGenerals.14"),null,80)) as Button;
         this._btn_fight_again.x = 100;
         this._btn_fight_again.y = _loc6_;
         this._btn_fight_again.name = BTN_FIGHT_AGAIN;
         this._btn_fight_again.enabled = Boolean(param2);
         this._btn_fight_over = addChild(new Button(Globalization.getString("AttackOnGenerals.15"),null,80)) as Button;
         this._btn_fight_over.x = 220;
         this._btn_fight_over.y = _loc6_;
         this._btn_fight_over.name = BTN_FIGHT_OVER;
         this._btn_fight_over.enabled = !Boolean(param2);
         var _loc7_:Label = addChild(new Label(Globalization.getString("AttackOnGenerals.16"),TextFormatLib.grey_12px)) as Label;
         _loc7_.x = 0;
         _loc7_.y = _loc6_ + this._btn_fight_over.height;
         _loc7_.autoSize = TextFieldAutoSize.CENTER;
         _loc7_.width = this._w;
         if(param2)
         {
            this._countTimer = new CountTimer();
            this._countTimer.showType = CountTimer.showType_seconds;
            this._countTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimer);
            this._countTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountTimerComplete);
            this._countTimer.start(param3);
         }
      }
      
      private function onCountTimerComplete(param1:Event) : void
      {
         this._updateCD();
      }
      
      private function onCountTimer(param1:Event) : void
      {
         this._updateCD(this._countTimer.nextTimeFormat);
      }
      
      private function _updateCD(param1:String = null) : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1)
         {
            this._cd.dispose();
            _loc7_ = param1.length;
            _loc6_ = 0;
            while(_loc6_ < _loc7_)
            {
               _loc5_ = param1.charAt(_loc6_);
               _loc4_ = Texture.SMAILL_NUM + _loc5_;
               _loc2_ = this._cd.addChild(UIManager.getUISkin(_loc4_)) as UISkin;
               if(_loc6_)
               {
                  _loc3_ = this._cd.getChildAt(_loc6_ - 1) as UISkin;
                  _loc2_.x = _loc3_.x + _loc3_.width;
               }
               _loc6_++;
            }
            this._cd.x = this._w - this._cd.width >> 1;
         }
         else if(this._cd)
         {
            this._cd.dispose();
            this._btn_fight_again.enabled = false;
            this._btn_fight_over.enabled = true;
         }
      }
   }
}

