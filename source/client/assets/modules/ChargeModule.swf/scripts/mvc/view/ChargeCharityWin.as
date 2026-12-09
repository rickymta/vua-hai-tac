package mvc.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.gift.CharityData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.slot.PrizeSlot;
   import mmo.ui.control.window.PopUpWindow;
   import mvc.mediator.CharityMediator;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChargeCharityWin extends PopUpWindow
   {
      
      private var typeBox:UIBox;
      
      public var prizeBox:UIBox;
      
      private var txt_dt:Label;
      
      private var txt_desc:Label;
      
      private var proBar:ProgressBar;
      
      private var probg:UISkin;
      
      private var btn_goCharge:Button;
      
      private var pack_value_mc:UISkin;
      
      private var txt_pro_value:Label;
      
      private var selectedPackID:int;
      
      public function ChargeCharityWin()
      {
         super(865,374);
         setTitleImageData(AssetManager.getImgData("charityTitle"),-20);
         pane.x = 6;
         pane.y = 27;
         var _loc1_:UISkin = UIManager.getUISkin("charity_bg");
         pane.addChild(_loc1_);
         this.typeBox = new UIBox();
         this.typeBox.x = 12;
         this.typeBox.y = 11;
         this.typeBox.type = UIBox.STYLE_LINE;
         this.typeBox.lineMaxChildrenNumber = 8;
         this.typeBox.rowSpace = 1;
         this.typeBox.leftSpace = 0;
         this.typeBox.topSpace = 0;
         pane.addChild(this.typeBox);
         _loc1_ = UIManager.getUISkin("text_bg_13");
         _loc1_.x = 120;
         _loc1_.y = 167;
         _loc1_.setSize(616,77);
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("title_bg");
         _loc1_.width = 115;
         _loc1_.x = 370;
         _loc1_.y = 156;
         pane.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("vipSalary.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 378;
         _loc2_.y = 158;
         _loc2_.width = 94;
         pane.addChild(_loc2_);
         this.prizeBox = new UIBox();
         this.prizeBox.x = 132;
         this.prizeBox.y = 188;
         this.prizeBox.rowSpace = 20;
         this.prizeBox.leftSpace = 0;
         this.prizeBox.topSpace = 0;
         this.prizeBox.lineMaxChildrenNumber = 8;
         pane.addChild(this.prizeBox);
         _loc1_ = UIManager.getUISkin("charity_time");
         _loc1_.x = 32;
         _loc1_.y = 266;
         pane.addChild(_loc1_);
         this.txt_dt = new Label("",TextFormatLib.format_0xfcff00_18px,[FilterLib.glow_0x272727]);
         this.txt_dt.autoSize = "center";
         this.txt_dt.x = 120;
         this.txt_dt.y = 263;
         this.txt_dt.width = 40;
         pane.addChild(this.txt_dt);
         this.txt_desc = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_desc.x = 32;
         this.txt_desc.y = 284;
         pane.addChild(this.txt_desc);
         this.probg = UIManager.getUISkin("pro_achieve_bg2");
         this.probg.width = 548;
         this.probg.x = 8;
         this.probg.y = 300;
         pane.addChild(this.probg);
         this.proBar = new ProgressBar(UIManager.getUISkin("pro_yellow2"),null,526);
         this.proBar.updateProgressByVal(0,0);
         this.proBar.x = 19;
         this.proBar.y = 311;
         pane.addChild(this.proBar);
         this.txt_pro_value = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_pro_value.autoSize = "center";
         this.txt_pro_value.x = 20;
         this.txt_pro_value.y = 310;
         this.txt_pro_value.width = 520;
         pane.addChild(this.txt_pro_value);
         this.btn_goCharge = new Button("",null,182,UIManager.getMultiUISkin("btn_goto_charge"));
         this.btn_goCharge.x = 618;
         this.btn_goCharge.y = 278;
         pane.addChild(this.btn_goCharge);
         this.btn_goCharge.addEventListener(MouseEvent.CLICK,this.gotoChargeHandler);
         AppFacade.instance.registerMediator(new CharityMediator(this));
      }
      
      private function gotoChargeHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      private function changePrizeList(param1:int, param2:int) : void
      {
         var _loc7_:PrizeSlot = null;
         clearAllChild(this.prizeBox);
         this.pack_value_mc && this.pack_value_mc.parent && pane.removeChild(this.pack_value_mc);
         var _loc3_:Array = OnLineRewardManager.getRewardShowInfos(param1);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = new PrizeSlot();
            _loc7_.setDataByObject(_loc3_[_loc6_],true);
            this.prizeBox.addChild(_loc7_);
            _loc6_++;
         }
         this.pack_value_mc = UIManager.getUISkin("charityValue_" + param2);
         this.pack_value_mc.x = 693;
         this.pack_value_mc.y = 153;
         pane.addChild(this.pack_value_mc);
      }
      
      public function updateGiftPackState(param1:int) : void
      {
         var _loc2_:GiftPackMC = GiftPackMC(this.typeBox.getChildByName(param1.toString()));
         _loc2_ && _loc2_.updateState(GiftPackMC.RECIEVED);
      }
      
      public function setData(param1:CharityData) : void
      {
         var _loc6_:int = 0;
         var _loc7_:GiftPackMC = null;
         var _loc8_:int = 0;
         var _loc2_:Array = this.getStep(param1.gold_record);
         this.txt_dt.text = param1.leftDay.toString();
         clearAllChild(this.typeBox);
         if(param1.gold_record >= _loc2_[0])
         {
            this.proBar.updateProgressByVal(_loc2_[0],_loc2_[0],true);
            this.txt_desc.htmlText = Globalization.getString("chargeFeedBack.4");
         }
         else
         {
            this.txt_desc.htmlText = StringUtil.substitute(Globalization.getString("chargeFeedBack.2"),_loc2_[0] - param1.gold_record,_loc2_[1]);
            this.proBar.updateProgressByVal(param1.gold_record,_loc2_[0],true);
         }
         this.txt_pro_value.text = param1.gold_record + "/" + _loc2_[0];
         var _loc3_:XML = XmlManager.getXml("charging_reward").children()[0];
         var _loc4_:int = _loc3_.attributes().length();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc5_ + 1;
            if(_loc3_.attribute("chargGold_" + _loc6_).length() == 0)
            {
               break;
            }
            _loc7_ = new GiftPackMC();
            if(_loc6_ < _loc2_[2] || _loc2_[0] <= param1.gold_record)
            {
               _loc8_ = GiftPackMC.CANRECIEVE;
               _loc8_ = param1.prize_id.charAt(_loc5_) == "1" ? GiftPackMC.RECIEVED : _loc8_;
            }
            else
            {
               _loc8_ = GiftPackMC.NOTCANRECEIVE;
            }
            _loc7_.setData(_loc6_,_loc3_.attribute("chargGold_" + _loc6_),_loc8_);
            _loc7_.addEventListener(MouseEvent.CLICK,this.clickGiftPackHandler);
            _loc5_ == 0 && _loc7_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            this.typeBox.addChild(_loc7_);
            _loc5_++;
         }
         this.recievedAllPack(param1.prize_id);
      }
      
      public function recievedAllPack(param1:String) : void
      {
         if(param1.length == 8 && param1.indexOf("0") == -1)
         {
            this.txt_desc.htmlText = Globalization.getString("chargeFeedBack.3");
         }
      }
      
      private function clickGiftPackHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:GiftPackMC = this.typeBox.getChildByName(this.selectedPackID.toString()) as GiftPackMC;
         _loc2_ && _loc2_.hideMC();
         this.selectedPackID = GiftPackMC(param1.currentTarget).packID;
         if(param1.target.name == "btn_recieve")
         {
            dispatchEvent(new DataEvent(DataEvent.DATA,false,false,this.selectedPackID.toString()));
         }
         var _loc3_:XML = XmlManager.getXml("charging_reward").children()[0];
         this.changePrizeList(_loc3_.attribute("prize_" + this.selectedPackID),this.selectedPackID);
         GiftPackMC(param1.currentTarget).showMC();
      }
      
      private function getStep(param1:int) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:XML = XmlManager.getXml("charging_reward").children()[0];
         var _loc3_:int = _loc2_.attributes().length();
         _loc4_ = 1;
         _loc4_ = 1;
         while(_loc4_ <= _loc3_)
         {
            if(_loc2_.attribute("chargGold_" + _loc4_).length() == 0)
            {
               _loc4_--;
               break;
            }
            if(param1 < _loc2_.attribute("chargGold_" + _loc4_))
            {
               break;
            }
            _loc4_++;
         }
         return [_loc2_.attribute("chargGold_" + _loc4_),_loc2_.attribute("gaugeValue_" + _loc4_),_loc4_];
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CharityMediator.NAME);
      }
   }
}

