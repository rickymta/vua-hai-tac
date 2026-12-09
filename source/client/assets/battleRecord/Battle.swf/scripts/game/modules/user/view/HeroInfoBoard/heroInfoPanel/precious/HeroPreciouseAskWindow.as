package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_GoodWill;
   import game.manager.UIManager;
   import game.modules.user.mediator.HeroPreciousPannelMediator;
   import game.modules.user.model.RequestSendGiftADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.GpButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public final class HeroPreciouseAskWindow extends PopUpWindow
   {
      
      public static const NAME:String = "HeroPreciouseAskWindow";
      
      private var underSkin:UISkin;
      
      public var skillSlot:Slot;
      
      public var skillName:Label;
      
      public var splitLine1:UISkin;
      
      public var goldLabel:Label;
      
      public var normalRadioBtnLine1:GpButton;
      
      public var normalLabelLine1:Label;
      
      public var txtBg1:UISkin;
      
      public var normalRadioBtnLine2:GpButton;
      
      public var line1PresentIconLine2:UISkin;
      
      public var normalLabelLine2:Label;
      
      public var txtBg2:UISkin;
      
      public var normalRadioBtnLine3:GpButton;
      
      public var line1PresentIconLine3:UISkin;
      
      public var normalLabelLine3:Label;
      
      public var txtBg3:UISkin;
      
      public var normalRadioBtnLine4:GpButton;
      
      public var line1PresentIconLine4:UISkin;
      
      public var normalLabelLine4:Label;
      
      public var txtBg4:UISkin;
      
      public var zengSongLabel:Label;
      
      public var zengSongValue:TextInput;
      
      public var minus:Button;
      
      public var plus:Button;
      
      public var addValueLabel:Label;
      
      public var addValue:Label;
      
      public var moneyAddValue:Label;
      
      public var addValueIcon:UISkin;
      
      public var addValueIcon1:UISkin;
      
      public var ok:Button;
      
      public var cancle:Button;
      
      public var numSkin:UISkin;
      
      private var goldCost:uint = 0;
      
      private var giftBoxPercent:Number = 0;
      
      private var _adt:RequestSendGiftADT;
      
      private var sendNum:uint = 1;
      
      private var singleGiftAddFinalValue:int;
      
      private var totalGiftAdd:int;
      
      public function HeroPreciouseAskWindow()
      {
         super(283,335);
         this.addUI();
         this.setTitleImageData(UIManager.getUISkin("sendGiftToHero").bitmapData);
      }
      
      private function addUI() : void
      {
         this.underSkin = UIManager.getUISkin("group_bg");
         this.underSkin.x = 13;
         this.underSkin.y = 37;
         this.underSkin.width = 256;
         this.underSkin.height = 266;
         this.addChild(this.underSkin);
         this.txtBg1 = UIManager.getUISkin("text_bg_2");
         this.txtBg1.x = 35;
         this.txtBg1.y = 113;
         this.txtBg1.height = 28;
         this.txtBg1.width = 208;
         this.txtBg2 = UIManager.getUISkin("text_bg_2");
         this.txtBg2.x = 35;
         this.txtBg2.y = 145;
         this.txtBg2.height = 28;
         this.txtBg2.width = 208;
         this.txtBg3 = UIManager.getUISkin("text_bg_2");
         this.txtBg3.x = 35;
         this.txtBg3.y = 177;
         this.txtBg3.height = 28;
         this.txtBg3.width = 208;
         this.txtBg4 = UIManager.getUISkin("text_bg_2");
         this.txtBg4.x = 35;
         this.txtBg4.y = 209;
         this.txtBg4.height = 28;
         this.txtBg4.width = 208;
         this.addChild(this.txtBg4);
         this.addChild(this.txtBg3);
         this.addChild(this.txtBg2);
         this.addChild(this.txtBg1);
         this.skillSlot = new Slot();
         this.skillSlot.x = 72;
         this.skillSlot.y = 53;
         this.addChild(this.skillSlot);
         this.skillName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.skillName.x = 141;
         this.skillName.y = 69;
         this.addChild(this.skillName);
         this.normalRadioBtnLine1 = new GpButton(UIManager.getMultiUISkin("btn_radio2"),"HeroPreciouseAskWindow",true);
         this.normalRadioBtnLine1.x = 61;
         this.normalRadioBtnLine1.y = 118;
         this.normalRadioBtnLine1.width = 50;
         this.normalRadioBtnLine1.height = 100;
         this.addChild(this.normalRadioBtnLine1);
         this.normalLabelLine1 = new Label(Globalization.getString("hero.31"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.normalLabelLine1.x = 86;
         this.normalLabelLine1.y = 118;
         this.addChild(this.normalLabelLine1);
         this.normalRadioBtnLine2 = new GpButton(UIManager.getMultiUISkin("btn_radio2"),"HeroPreciouseAskWindow",true);
         this.normalRadioBtnLine2.x = 61;
         this.normalRadioBtnLine2.y = 150;
         this.normalRadioBtnLine2.width = 50;
         this.normalRadioBtnLine2.height = 100;
         this.addChild(this.normalRadioBtnLine2);
         this.line1PresentIconLine2 = UIManager.getUISkin("hero_red_bag");
         this.line1PresentIconLine2.x = 89;
         this.line1PresentIconLine2.y = 146;
         this.line1PresentIconLine2.width = 19;
         this.line1PresentIconLine2.height = 24;
         this.addChild(this.line1PresentIconLine2);
         this.normalLabelLine2 = new Label("2" + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "120%)",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.normalLabelLine2.x = 115;
         this.normalLabelLine2.y = 147;
         this.addChild(this.normalLabelLine2);
         this.normalRadioBtnLine3 = new GpButton(UIManager.getMultiUISkin("btn_radio2"),"HeroPreciouseAskWindow",true);
         this.normalRadioBtnLine3.x = 61;
         this.normalRadioBtnLine3.y = 183;
         this.normalRadioBtnLine3.width = 50;
         this.normalRadioBtnLine3.height = 100;
         this.addChild(this.normalRadioBtnLine3);
         this.line1PresentIconLine3 = UIManager.getUISkin("hero_none_bag");
         this.line1PresentIconLine3.x = 89;
         this.line1PresentIconLine3.y = 179;
         this.line1PresentIconLine3.width = 19;
         this.line1PresentIconLine3.height = 24;
         this.addChild(this.line1PresentIconLine3);
         this.normalLabelLine3 = new Label("5" + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "150%)",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.normalLabelLine3.x = 115;
         this.normalLabelLine3.y = 181;
         this.addChild(this.normalLabelLine3);
         this.normalRadioBtnLine4 = new GpButton(UIManager.getMultiUISkin("btn_radio2"),"HeroPreciouseAskWindow",true);
         this.normalRadioBtnLine4.x = 61;
         this.normalRadioBtnLine4.y = 214;
         this.normalRadioBtnLine4.width = 50;
         this.normalRadioBtnLine4.height = 100;
         this.addChild(this.normalRadioBtnLine4);
         this.line1PresentIconLine4 = UIManager.getUISkin("hero_yellow_bag");
         this.line1PresentIconLine4.x = 89;
         this.line1PresentIconLine4.y = 211;
         this.line1PresentIconLine4.width = 19;
         this.line1PresentIconLine4.height = 24;
         this.addChild(this.line1PresentIconLine4);
         this.normalLabelLine4 = new Label("10" + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "200%)",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.normalLabelLine4.x = 116;
         this.normalLabelLine4.y = 212;
         this.addChild(this.normalLabelLine4);
         this.zengSongLabel = new Label(Globalization.getString("hero.28"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.zengSongLabel.x = 55;
         this.zengSongLabel.y = 247;
         this.addChild(this.zengSongLabel);
         this.numSkin = UIManager.getUISkin("text_bg_11");
         this.numSkin.x = 94;
         this.numSkin.y = 246;
         this.numSkin.width = 50;
         this.addChild(this.numSkin);
         this.zengSongValue = new TextInput("1",50,TextFormatLib.format_0xFFB932_12px,20);
         this.zengSongValue.x = 94;
         this.zengSongValue.y = 247;
         this.addChild(this.zengSongValue);
         this.zengSongValue.restrict = "0-9";
         this.minus = new Button("",null,120,UIManager.getMultiUISkin("minus"));
         this.minus.x = 158;
         this.minus.y = 246;
         this.minus.width = 50;
         this.minus.height = 100;
         this.addChild(this.minus);
         this.plus = new Button("",null,120,UIManager.getMultiUISkin("plus"));
         this.plus.x = 186;
         this.plus.y = 246;
         this.plus.width = 50;
         this.plus.height = 100;
         this.addChild(this.plus);
         this.addValueLabel = new Label(Globalization.getString("hero.29"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addValueLabel.x = 23;
         this.addValueLabel.y = 275;
         this.addChild(this.addValueLabel);
         this.addValueIcon = UIManager.getUISkin("text_bg_11");
         this.addValueIcon.x = 98;
         this.addValueIcon.y = 274;
         this.addValueIcon.width = 155;
         this.addChild(this.addValueIcon);
         this.addValueIcon1 = UIManager.getUISkin("hero_heart_preciouse");
         this.addValueIcon1.x = 100;
         this.addValueIcon1.y = 274;
         this.addChild(this.addValueIcon1);
         this.addValue = new Label("1",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addValue.x = 124;
         this.addValue.y = 275;
         this.addChild(this.addValue);
         this.addValue.htmlText = HTMLForTextField.getFontTag("99",16777215,12) + HTMLForTextField.getFontTag(" +10",65280,12);
         this.ok = new Button(Globalization.getString("Globalization.37"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.ok.x = 63;
         this.ok.y = 306;
         this.ok.width = 80;
         this.ok.height = 25;
         this.addChild(this.ok);
         this.cancle = new Button(Globalization.getString("Globalization.38"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.cancle.x = 156;
         this.cancle.y = 306;
         this.cancle.width = 80;
         this.cancle.height = 25;
         this.addChild(this.cancle);
      }
      
      override public function show(param1:Object) : void
      {
         this._adt = param1 as RequestSendGiftADT;
         if(this._adt)
         {
            this.skillSlot.setItem(this.getSlotItem(this._adt.item),false,false,false,false);
            this.skillName.text = this._adt.item.name;
         }
         this.sendNum = this._adt.item.item_num;
         this.refreshSinglePreciouseValue();
         this.normalRadioBtnLine1.isCheck = true;
         this.normalRadioBtnLine1.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine1TurnOn);
         this.normalRadioBtnLine2.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine2TurnOn);
         this.normalRadioBtnLine3.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine3TurnOn);
         this.normalRadioBtnLine4.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine4TurnOn);
         this.minus.addEventListener(MouseEvent.CLICK,this.onMinusClick);
         this.plus.addEventListener(MouseEvent.CLICK,this.onPlusClick);
         this.ok.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.cancle.addEventListener(MouseEvent.CLICK,this.onCancleClick);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._adt.hid);
         if(Boolean(_loc2_) && _loc2_.isRole)
         {
            this.addValueLabel.text = "  " + Globalization.getString("hero.117");
         }
         else
         {
            this.addValueLabel.text = Globalization.getString("hero.29");
         }
         this.zengSongValue.maxChars = this._adt.item.item_num.toString().length;
         var _loc3_:uint = 0;
         if(this._adt)
         {
            _loc3_ = this._adt.goodLevel;
         }
         switch(_loc3_)
         {
            case 1:
               this.normalRadioBtnLine1.isCheck = true;
               break;
            case 2:
               this.normalRadioBtnLine2.isCheck = true;
               break;
            case 3:
               this.normalRadioBtnLine3.isCheck = true;
               break;
            case 4:
               this.normalRadioBtnLine4.isCheck = true;
               break;
            default:
               this.normalRadioBtnLine1.isCheck = true;
         }
         this.zengSongValue.addEventListener(Event.CHANGE,this.onTxtInput);
      }
      
      private function refershGoldLevelData() : void
      {
         var _loc1_:uint = 0;
         if(this._adt)
         {
            _loc1_ = this._adt.goodLevel;
         }
         switch(_loc1_)
         {
            case 1:
               this.giftBoxPercent = 0;
               this.goldCost = 0;
               this.normalRadioBtnLine1.isCheck = true;
               break;
            case 2:
               this.giftBoxPercent = 1500;
               this.goldCost = 1;
               break;
            case 3:
               this.giftBoxPercent = 3500;
               this.goldCost = 3;
               break;
            case 4:
               this.giftBoxPercent = 5000;
               this.goldCost = 5;
               break;
            default:
               _loc1_ = 0;
               this.giftBoxPercent = 0;
               this.goldCost = 0;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this.zengSongValue)
         {
            this.zengSongValue.removeEventListener(Event.CHANGE,this.onTxtInput);
         }
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:String = this.zengSongValue.text;
         if(_loc2_.charAt(0) == "0")
         {
            this.zengSongValue.text = "1";
         }
         if(Boolean(this._adt) && int(_loc2_) > this._adt.itemNum)
         {
            this.zengSongValue.text = "1";
         }
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:String = this.zengSongValue.text;
         if(_loc2_.charAt(0) == "0")
         {
            this.zengSongValue.text = "1";
         }
         if(Boolean(this._adt) && int(_loc2_) > this._adt.itemNum)
         {
            this.zengSongValue.text = "1";
         }
      }
      
      protected function onTxtInput(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:String = this.zengSongValue.text;
         if(_loc2_ == "" || _loc2_.charAt(0) == "0" || Boolean(this._adt) && Boolean(int(_loc2_) > this._adt.itemNum))
         {
            if(Boolean(this._adt) && int(_loc2_) > this._adt.itemNum)
            {
               this.zengSongValue.text = this._adt.itemNum.toString();
               this.sendNum = this._adt.itemNum;
            }
            else
            {
               this.zengSongValue.text = "1";
               this.sendNum = 1;
            }
         }
         else
         {
            this.sendNum = uint(_loc2_);
         }
         this.refreshSinglePreciouseValue();
      }
      
      protected function onCancleClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.close();
         this._adt = null;
      }
      
      protected function onOkClick(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:String = null;
         var _loc6_:RequestSendGiftADT = null;
         var _loc2_:uint = uint(this.totalGiftAdd);
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._adt.hid);
         if(_loc3_)
         {
            _loc4_ = _loc3_.isOverMaxPreciouseLevel(_loc2_);
            if(_loc4_)
            {
               _loc5_ = "";
               if(_loc3_.isRole)
               {
                  _loc5_ += Globalization.getString("hero.107");
               }
               else
               {
                  _loc5_ += Globalization.getString("hero.106");
               }
               if(_loc3_.isMaxPreciouseLevel())
               {
                  _loc5_ += Globalization.getString("hero.105");
               }
               else
               {
                  _loc5_ += Globalization.getString("hero.119");
               }
               if(_loc3_.isRole)
               {
                  _loc5_ += Globalization.getString("hero.126");
               }
               else
               {
                  _loc5_ += Globalization.getString("hero.123");
               }
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.red_12px
               });
            }
            else if(_loc3_.isPreciousLevelOverMax)
            {
               if(!_loc3_.isRole)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.149"),
                     "textFormat":TextFormatLib.red_14px
                  });
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.150"),
                     "textFormat":TextFormatLib.red_14px
                  });
               }
            }
            else
            {
               _loc6_ = new RequestSendGiftADT();
               if(this.goldCost * this.sendNum <= MainData.getInstance().userData.gold_num)
               {
                  _loc6_.hid = _loc3_.hid;
                  _loc6_.gold = this.goldCost * this.sendNum;
                  _loc6_.goodWillValue = this.totalGiftAdd;
                  _loc6_.gid = this._adt.gid;
                  _loc6_.item = this._adt.item;
                  _loc6_.itemNum = this.sendNum;
                  _loc6_.itemid = this._adt.itemid;
                  AppFacade.instance.sendNotification(NoticeConst.REQUEST_ADD_GOOD_WILL_BY_ITEM,_loc6_);
                  this.close();
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.109"),
                     "textFormat":TextFormatLib.red_12px
                  });
               }
            }
         }
      }
      
      protected function checkButtonEnable() : void
      {
         if(this.sendNum == this._adt.item.item_num)
         {
            this.plus.enabled = false;
            this.minus.enabled = true;
         }
         else
         {
            this.plus.enabled = true;
         }
         if(this.sendNum <= 1)
         {
            this.plus.enabled = true;
            this.minus.enabled = false;
         }
         else
         {
            this.minus.enabled = true;
         }
         if(this._adt.item.item_num == 1)
         {
            this.plus.enabled = false;
            this.minus.enabled = false;
         }
      }
      
      protected function onPlusClick(param1:MouseEvent) : void
      {
         if(this.sendNum <= this._adt.item.item_num)
         {
            ++this.sendNum;
         }
         if(this.sendNum == this._adt.item.item_num)
         {
            this.plus.enabled = false;
         }
         if(this.minus.enabled == false)
         {
            this.minus.enabled = true;
         }
         this.refreshSinglePreciouseValue();
      }
      
      protected function onMinusClick(param1:MouseEvent) : void
      {
         if(this.sendNum > 1)
         {
            --this.sendNum;
            if(this.sendNum == 1)
            {
               this.minus.enabled = false;
            }
         }
         if(this.plus.enabled == false)
         {
            this.plus.enabled = true;
         }
         this.refreshSinglePreciouseValue();
      }
      
      private function refreshSinglePreciouseValue() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this.checkButtonEnable();
         this.zengSongValue.text = this.sendNum.toString();
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._adt.hid);
         if(_loc1_)
         {
            _loc2_ = (this._adt.item.template as Template_GoodWill).gift_type;
            _loc3_ = (this._adt.item.template as Template_GoodWill).haogan_baseValue;
            _loc4_ = 0;
            if(_loc1_.preciousType == _loc2_)
            {
               _loc4_ = _loc1_.preciousPercent;
            }
            else if(_loc1_.unPreciousType == _loc2_)
            {
               _loc4_ = _loc1_.unPreciousPercent;
            }
            this.singleGiftAddFinalValue = Math.floor(_loc3_ * (10000 + this.giftBoxPercent) * (10000 + _loc4_) * this.sendNum / 100000000);
            _loc5_ = _loc3_ * this.sendNum;
            _loc6_ = this.singleGiftAddFinalValue - _loc5_;
            if(_loc6_ > 0)
            {
               this.addValue.htmlText = HTMLForTextField.getFontTag(_loc5_.toString(),16777215,12) + " + " + HTMLForTextField.getFontTag(_loc6_.toString(),65280,12);
            }
            else if(_loc6_ < 0)
            {
               this.addValue.htmlText = HTMLForTextField.getFontTag(_loc5_.toString(),16777215,12) + " " + HTMLForTextField.getFontTag(_loc6_.toString(),16711680,12);
            }
            else
            {
               this.addValue.htmlText = HTMLForTextField.getFontTag(_loc5_.toString(),16777215,12);
            }
            this.totalGiftAdd = _loc5_ + _loc6_;
            if(_loc1_.isRole)
            {
               this.normalLabelLine4.text = 5 * this.sendNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "150%)";
               this.normalLabelLine3.text = 3 * this.sendNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "135%)";
               this.normalLabelLine2.text = 1 * this.sendNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "115%)";
            }
            else
            {
               this.normalLabelLine4.text = 5 * this.sendNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "150%)";
               this.normalLabelLine3.text = 3 * this.sendNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "135%)";
               this.normalLabelLine2.text = 1 * this.sendNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "115%)";
            }
         }
      }
      
      protected function onRadioBtnLine1TurnOn(param1:Event) : void
      {
         this.giftBoxPercent = 0;
         this.goldCost = 0;
         this.refreshSinglePreciouseValue();
         AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshSendGiftGoldLevel,1);
      }
      
      protected function onRadioBtnLine2TurnOn(param1:Event) : void
      {
         this.giftBoxPercent = 1500;
         this.goldCost = 1;
         this.refreshSinglePreciouseValue();
         AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshSendGiftGoldLevel,2);
      }
      
      protected function onRadioBtnLine3TurnOn(param1:Event) : void
      {
         this.giftBoxPercent = 3500;
         this.goldCost = 3;
         this.refreshSinglePreciouseValue();
         AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshSendGiftGoldLevel,3);
      }
      
      protected function onRadioBtnLine4TurnOn(param1:Event) : void
      {
         this.giftBoxPercent = 5000;
         this.goldCost = 5;
         this.refreshSinglePreciouseValue();
         AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousPannelRefreshSendGiftGoldLevel,4);
      }
      
      private function getSlotItem(param1:Item) : SlotItem
      {
         var _loc2_:SlotItem = new SlotItem();
         if(param1 == null)
         {
            return _loc2_;
         }
         _loc2_.num = param1.item_num;
         _loc2_.item = param1;
         return _loc2_;
      }
      
      public function get adt() : RequestSendGiftADT
      {
         return this._adt;
      }
   }
}

