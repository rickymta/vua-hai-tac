package townteamfight.view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import townteamfight.utils.GL;
   import townteamfight.utils.Texture;
   
   public class PassPromptComp extends UISprite
   {
      
      private var _facade:AppFacade;
      
      private var _timer:Timer;
      
      private var _cardTurnCD:Label;
      
      public function PassPromptComp(param1:String, param2:String, param3:String, param4:String, param5:Vector.<Vector.<int>>, param6:int = 4)
      {
         var _loc22_:UISkin = null;
         var _loc23_:Slot = null;
         var _loc24_:SlotTemplete = null;
         var _loc25_:Label = null;
         var _loc26_:int = 0;
         var _loc27_:int = 0;
         var _loc28_:UISprite = null;
         var _loc29_:int = 0;
         super();
         var _loc7_:Sprite = addChild(new Sprite()) as Sprite;
         _loc7_.graphics.beginFill(0,0.6);
         _loc7_.graphics.drawRect(0,0,Core.baseStgW,Core.baseStgH);
         var _loc8_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc9_:UISkin = _loc8_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_BG)) as UISkin;
         _loc9_.x = (Core.stgW >> 1) - (_loc9_.width >> 1);
         _loc9_.y = (Core.stgH >> 1) - (_loc9_.height >> 1);
         var _loc10_:UISkin = _loc8_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_TITLE)) as UISkin;
         _loc10_.x = _loc9_.x + ((_loc9_.width >> 1) - (_loc10_.width >> 1));
         _loc10_.y = _loc9_.y - (_loc10_.height >> 1);
         var _loc11_:UISkin = _loc8_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_GET_BELLY)) as UISkin;
         _loc11_.x = _loc10_.x + 30;
         _loc11_.y = _loc9_.y + 50;
         var _loc12_:Label = _loc8_.addChild(new Label(param3,TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF])) as Label;
         _loc12_.x = _loc11_.x + _loc11_.width + 10;
         _loc12_.y = _loc11_.y - 5;
         var _loc13_:UISkin = _loc8_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_GET_EXP)) as UISkin;
         _loc13_.x = _loc11_.x;
         _loc13_.y = _loc11_.y + _loc11_.height + 10;
         var _loc14_:Label = _loc8_.addChild(new Label(param4,TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF])) as Label;
         _loc14_.x = _loc13_.x + _loc13_.width + 10;
         _loc14_.y = _loc13_.y - 5;
         var _loc15_:int = int(param5.length);
         if(_loc15_)
         {
            _loc22_ = _loc8_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_GET_GOODS)) as UISkin;
            _loc22_.x = _loc11_.x;
            _loc22_.y = _loc13_.y + _loc13_.height + 10;
            _loc26_ = _loc22_.x + _loc22_.width + 10;
            _loc27_ = int(_loc22_.y);
            _loc29_ = 0;
            while(_loc29_ < _loc15_)
            {
               _loc28_ = _loc8_.addChild(new UISprite()) as UISprite;
               _loc23_ = _loc28_.addChild(new Slot()) as Slot;
               _loc24_ = new SlotTemplete();
               _loc24_.tempID = int(param5[_loc29_][0]);
               _loc23_.setItem(_loc24_,false,false,false,false);
               _loc25_ = _loc28_.addChild(new Label("X" + param5[_loc29_][1],TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF])) as Label;
               _loc25_.x = _loc23_.width + 6;
               _loc25_.y = _loc23_.height - _loc25_.height;
               _loc28_.x = _loc26_ + _loc29_ * (_loc28_.width + 10);
               _loc28_.y = _loc27_;
               _loc29_++;
            }
         }
         var _loc16_:UISprite = _loc8_.addChild(new UISprite()) as UISprite;
         _loc16_.x = _loc9_.x + _loc9_.width + 10 - _loc9_.width / 3;
         _loc16_.y = _loc10_.y + _loc10_.height;
         var _loc17_:UISkin = _loc16_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_SCORE_BG)) as UISkin;
         var _loc18_:MovieClip = _loc16_.addChild(AssetManager.getMc(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_SCORE_PREFIX + param1)) as MovieClip;
         _loc18_.x = _loc17_.width >> 1;
         _loc18_.y = _loc17_.height >> 1;
         _loc18_.gotoAndStop(1);
         TweenLite.to(_loc18_,_loc18_.totalFrames / Core.stg.frameRate,{
            "delay":0.4,
            "frame":_loc18_.totalFrames
         });
         var _loc19_:UISkin = _loc16_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_PASS_PROMPT_SCORE)) as UISkin;
         _loc19_.x = _loc17_.width / 4;
         _loc19_.y = _loc17_.height;
         var _loc20_:Label = _loc16_.addChild(new Label(param2,TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF])) as Label;
         _loc20_.x = _loc19_.x + _loc19_.width;
         _loc20_.y = _loc19_.y - 4;
         this._cardTurnCD = _loc8_.addChild(new Label(StringUtil.substitute(GL.CARD_TURN_CD,param6),TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF])) as Label;
         this._cardTurnCD.x = _loc11_.x;
         this._cardTurnCD.y = _loc16_.y + _loc17_.height - 6;
         this._setTimer(param6 - 1);
         TweenLite.from(_loc8_,0.4,{"x":String(_loc8_.width)});
         this._facade = AppFacade.instance;
         var _loc21_:TownMapProxy = this._facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         _loc21_.canMoving = false;
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._cardTurnCD.text = StringUtil.substitute(GL.CARD_TURN_CD,this._timer.repeatCount - this._timer.currentCount + 1);
      }
      
      private function _timerCompleteHandler(param1:TimerEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TOWN_TEAM_FIGHT_PASS_PROMPT_CLOSE);
      }
      
      private function _setTimer(param1:int) : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000,param1);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.addEventListener(TimerEvent.TIMER_COMPLETE,this._timerCompleteHandler);
            this._timer.start();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this._timerCompleteHandler);
            this._timer = null;
         }
      }
      
      override public function dispose() : void
      {
         this._killTimer();
         super.dispose();
      }
   }
}

