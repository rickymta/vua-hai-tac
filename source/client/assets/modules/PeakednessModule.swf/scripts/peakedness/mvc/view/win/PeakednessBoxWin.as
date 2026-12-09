package peakedness.mvc.view.win
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class PeakednessBoxWin extends UISprite
   {
      
      public var btn_getAward:MovieClip;
      
      public var getAwardList:Array;
      
      private var _boxReward:Object;
      
      private var _tf_star_1:Label;
      
      private var _tf_star_2:Label;
      
      private var _tf_star_3:Label;
      
      private var _tf_star_4:Label;
      
      public function PeakednessBoxWin()
      {
         super();
         this.initUI();
         this.initEvent();
      }
      
      private function initUI() : void
      {
         this.getAwardList = [];
         var _loc1_:UISkin = UIManager.getUISkin("boxBg");
         _loc1_.height = 40;
         this.addChild(_loc1_);
         _loc1_.x = 45;
         _loc1_.y = 25;
         _loc1_ = UIManager.getUISkin("boxBg");
         _loc1_.height = 40;
         this.addChild(_loc1_);
         _loc1_.x = 45;
         _loc1_.y = 103;
         _loc1_ = UIManager.getUISkin("boxBg");
         _loc1_.height = 40;
         this.addChild(_loc1_);
         _loc1_.x = 45;
         _loc1_.y = 174;
         _loc1_ = UIManager.getUISkin("boxBg");
         _loc1_.height = 40;
         this.addChild(_loc1_);
         _loc1_.x = 45;
         _loc1_.y = 250;
         _loc1_ = UIManager.getUISkin("flag_star");
         this.addChild(_loc1_);
         _loc1_.x = 150;
         this._tf_star_1 = new Label("12",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.addChild(this._tf_star_1);
         this._tf_star_1.x = 111;
         _loc1_.y = this._tf_star_1.y = 252;
         this.btn_getAward = AssetManager.getMc("BronzeBox");
         this.addChild(this.btn_getAward);
         this.btn_getAward.stop();
         this.btn_getAward.x = 5;
         this.btn_getAward.y = 219;
         this.btn_getAward.mouseChildren = false;
         this.btn_getAward.name = "getAward_1";
         this.getAwardList.push(this.btn_getAward);
         _loc1_ = UIManager.getUISkin("flag_star");
         this.addChild(_loc1_);
         _loc1_.x = 150;
         this._tf_star_2 = new Label("24",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.addChild(this._tf_star_2);
         this._tf_star_2.x = 111;
         _loc1_.y = this._tf_star_2.y = 177;
         this.btn_getAward = AssetManager.getMc("SilverBox");
         this.addChild(this.btn_getAward);
         this.btn_getAward.stop();
         this.btn_getAward.x = 86;
         this.btn_getAward.y = 212;
         this.btn_getAward.mouseChildren = false;
         this.btn_getAward.name = "getAward_2";
         this.getAwardList.push(this.btn_getAward);
         _loc1_ = UIManager.getUISkin("flag_star");
         this.addChild(_loc1_);
         _loc1_.x = 150;
         this._tf_star_3 = new Label("36",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.addChild(this._tf_star_3);
         this._tf_star_3.x = 111;
         _loc1_.y = this._tf_star_3.y = 106;
         this.btn_getAward = AssetManager.getMc("GoldBox");
         this.addChild(this.btn_getAward);
         this.btn_getAward.stop();
         this.btn_getAward.x = -14;
         this.btn_getAward.y = 55;
         this.btn_getAward.mouseChildren = false;
         this.btn_getAward.name = "getAward_3";
         this.getAwardList.push(this.btn_getAward);
         _loc1_ = UIManager.getUISkin("flag_star");
         this.addChild(_loc1_);
         _loc1_.x = 150;
         this._tf_star_4 = new Label("48",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.addChild(this._tf_star_4);
         this._tf_star_4.x = 111;
         _loc1_.y = this._tf_star_4.y = 28;
         this.btn_getAward = AssetManager.getMc("PlatinaBox");
         this.addChild(this.btn_getAward);
         this.btn_getAward.stop();
         this.btn_getAward.x = 62;
         this.btn_getAward.y = 38;
         this.btn_getAward.mouseChildren = false;
         this.btn_getAward.name = "getAward_4";
         this.getAwardList.push(this.btn_getAward);
      }
      
      private function initEvent() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.getAwardList.length)
         {
            _loc2_ = this.getAwardList[_loc1_] as MovieClip;
            _loc2_.buttonMode = true;
            _loc2_.addEventListener(MouseEvent.CLICK,this.onAwardHandler);
            _loc2_.addEventListener(MouseEvent.ROLL_OUT,this.onAwardOutHandler);
            _loc2_.addEventListener(MouseEvent.ROLL_OVER,this.onAwardOverHandler);
            _loc1_++;
         }
      }
      
      protected function onAwardOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.gotoAndPlay(3);
      }
      
      protected function onAwardOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.hasOwnProperty("state") && _loc2_["state"] == 0)
         {
            _loc2_.gotoAndStop(1);
         }
         else
         {
            _loc2_.gotoAndPlay(3);
         }
      }
      
      protected function onAwardHandler(param1:MouseEvent) : void
      {
         var isGetAward:Boolean;
         var num:int = 0;
         var event:MouseEvent = param1;
         var mc:MovieClip = event.currentTarget as MovieClip;
         num = int((event.currentTarget.name as String).replace("getAward_",""));
         var win:PeakednessBoxAwardWin = new PeakednessBoxAwardWin(function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_BOX_GETSTARREWARD,{"type":num});
         });
         var xml:XMLList = XmlManager.mountain_challengeXml.mountain_challenge;
         var obj:Object = new Object();
         obj.itemId = this._boxReward && this._boxReward[num].reward;
         obj.needStar = String(xml[0].@starReward).split("|")[num - 1];
         isGetAward = false;
         if(mc.hasOwnProperty("state") && mc["state"] == 1)
         {
            isGetAward = true;
         }
         win.setBoxPrizeInfo(obj,isGetAward);
         PopUpCenter.addPopUp("box",win,false,true);
      }
      
      override public function dispose() : void
      {
         this.getAwardList = null;
         super.dispose();
      }
      
      public function setdata(param1:Object) : void
      {
         this._boxReward = param1;
         var _loc2_:XMLList = XmlManager.mountain_challengeXml.mountain_challenge;
         var _loc3_:Array = String(_loc2_[0].@starReward).split("|");
         if(_loc3_.length >= 4)
         {
            this._tf_star_1.text = _loc3_[0];
            this._tf_star_2.text = _loc3_[1];
            this._tf_star_3.text = _loc3_[2];
            this._tf_star_4.text = _loc3_[3];
         }
      }
   }
}

