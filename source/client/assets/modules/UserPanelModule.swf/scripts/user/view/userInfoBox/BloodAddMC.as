package user.view.userInfoBox
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ScrollBarEvent;
   import util.Globalization;
   
   public class BloodAddMC extends PopUpWindow
   {
      
      public static const CONFIRM_ADD:String = "confirmAdd";
      
      public static const NAME:String = "user.view.userInfoBox.BloodAddMC";
      
      private var _maxBlood:Number;
      
      private var _currentBlood:Number;
      
      private var txt_addNum:Label;
      
      private var btn_add:Button;
      
      private var btn_reduce:Button;
      
      private var label_blood:Label;
      
      private var txt_blood:Label;
      
      private var label_cost:Label;
      
      private var txt_cost:Label;
      
      private var btn_ok:Button;
      
      private var btn_cancel:Button;
      
      private var _canBuyBlood:Number;
      
      private var slider:Slider;
      
      private var slot1:BloodSlot;
      
      private var slot2:BloodSlot;
      
      private var slot3:BloodSlot;
      
      private var _buyPerBelly:int;
      
      public function BloodAddMC()
      {
         super(490,254);
         this.setTitleImageData(AssetManager.getImgData("title_tili"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(476,180);
         pane.addChild(_loc1_);
         this.btn_reduce = new Button("",null,23,UIManager.getMultiUISkin("minus"));
         this.btn_reduce.x = 66;
         this.btn_reduce.y = 15;
         pane.addChild(this.btn_reduce);
         this.slider = new Slider(270);
         this.slider.x = 74;
         this.slider.y = 15;
         pane.addChild(this.slider);
         this.btn_add = new Button("",null,23,UIManager.getMultiUISkin("plus"));
         this.btn_add.x = 386;
         this.btn_add.y = 15;
         pane.addChild(this.btn_add);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 188;
         _loc1_.x = 10;
         _loc1_.y = 42;
         pane.addChild(_loc1_);
         this.label_blood = new Label(Globalization.getString("user.3"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.label_blood.x = 13;
         this.label_blood.y = 42;
         pane.addChild(this.label_blood);
         this.txt_blood = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_blood.autoSize = "center";
         this.txt_blood.x = 70;
         this.txt_blood.y = 42;
         this.txt_blood.width = 124;
         pane.addChild(this.txt_blood);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 130;
         _loc1_.x = 200;
         _loc1_.y = 42;
         pane.addChild(_loc1_);
         this.label_cost = new Label(Globalization.getString("user.58"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.label_cost.x = 204;
         this.label_cost.y = 42;
         pane.addChild(this.label_cost);
         this.txt_addNum = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_addNum.autoSize = "center";
         this.txt_addNum.x = 260;
         this.txt_addNum.y = 42;
         this.txt_addNum.width = 68;
         pane.addChild(this.txt_addNum);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 130;
         _loc1_.x = 332;
         _loc1_.y = 42;
         pane.addChild(_loc1_);
         this.label_cost = new Label(Globalization.getString("user.1"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.label_cost.x = 335;
         this.label_cost.y = 42;
         pane.addChild(this.label_cost);
         this.txt_cost = new Label("0",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_cost.autoSize = "center";
         this.txt_cost.x = 394;
         this.txt_cost.y = 42;
         this.txt_cost.width = 68;
         pane.addChild(this.txt_cost);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 462;
         _loc1_.x = 4;
         _loc1_.y = 70;
         pane.addChild(_loc1_);
         this.btn_ok = new Button(Globalization.getString("user.59"),null,78);
         this.btn_ok.x = 150;
         this.btn_ok.y = 182;
         pane.addChild(this.btn_ok);
         this.btn_cancel = new Button(Globalization.quxiao,null,78);
         this.btn_cancel.x = 262;
         this.btn_cancel.y = 182;
         pane.addChild(this.btn_cancel);
         this.slot1 = new BloodSlot([Globalization.getString("user.60"),"small_blood",Globalization.getString("user.63")]);
         this.slot1.x = 78;
         this.slot1.y = 112;
         addChild(this.slot1);
         this.slot2 = new BloodSlot([Globalization.getString("user.61"),"normal_blood",Globalization.getString("user.64")]);
         this.slot2.x = 212;
         this.slot2.y = 112;
         addChild(this.slot2);
         this.slot3 = new BloodSlot([Globalization.getString("user.62"),"big_blood",Globalization.getString("user.65")]);
         this.slot3.x = 346;
         this.slot3.y = 112;
         addChild(this.slot3);
         this.btn_ok.addEventListener(MouseEvent.CLICK,this.clickOkHandler);
         this.btn_cancel.addEventListener(MouseEvent.CLICK,this.clickCancelHandler);
         this.btn_reduce.addEventListener(MouseEvent.CLICK,this.reduceBloodHandler);
         this.btn_add.addEventListener(MouseEvent.CLICK,this.addBloodHandler);
         this.slider.addEventListener(ScrollBarEvent.Progress_Update,this.updateProgressHandler);
         this.slot1.addEventListener(MouseEvent.CLICK,this.addPercentTenHandler);
         this.slot2.addEventListener(MouseEvent.CLICK,this.addPercentFiftyHandler);
         this.slot3.addEventListener(MouseEvent.CLICK,this.addFullHandler);
      }
      
      private function addPercentFiftyHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = Math.floor(this._canBuyBlood * 0.5) + int(this.txt_addNum.text);
         this.updateProgress(50);
         this.updateContent(_loc2_);
      }
      
      private function addFullHandler(param1:MouseEvent) : void
      {
         this.updateProgress(100);
         this.updateContent(this._canBuyBlood);
      }
      
      private function addPercentTenHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = Math.floor(this._canBuyBlood * 0.1) + int(this.txt_addNum.text);
         this.updateProgress(10);
         this.updateContent(_loc2_);
      }
      
      private function updateProgress(param1:uint) : void
      {
         if(this._canBuyBlood == 0 && this._currentBlood < this._maxBlood)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.30"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this.slider.addProgress(param1,false);
      }
      
      private function checkCanAdd() : Boolean
      {
         if(this._canBuyBlood == 0 && this._currentBlood < this._maxBlood)
         {
            this.btn_add.enabled = false;
            this.btn_reduce.enabled = false;
            this.btn_ok.enabled = false;
            this.slider.mouseChildren = false;
            this.slider.filters = [FilterLib.enbaleFilter];
            this.txt_addNum.textColor = 16711680;
            this.txt_cost.textColor = 16711680;
            return false;
         }
         this.btn_add.enabled = true;
         this.btn_reduce.enabled = true;
         this.slider.mouseChildren = true;
         this.slider.filters = [];
         this.btn_ok.enabled = true;
         this.txt_addNum.textColor = 16777215;
         this.txt_cost.textColor = 16777215;
         return true;
      }
      
      private function updateProgressHandler(param1:Event) : void
      {
         this.updateContent(Math.floor(this._canBuyBlood * this.slider.progress));
      }
      
      private function changeBloodHandler(param1:Event) : void
      {
         var _loc2_:int = int(this.txt_addNum.text);
         this.updateContent(_loc2_);
      }
      
      public function setData(param1:Number, param2:Number, param3:Number, param4:int) : void
      {
         this._maxBlood = param2;
         this._buyPerBelly = param4;
         this._canBuyBlood = param2 - param1 > param3 ? param3 : param2 - param1;
         this._currentBlood = param1;
         this.txt_blood.text = this._currentBlood + "/" + this._maxBlood;
         this.updateContent(0);
         this.slider.setProgress(0,false);
      }
      
      private function addToMaxHandler(param1:MouseEvent) : void
      {
         this.updateContent(this._canBuyBlood);
      }
      
      private function reduceBloodHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.txt_addNum.text) - Math.floor(this._canBuyBlood / 100);
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         this.updateContent(_loc2_);
         this.slider.addProgress(-1,false);
      }
      
      private function addBloodHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.txt_addNum.text) + Math.floor(this._canBuyBlood / 100);
         this.updateContent(_loc2_);
         this.slider.addProgress(1,false);
      }
      
      private function updateContent(param1:int) : void
      {
         if(this._canBuyBlood < param1)
         {
            param1 = this._canBuyBlood;
         }
         this.checkCanAdd();
         this.txt_addNum.text = param1.toString();
         this.txt_blood.text = this._currentBlood + param1 + "/" + this._maxBlood;
         this.txt_cost.text = Math.ceil(param1 / this._buyPerBelly).toString();
      }
      
      private function clickCancelHandler(param1:MouseEvent) : void
      {
         close();
      }
      
      private function clickOkHandler(param1:MouseEvent) : void
      {
         if(this.txt_addNum.text == "")
         {
            return;
         }
         dispatchEvent(new DataEvent(CONFIRM_ADD,false,false,this.txt_addNum.text));
      }
   }
}

import flash.events.MouseEvent;
import game.manager.UIManager;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;

class BloodSlot extends UISprite
{
   
   private var lbl:Label;
   
   private var icon:UISkin;
   
   private var desc:Label;
   
   private var overbg:UISkin;
   
   public function BloodSlot(param1:Array)
   {
      super();
      buttonMode = true;
      this.lbl = new Label(param1[0],TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
      this.lbl.mouseEnabled = false;
      this.lbl.autoSize = "center";
      this.lbl.x = 0;
      this.lbl.width = 60;
      addChild(this.lbl);
      var _loc2_:UISkin = UIManager.getUISkin("formation_bg");
      _loc2_.setSize(50,50);
      _loc2_.x = 4;
      _loc2_.y = 20;
      addChild(_loc2_);
      this.icon = UIManager.getUISkin(param1[1]);
      this.icon.x = 6;
      this.icon.y = 22;
      addChild(this.icon);
      this.overbg = UIManager.getUISkin("focus_general");
      this.overbg.setSize(50,50);
      this.overbg.x = 4;
      this.overbg.y = 20;
      this.desc = new Label(param1[2],TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
      this.desc.autoSize = "center";
      this.desc.mouseEnabled = false;
      this.desc.x = 0;
      this.desc.y = 74;
      this.desc.width = 60;
      addChild(this.desc);
      addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
   }
   
   private function rollOverHandler(param1:MouseEvent) : void
   {
      this.overbg.parent || addChild(this.overbg);
   }
   
   private function rollOutHandler(param1:MouseEvent) : void
   {
      this.overbg.parent && removeChild(this.overbg);
   }
}
