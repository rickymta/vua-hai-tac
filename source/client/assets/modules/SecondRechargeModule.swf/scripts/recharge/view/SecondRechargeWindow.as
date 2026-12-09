package recharge.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import recharge.mediator.SecondRechargeMediator;
   import util.Globalization;
   
   public class SecondRechargeWindow extends PopUpWindow
   {
      
      public var receivebtn:Button;
      
      public var prizes:Array = [];
      
      public var prizesNum:Array = [];
      
      public var payNum:int;
      
      private var _maxPayNum:int;
      
      public function SecondRechargeWindow()
      {
         var _loc7_:UISkin = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Slot = null;
         var _loc12_:SlotTemplete = null;
         super(524,363,UIManager.getUISkin("win_guide"));
         closeBtn.name = "closeBtn";
         setTitleImageData(AssetManager.getImgData("secondRechargeModuleTitle"),-40);
         var _loc1_:UISkin = UIManager.getUISkin("secondRechargeModuleBg");
         _loc1_.x = -106 + 45;
         _loc1_.y = -70;
         pane.addChild(_loc1_);
         var _loc2_:int = int(XmlManager.secondRechargeXML.children()[0].attribute("charge"));
         this._maxPayNum = _loc2_;
         if(_loc2_ == 1)
         {
            _loc1_ = UIManager.getUISkin("secondRechargeModuleTxt");
            _loc1_.x = 205;
            _loc1_.y = 2;
            pane.addChild(_loc1_);
         }
         else
         {
            _loc1_ = UIManager.getUISkin("secondRechargeModuleNullBg");
            _loc1_.x = 205;
            _loc1_.y = 2;
            pane.addChild(_loc1_);
            _loc8_ = String(_loc2_);
            _loc9_ = 0;
            while(_loc9_ < _loc8_.length)
            {
               _loc10_ = _loc8_.charAt(_loc9_);
               if(_loc10_ != "")
               {
                  _loc7_ = UIManager.getUISkin("secondRechargeModule" + int(_loc10_));
                  _loc7_.x = _loc1_.x + 45 + _loc9_ * 12;
                  _loc7_.y = _loc1_.y + 82;
                  pane.addChild(_loc7_);
               }
               _loc9_++;
            }
         }
         var _loc3_:Button = new Button("",null,139,UIManager.getMultiUISkin("promptlyCharge"));
         _loc3_.x = 292;
         _loc3_.y = 178;
         pane.addChild(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.clickHandler);
         var _loc4_:Label = new Label("",TextFormatLib.format_0xFFF000_12px);
         _loc4_.text = XmlManager.secondRechargeXML.children()[0].attribute("timeInfo");
         _loc4_.x = 110;
         _loc4_.y = 300;
         pane.addChild(_loc4_);
         this.initArr();
         var _loc5_:int = int(this.prizes.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc11_ = new Slot();
            _loc12_ = new SlotTemplete();
            _loc12_.tempID = this.prizes[_loc6_];
            _loc11_.setItem(_loc12_,false,false,false,false);
            if(this.prizesNum[_loc6_] != 0)
            {
               _loc11_._itemNum_txt.text = this.prizesNum[_loc6_];
            }
            pane.addChild(_loc11_);
            _loc11_.x = 365 - _loc6_ * 50;
            _loc11_.y = 240;
            _loc6_++;
         }
         this.receivebtn = new Button(Globalization.getString("charge.2"),TextFormatLib.format_0xFFB932_12px,78);
         this.receivebtn.x = 415;
         this.receivebtn.y = 248;
         this.receivebtn.enabled = false;
         pane.addChild(this.receivebtn);
         AppFacade.instance.registerMediator(new SecondRechargeMediator(this));
      }
      
      public function addPayNum() : void
      {
         var _loc1_:UISkin = null;
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:UISkin = null;
         var _loc7_:int = 0;
         var _loc8_:UISkin = null;
         var _loc9_:String = null;
         var _loc10_:UISkin = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         if(this._maxPayNum != 1)
         {
            if(this.payNum > this._maxPayNum)
            {
               this.payNum = this._maxPayNum;
            }
            _loc1_ = UIManager.getUISkin("secondPayTxt");
            _loc1_.y = 82 + 65 - 5;
            pane.addChild(_loc1_);
            _loc2_ = String(this.payNum);
            _loc3_ = _loc2_.length;
            _loc4_ = 100;
            _loc5_ = 155;
            if(_loc3_ == 1)
            {
               _loc4_ = 139;
            }
            else if(_loc3_ == 2)
            {
               _loc4_ = 125;
            }
            else if(_loc3_ == 3)
            {
               _loc4_ = 120;
            }
            else
            {
               _loc4_ = 110;
               _loc5_ = 155;
            }
            _loc1_.x = 205 + 45 + 45;
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               _loc12_ = _loc2_.charAt(_loc7_);
               if(_loc12_ != "")
               {
                  _loc6_ = UIManager.getUISkin("secondPay" + int(_loc12_));
                  _loc6_.x = 205 + 45 + _loc7_ * 9 + _loc4_ + 17;
                  _loc6_.y = 2 + 82 + 65;
                  pane.addChild(_loc6_);
               }
               _loc7_++;
            }
            _loc8_ = UIManager.getUISkin("secondPayXie");
            _loc8_.x = 205 + 45 + 145 + 3 + 17;
            _loc8_.y = 2 + 82 + 65;
            pane.addChild(_loc8_);
            _loc9_ = String(this._maxPayNum);
            _loc11_ = 0;
            while(_loc11_ < _loc9_.length)
            {
               _loc13_ = _loc9_.charAt(_loc11_);
               if(_loc13_ != "")
               {
                  _loc10_ = UIManager.getUISkin("secondPay" + int(_loc13_));
                  _loc10_.x = 205 + 45 + _loc11_ * 9 + _loc5_ + 17;
                  _loc10_.y = 2 + 82 + 65;
                  pane.addChild(_loc10_);
               }
               _loc11_++;
            }
         }
      }
      
      private function initArr() : void
      {
         var _loc1_:String = XmlManager.secondRechargeXML.children()[0].attribute("reward");
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_[_loc4_] = _loc2_[_loc4_].split("|");
            _loc4_++;
         }
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            this.prizes[_loc5_] = int(_loc3_[_loc5_][0]);
            this.prizesNum[_loc5_] = int(_loc3_[_loc5_][1]);
            _loc5_++;
         }
         this.prizes.reverse();
         this.prizesNum.reverse();
      }
      
      private function okHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      override public function dispose() : void
      {
         this.prizes = null;
         AppFacade.instance.removeMediator(SecondRechargeMediator.NAME);
         super.dispose();
      }
   }
}

