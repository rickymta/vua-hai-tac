package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.modules.user.mediator.HeroPreciousPannelMediator;
   import game.modules.user.model.RequestSendAllGiftADT;
   import game.modules.user.model.RequestSendGiftADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.GpButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class SendAllGiftAskWindow extends PopUpWindow
   {
      
      public static const NAME:String = "SendAllGiftAskWindow";
      
      private var underSkin:UISkin;
      
      public var info1:Label;
      
      public var info2:Label;
      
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
      
      public var zengSongValue:Label;
      
      public var addValueLabel:Label;
      
      public var addValue:Label;
      
      public var moneyAddValue:Label;
      
      public var addValueIcon:UISkin;
      
      public var addValueIcon1:UISkin;
      
      public var ok:Button;
      
      public var cancle:Button;
      
      public var justSendLikeItem:CheckBox;
      
      public var numSkin:UISkin;
      
      private var goldCost:uint = 0;
      
      private var selectedJustSendLikeItem:Boolean;
      
      private var giftBoxPercent:Number = 0;
      
      private var _adt:RequestSendAllGiftADT;
      
      private var giftAddFinalValue:uint;
      
      private var totalGiftAdd:uint;
      
      public function SendAllGiftAskWindow()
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
         this.info1 = new Label(Globalization.getString("user.95"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.info1.x = 72 - 30;
         this.info1.y = 53;
         this.addChild(this.info1);
         this.info2 = new Label(Globalization.getString("user.96"),TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.info2.x = 100 - 15;
         this.info2.y = 69;
         this.addChild(this.info2);
         this.justSendLikeItem = new CheckBox(Globalization.getString("user.97"),TextFormatLib.format_0xFFB932_12px);
         this.justSendLikeItem.x = 100;
         this.justSendLikeItem.y = 89 + 2;
         this.addChild(this.justSendLikeItem);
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
         this.zengSongValue = new Label("1",TextFormatLib.format_0xFFB932_12px);
         this.zengSongValue.x = 94;
         this.zengSongValue.y = 247;
         this.zengSongValue.width = 50;
         this.zengSongValue.height = 20;
         this.zengSongValue.selectable = false;
         this.addChild(this.zengSongValue);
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
         this._adt = param1 as RequestSendAllGiftADT;
         this.adt.refreshPreciouseBaseAddValue();
         this.refreshSinglePreciouseValue();
         this.normalRadioBtnLine1.isCheck = true;
         this.normalRadioBtnLine1.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine1TurnOn);
         this.normalRadioBtnLine2.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine2TurnOn);
         this.normalRadioBtnLine3.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine3TurnOn);
         this.normalRadioBtnLine4.addEventListener(ButtonEvent.Button_turnOn,this.onRadioBtnLine4TurnOn);
         this.justSendLikeItem.addEventListener(ButtonEvent.Button_Update,this.onJustSendLikeItemCheckBoxChange);
         this.ok.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.cancle.addEventListener(MouseEvent.CLICK,this.onCancleClick);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._adt.to);
         if(Boolean(_loc2_) && _loc2_.isRole)
         {
            this.addValueLabel.text = "  " + Globalization.getString("hero.117");
         }
         else
         {
            this.addValueLabel.text = Globalization.getString("hero.29");
         }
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
      }
      
      protected function onJustSendLikeItemCheckBoxChange(param1:Event) : void
      {
         if(this.adt.likeItemNum > 0)
         {
            this.selectedJustSendLikeItem = this.justSendLikeItem.isCheck;
            this.adt.justSendLikeItem = this.selectedJustSendLikeItem;
            this.adt.refreshPreciouseBaseAddValue();
            this.refreshSinglePreciouseValue();
         }
         else
         {
            this.justSendLikeItem.removeEventListener(ButtonEvent.Button_Update,this.onJustSendLikeItemCheckBoxChange);
            this.justSendLikeItem.isCheck = this.selectedJustSendLikeItem;
            this.justSendLikeItem.addEventListener(ButtonEvent.Button_Update,this.onJustSendLikeItemCheckBoxChange);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.98"),
               "textFormat":TextFormatLib.red_12px
            });
         }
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
      }
      
      protected function onCancleClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.close();
         this._adt = null;
      }
      
      protected function onOkClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:String = null;
         var _loc5_:RequestSendGiftADT = null;
         param1.stopImmediatePropagation();
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._adt.to);
         if(_loc2_)
         {
            _loc3_ = _loc2_.isOverMaxPreciouseLevel(this.giftAddFinalValue);
            if(_loc3_ || _loc2_.isPreciousLevelOverMax)
            {
               _loc4_ = "";
               if(_loc2_.isRole)
               {
                  _loc4_ += Globalization.getString("hero.107");
               }
               else
               {
                  _loc4_ += Globalization.getString("hero.106");
               }
               if(_loc2_.isMaxPreciouseLevel())
               {
                  _loc4_ += Globalization.getString("hero.105");
               }
               else
               {
                  _loc4_ += Globalization.getString("hero.119");
               }
               if(_loc2_.isRole)
               {
                  _loc4_ += Globalization.getString("hero.126");
               }
               else
               {
                  _loc4_ += Globalization.getString("hero.123");
               }
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc4_,
                  "textFormat":TextFormatLib.red_12px
               });
            }
            else if(this.selectedJustSendLikeItem && this.adt.likeItemNum == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("user.98"),
                  "textFormat":TextFormatLib.red_12px
               });
            }
            else
            {
               _loc5_ = new RequestSendGiftADT();
               if(this.goldCost * this.adt.totalNum <= MainData.getInstance().userData.gold_num)
               {
                  this.adt.gold = this.goldCost * this.adt.totalNum;
                  this.adt.goldPercent = this.giftBoxPercent;
                  this.adt.fineAddValue = this.totalGiftAdd;
                  AppFacade.instance.sendNotification(NoticeConst.REQUEST_SEND_ALL_GIFT_TO_HERO,this.adt);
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
      
      private function refreshSinglePreciouseValue() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._adt.to);
         if(this.selectedJustSendLikeItem)
         {
            this.zengSongValue.text = this.adt.likeItemNum.toString();
            if(_loc1_)
            {
               this.giftAddFinalValue = this.adt.getPreciouseFinalAddValue(this.giftBoxPercent);
               _loc2_ = int(this.adt.giftBaseAddValue);
               _loc3_ = this.giftAddFinalValue - _loc2_;
               if(_loc3_ > 0)
               {
                  this.addValue.htmlText = HTMLForTextField.getFontTag(_loc2_.toString(),16777215,12) + " + " + HTMLForTextField.getFontTag(_loc3_.toString(),65280,12);
               }
               else if(_loc3_ < 0)
               {
                  this.addValue.htmlText = HTMLForTextField.getFontTag(_loc2_.toString(),16777215,12) + " " + HTMLForTextField.getFontTag(_loc3_.toString(),16711680,12);
               }
               else
               {
                  this.addValue.htmlText = HTMLForTextField.getFontTag(_loc2_.toString(),16777215,12);
               }
               this.totalGiftAdd = _loc2_ + _loc3_;
               if(_loc1_.isRole)
               {
                  this.normalLabelLine4.text = 5 * this.adt.likeItemNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "150%)";
                  this.normalLabelLine3.text = 3 * this.adt.likeItemNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "135%)";
                  this.normalLabelLine2.text = 1 * this.adt.likeItemNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "115%)";
               }
               else
               {
                  this.normalLabelLine4.text = 5 * this.adt.likeItemNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "150%)";
                  this.normalLabelLine3.text = 3 * this.adt.likeItemNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "135%)";
                  this.normalLabelLine2.text = 1 * this.adt.likeItemNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "115%)";
               }
            }
         }
         else
         {
            this.zengSongValue.text = this.adt.totalNum.toString();
            if(_loc1_)
            {
               this.giftAddFinalValue = this.adt.getPreciouseFinalAddValue(this.giftBoxPercent);
               _loc2_ = int(this.adt.giftBaseAddValue);
               _loc3_ = this.giftAddFinalValue - _loc2_;
               if(_loc3_ > 0)
               {
                  this.addValue.htmlText = HTMLForTextField.getFontTag(_loc2_.toString(),16777215,12) + " + " + HTMLForTextField.getFontTag(_loc3_.toString(),65280,12);
               }
               else if(_loc3_ < 0)
               {
                  this.addValue.htmlText = HTMLForTextField.getFontTag(_loc2_.toString(),16777215,12) + " " + HTMLForTextField.getFontTag(_loc3_.toString(),16711680,12);
               }
               else
               {
                  this.addValue.htmlText = HTMLForTextField.getFontTag(_loc2_.toString(),16777215,12);
               }
               this.totalGiftAdd = _loc2_ + _loc3_;
               if(_loc1_.isRole)
               {
                  this.normalLabelLine4.text = 5 * this.adt.totalNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "150%)";
                  this.normalLabelLine3.text = 3 * this.adt.totalNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "135%)";
                  this.normalLabelLine2.text = 1 * this.adt.totalNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.107") + "115%)";
               }
               else
               {
                  this.normalLabelLine4.text = 5 * this.adt.totalNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "150%)";
                  this.normalLabelLine3.text = 3 * this.adt.totalNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "135%)";
                  this.normalLabelLine2.text = 1 * this.adt.totalNum + Globalization.getString("user.34") + "(" + Globalization.getString("hero.30") + "115%)";
               }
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
      
      public function get adt() : RequestSendAllGiftADT
      {
         return this._adt;
      }
   }
}

