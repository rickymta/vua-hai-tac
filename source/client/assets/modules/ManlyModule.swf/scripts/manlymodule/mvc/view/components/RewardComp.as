package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.view.utils.GL;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   
   public class RewardComp extends PopUpWindow
   {
      
      public static const NAME:String = "manlymodule.mvc.view.components.RewardComp";
      
      private var _again:Boolean;
      
      private var _times:int;
      
      private var _titStr:String;
      
      private var _btnStr:String;
      
      private var _triType:int;
      
      public function RewardComp(param1:int, param2:int, param3:Array, param4:int, param5:Boolean, param6:int, param7:String, param8:String, param9:int, param10:int = 0)
      {
         var _loc16_:MovieClip = null;
         var _loc17_:UISkin = null;
         var _loc18_:Label = null;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:UISprite = null;
         var _loc31_:Button = null;
         var _loc32_:int = 0;
         var _loc33_:UISprite = null;
         var _loc34_:Label = null;
         var _loc35_:MovieClip = null;
         var _loc36_:UISkin = null;
         var _loc37_:Label = null;
         super();
         this._again = param5;
         this._times = param6;
         this._titStr = param7;
         this._btnStr = param8;
         this._triType = param9;
         isLive = false;
         title = StringUtil.substitute(this._titStr,param6);
         var _loc11_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc11_.x = 6;
         _loc11_.y = 30;
         var _loc12_:Label = addChild(new Label("",TextFormatLib.format_0xffb932_14px_verdana)) as Label;
         _loc12_.x = 26;
         _loc12_.y = 50;
         _loc12_.htmlText = StringUtil.substitute(GL.MANLYMODULE12,param1,param2);
         var _loc13_:Number = _loc12_.textWidth + 30;
         var _loc14_:Number = _loc13_ + 12;
         var _loc15_:Array = [TextFormatLib.format_0xffeb0d_14px,TextFormatLib.format_0x39fe47_14px,TextFormatLib.format_0xc1263f_14px,TextFormatLib.format_0x207CED_14px];
         var _loc22_:int = int(param3.length);
         var _loc23_:int = 2;
         var _loc24_:Boolean = false;
         var _loc25_:int = 0;
         while(_loc25_ < _loc22_)
         {
            _loc19_ = int(param3[_loc25_][0]);
            _loc20_ = int(param3[_loc25_][1]);
            if(_loc19_ == 2)
            {
               _loc20_ -= param4;
            }
            if(_loc19_ == 2 && _loc20_ == 0)
            {
               _loc23_ = 0;
            }
            if(_loc19_ == 3)
            {
               _loc24_ = true;
               _loc20_ -= param10;
            }
            if(_loc20_ != 0)
            {
               _loc21_ = addChild(new UISprite()) as UISprite;
               if(_loc19_ == 3)
               {
                  _loc24_ = true;
                  _loc32_ = _loc19_ + 1;
                  _loc16_ = _loc21_.addChild(AssetManager.getMc("manlymodule.PropertySmall" + _loc32_)) as MovieClip;
                  _loc16_.x = 8;
                  _loc16_.y = 5;
                  _loc17_ = _loc21_.addChild(UIManager.getUISkin("ManlylittleT5")) as UISkin;
                  _loc17_.x = _loc16_.width - 10;
                  _loc17_.y = -12;
               }
               else
               {
                  _loc16_ = _loc21_.addChild(AssetManager.getMc("manlymodule.PropertySmall" + _loc19_)) as MovieClip;
                  _loc17_ = _loc21_.addChild(UIManager.getUISkin("ManlylittleT" + (_loc25_ + 1))) as UISkin;
                  _loc17_.x = _loc16_.width;
                  _loc17_.y = 1;
               }
               _loc18_ = _loc21_.addChild(new Label(String(_loc20_),_loc15_[_loc25_])) as Label;
               if(_loc19_ == 3)
               {
                  _loc18_.x = _loc17_.x + _loc17_.width + 2 - 45;
               }
               else
               {
                  _loc18_.x = _loc17_.x + _loc17_.width + 2;
               }
               _loc18_.y = 3;
               _loc21_.x = (_loc14_ >> 1) - 75;
               _loc21_.y = 75 + _loc25_ * 30;
               if(_loc19_ == 3 && _loc23_ == 0)
               {
                  _loc17_.x += 3;
                  _loc21_.y = 70 + (_loc25_ - 1) * 30;
               }
            }
            _loc25_++;
         }
         var _loc26_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc27_:Label = _loc26_.addChild(new Label(GL.MANLYMODULE7,TextFormatLib.format_0xffb932_14px_verdana)) as Label;
         _loc27_.y = 2;
         var _loc28_:MovieClip = _loc26_.addChild(AssetManager.getMc("manlymodule.PropertySmall2")) as MovieClip;
         _loc28_.x = _loc27_.textWidth + 5;
         var _loc29_:UISkin = _loc26_.addChild(UIManager.getUISkin("ManlylittleT3")) as UISkin;
         _loc29_.x = _loc28_.x + _loc28_.width;
         var _loc30_:Label = _loc26_.addChild(new Label(String(param4),TextFormatLib.format_0xc1263f_14px)) as Label;
         _loc30_.x = _loc29_.x + _loc29_.width + 2;
         _loc30_.y = 5;
         _loc26_.x = _loc12_.x;
         _loc26_.y = _loc21_.y + 35;
         if(_loc24_ && param10 != 0)
         {
            _loc33_ = addChild(new UISprite()) as UISprite;
            _loc34_ = _loc33_.addChild(new Label(GL.MANLYMODULE7,TextFormatLib.format_0xffb932_14px_verdana)) as Label;
            _loc34_.y = 2;
            _loc35_ = _loc33_.addChild(AssetManager.getMc("manlymodule.PropertySmall4")) as MovieClip;
            _loc35_.x = _loc34_.textWidth + 13;
            _loc35_.y = 5;
            _loc36_ = _loc33_.addChild(UIManager.getUISkin("ManlylittleT5")) as UISkin;
            _loc36_.x = _loc35_.x + _loc35_.width - 17;
            _loc36_.y = -10;
            _loc37_ = _loc33_.addChild(new Label(String(param10),TextFormatLib.format_0x207CED_14px)) as Label;
            _loc37_.x = _loc36_.x + _loc36_.width + 2 - 50;
            _loc37_.y = 3;
            _loc33_.x = _loc12_.x;
            _loc33_.y = _loc26_.y + 35;
            _loc11_.setSize(_loc13_,250);
         }
         else
         {
            _loc11_.setSize(_loc13_,_loc26_.y + _loc26_.height - _loc11_.y + 10);
         }
         if(param5)
         {
            _loc31_ = addChild(new Button(StringUtil.substitute(this._btnStr,param6),null,130)) as Button;
         }
         else
         {
            _loc31_ = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         }
         _loc31_.x = _loc14_ - _loc31_.width >> 1;
         _loc31_.y = _loc11_.y + _loc11_.height;
         _loc31_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(_loc14_,_loc31_.y + 40);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         if(this._again)
         {
            if(this._triType == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.MANLY_GOLD_TRIAL_AGAIN,this._times);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.MANLY_BELLY_TWEENTY,this._times);
            }
         }
         close();
      }
   }
}

