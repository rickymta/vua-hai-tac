package crossservershipfightmodule.mvc.view.components
{
   import crossservershipfightmodule.mvc.view.utils.GL;
   import crossservershipfightmodule.mvc.view.utils.Texture;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   
   public class ClearingComp extends PopUpWindow
   {
      
      public static const NAME:String = "crossservershipfightmodule.mvc.view.components.ClearingComp";
      
      private var _tip:String;
      
      public function ClearingComp(param1:Array, param2:String, param3:String, param4:int, param5:Vector.<Vector.<int>>)
      {
         var _loc17_:UISprite = null;
         var _loc18_:UISkin = null;
         var _loc19_:UISkin = null;
         var _loc20_:Label = null;
         var _loc21_:UISkin = null;
         var _loc22_:UISkin = null;
         var _loc23_:UISkin = null;
         var _loc24_:Label = null;
         super(Core.baseStgW,Core.baseStgH,UIManager.getUISkin(Texture.END_BG),false);
         this.isLive = false;
         this.canEscClose = false;
         this.allowDrag = false;
         var _loc6_:UISkin = addChild(UIManager.getUISkin(Texture.END_TITLE)) as UISkin;
         _loc6_.x = 570;
         _loc6_.y = 120;
         var _loc7_:int = int(param1.length);
         if(_loc7_ > 3)
         {
            _loc7_ = 3;
         }
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc17_ = addChild(new UISprite()) as UISprite;
            _loc17_.x = 385;
            _loc17_.y = 200 + _loc8_ * 50;
            _loc18_ = _loc17_.addChild(UIManager.getUISkin(Texture.END_TOP_BG + (_loc8_ + 1))) as UISkin;
            _loc19_ = _loc17_.addChild(UIManager.getUISkin(Texture.END_GET_TITLE_1)) as UISkin;
            _loc19_.x = 48 - _loc8_ * 22;
            _loc20_ = _loc17_.addChild(new Label(param1[_loc8_].uname,TextFormatLib.format_0xFFFFFF_18px_verdana)) as Label;
            _loc20_.x = _loc19_.x + _loc19_.width;
            _loc21_ = _loc17_.addChild(UIManager.getUISkin(Texture.END_GET_TITLE_2)) as UISkin;
            _loc21_.x = _loc20_.x + _loc20_.textWidth + 6;
            _loc22_ = _loc17_.addChild(UIManager.getUISkin(Texture.END_TOP + (_loc8_ + 1))) as UISkin;
            _loc22_.x = _loc21_.x + _loc21_.width;
            _loc23_ = _loc17_.addChild(UIManager.getUISkin(Texture.END_GET_TITLE_3)) as UISkin;
            _loc23_.x = _loc22_.x + _loc22_.width;
            _loc24_ = _loc17_.addChild(new Label(this._rankReward(_loc8_ + 1,param5,param1[_loc8_].userlevel),TextFormatLib.format_0xFFFFFF_18px_verdana)) as Label;
            _loc24_.x = _loc23_.x + _loc23_.width;
            _loc19_.y = _loc21_.y = _loc22_.y = _loc23_.y = 10;
            _loc20_.y = _loc24_.y = 8;
            _loc18_.setSize(_loc24_.x + _loc24_.width + 90,_loc18_.height);
            _loc8_++;
         }
         var _loc9_:UISkin = addChild(UIManager.getUISkin(Texture.END_MY_TITLE_1)) as UISkin;
         _loc9_.x = 528;
         var _loc10_:Label = addChild(new Label(param2,TextFormatLib.format_0xFF0000_18px)) as Label;
         _loc10_.x = 744;
         _loc9_.y = _loc10_.y = 350;
         _loc10_.width = 60;
         _loc10_.autoSize = TextFieldAutoSize.CENTER;
         var _loc11_:UISkin = addChild(UIManager.getUISkin(Texture.END_GET_TITLE_3)) as UISkin;
         _loc11_.x = _loc9_.x;
         var _loc12_:Label = addChild(new Label(this._rankReward(int(param2),param5,MainData.getInstance().groupData.roleModle.level),TextFormatLib.format_0xFFFFFF_18px_verdana)) as Label;
         _loc12_.x = _loc11_.x + _loc11_.width;
         _loc11_.y = 380;
         _loc12_.y = 378;
         var _loc13_:UISkin = addChild(UIManager.getUISkin(Texture.END_MY_TITLE_2)) as UISkin;
         _loc13_.x = 608;
         _loc13_.y = 386;
         var _loc14_:Label = addChild(new Label(param3,TextFormatLib.format_0x00FF24_18px)) as Label;
         _loc14_.x = 700;
         _loc13_.y = 406;
         _loc14_.y = 404;
         var _loc15_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc15_.x = 552;
         _loc15_.y = 440;
         _loc15_.addEventListener(MouseEvent.CLICK,this._confirmMouseEvent);
         var _loc16_:Button = addChild(new Button(GL.FLAUNT,null,80)) as Button;
         _loc16_.x = _loc15_.x + _loc15_.width + 30;
         _loc16_.y = _loc15_.y;
         _loc16_.addEventListener(MouseEvent.CLICK,this._flauntMouseEvent);
         if(int(param2) > param4)
         {
            this._tip = StringUtil.substitute(GL.CAN_FLAUNT_TIP,param4);
         }
      }
      
      private function _rankReward(param1:int, param2:Vector.<Vector.<int>>, param3:int) : String
      {
         var _loc5_:Vector.<int> = null;
         var _loc7_:* = 0;
         var _loc8_:int = 0;
         var _loc4_:String = "";
         var _loc6_:int = param2.length - 1;
         var _loc9_:Array = [];
         var _loc10_:Array = [];
         if(param1)
         {
            _loc7_ = _loc6_;
            while(_loc7_ > -1)
            {
               if(int(param2[_loc7_][0]) == param1)
               {
                  _loc5_ = param2[_loc7_];
                  break;
               }
               _loc5_ = param2[_loc6_];
               _loc7_--;
            }
            if(_loc5_[1])
            {
               if(_loc4_ != "")
               {
                  _loc4_ += "，";
               }
               _loc4_ += _loc5_[1] * param3 + GL.BELLY;
            }
            if(_loc5_[2])
            {
               if(_loc4_ != "")
               {
                  _loc4_ += "，";
               }
               _loc4_ += _loc5_[2] + GL.EXPERIECE;
            }
            if(_loc5_[3])
            {
               if(_loc4_ != "")
               {
                  _loc4_ += "，";
               }
               _loc4_ += _loc5_[3] + GL.GOLD;
            }
            if(_loc5_[4])
            {
               if(_loc4_ != "")
               {
                  _loc4_ += "，";
               }
               _loc4_ += _loc5_[4] + GL.PRESTIGE;
            }
            if(_loc5_[5])
            {
               if(_loc4_ != "")
               {
                  _loc4_ += "，";
               }
               _loc4_ += _loc5_[5] + GL.EXECUTION;
            }
            if(_loc5_[7])
            {
               if(_loc4_ != "")
               {
                  _loc4_ += "，";
               }
               _loc4_ += _loc5_[7] + GL.HONOUR;
            }
         }
         return _loc4_;
      }
      
      private function _confirmMouseEvent(param1:MouseEvent) : void
      {
         close();
         AppFacade.instance.sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_QUIT);
      }
      
      private function _flauntMouseEvent(param1:MouseEvent) : void
      {
         if(this._tip)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":this._tip,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_FLAUNT);
            this._tip = GL.FLAUNT_TIP;
         }
      }
   }
}

