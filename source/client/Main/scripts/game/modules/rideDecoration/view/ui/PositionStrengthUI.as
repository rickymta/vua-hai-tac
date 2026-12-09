package game.modules.rideDecoration.view.ui
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.rideDecoration.RideDecorationData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.EquipPositionInfo;
   import game.modules.rideDecoration.view.component.PositionStrengthItem;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PositionStrengthUI extends Sprite
   {
      
      private var _leftPosition:PositionStrengthItem;
      
      private var _rightPosition:PositionStrengthItem;
      
      private var _costLabel:Label;
      
      private var _curResource:Label;
      
      private var _strengthBtn:Button;
      
      private var _strengthPos:int;
      
      private var _isSuccess:Boolean;
      
      private var _successEffect:MovieClip;
      
      private var _failEffect:MovieClip;
      
      public function PositionStrengthUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:Label = null;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(300,376);
         this.addChild(_loc1_);
         this._leftPosition = new PositionStrengthItem();
         this._leftPosition.x = 30;
         this._leftPosition.y = 18;
         this.addChild(this._leftPosition);
         var _loc2_:Label = new Label(Globalization.getString("decotation.9"),TextFormatLib.format_0x00FF00_12px);
         _loc2_.x = 115;
         _loc2_.y = 45;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("arrow_green_3");
         _loc3_.x = 115;
         _loc3_.y = 60;
         this.addChild(_loc3_);
         this._rightPosition = new PositionStrengthItem();
         this._rightPosition.x = 207;
         this._rightPosition.y = 18;
         this.addChild(this._rightPosition);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc4_.setSize(202,26);
         _loc4_.x = 46;
         _loc4_.y = 140;
         this.addChild(_loc4_);
         this._costLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._costLabel.x = 96;
         this._costLabel.y = 144;
         this.addChild(this._costLabel);
         _loc5_ = new Label(Globalization.getString("decotation.15"),TextFormatLib.format_0x00FF00_12px);
         _loc5_.x = 70;
         _loc5_.y = 174;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("crystal");
         _loc6_.x = _loc5_.width + 72;
         _loc6_.y = 176;
         this.addChild(_loc6_);
         this._curResource = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._curResource.x = _loc6_.x + _loc6_.width;
         this._curResource.y = 174;
         this.addChild(this._curResource);
         this._strengthBtn = new Button(Globalization.getString("Strengthen.33"),null,70,UIManager.getMultiUISkin("button_big"));
         this._strengthBtn.x = 115;
         this._strengthBtn.y = 196;
         this.addChild(this._strengthBtn);
         var _loc7_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc7_.setSize(282,120);
         _loc7_.x = 6;
         _loc7_.y = 235;
         this.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("decotation.13"),TextFormatLib.format_0xffb932_12px);
         _loc8_.x = 24;
         _loc8_.y = 242;
         this.addChild(_loc8_);
         var _loc9_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc9_.leading = 4;
         var _loc10_:Label = new Label(Globalization.getString("decotation.14"),_loc9_);
         _loc10_.x = 24;
         _loc10_.y = 260;
         _loc10_.width = 260;
         _loc10_.wordWrap = true;
         this.addChild(_loc10_);
         this._successEffect = AssetManager.getMc("reinforce_success");
         this._successEffect.stop();
         this._successEffect.x = 140;
         this._successEffect.y = 32;
         this._successEffect.addFrameScript(this._successEffect.totalFrames - 1,this.stopMc);
         this._failEffect = AssetManager.getMc("reinforce_fail");
         this._failEffect.gotoAndStop(1);
         this._failEffect.x = 140;
         this._failEffect.y = 32;
         this._failEffect.addFrameScript(this._failEffect.totalFrames - 1,this.stopMc);
         this._strengthBtn.addEventListener(MouseEvent.CLICK,this.onStrengthHandler);
      }
      
      private function stopMc() : void
      {
         var _loc1_:MovieClip = this._isSuccess ? this._successEffect : this._failEffect;
         _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
         _loc1_.stop();
      }
      
      private function onStrengthHandler(param1:MouseEvent) : void
      {
         var _loc2_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc3_:EquipPositionInfo = DecorationManager.getPositionInfoById(this._strengthPos);
         var _loc4_:Object = _loc2_.getPositionInfoById(this._strengthPos);
         var _loc5_:int = (Boolean(_loc4_)) && _loc4_.hasOwnProperty("level") ? int(_loc4_["level"]) : 0;
         if(_loc3_.isMaxLevel(_loc5_))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("decotation.11"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc2_.resource < _loc3_.getResourceById(_loc5_ + 1))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("decotation.12"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_REINFORCE_DECORATION,{
            "pos":this._strengthPos,
            "type":1
         });
      }
      
      public function updateStrengthData(param1:int) : void
      {
         this._strengthPos = param1;
         this._leftPosition.initData(param1);
         this._rightPosition.initData(param1,"right");
         var _loc2_:EquipPositionInfo = DecorationManager.getPositionInfoById(param1);
         var _loc3_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc4_:int = int(_loc3_.getPositionInfoById(param1).level);
         var _loc5_:int = _loc2_.getResourceById(_loc4_ + 1);
         this._costLabel.htmlText = StringUtil.substitute(Globalization.getString("decotation.10"),_loc5_);
         this._curResource.text = _loc3_.resource.toString();
      }
      
      public function playEffect(param1:Boolean) : void
      {
         this._isSuccess = param1;
         if(param1)
         {
            this.addChild(this._successEffect);
            this._successEffect.gotoAndPlay(1);
            this._failEffect.stop();
            this._failEffect.parent && this._failEffect.parent.removeChild(this._failEffect);
         }
         else
         {
            this.addChild(this._failEffect);
            this._failEffect.gotoAndPlay(1);
            this._successEffect.stop();
            this._successEffect.parent && this._successEffect.parent.removeChild(this._successEffect);
         }
      }
   }
}

