package game.modules.shopBuy
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.card.manager.CardManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class KongBellyShopWin extends PopUpWindow implements IModulePart
   {
      
      public static const BUY_MEDIATOR_NAME:String = "KongBellyBuyMediatorName";
      
      private var _titleItem:Label;
      
      private var _buyNumLabel:Label;
      
      private var _clearText:Label;
      
      private var _addBeiNumBtn1:ImgButton;
      
      private var _addBeiNumBtn2:ImgButton;
      
      private var _addBeiNumBtn3:ImgButton;
      
      private var _addBeiNumBtn4:ImgButton;
      
      private var _costLabel:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _buyKongBeiNum:int;
      
      private var _buySite:int = 0;
      
      public function KongBellyShopWin()
      {
         super(300,252);
         this.isLive = false;
         this.title = Globalization.getString("activity.68");
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 6;
         _loc1_.setSize(280,157);
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("descBorder");
         _loc2_.setSize(260,142);
         _loc2_.x = 16;
         _loc2_.y = 8;
         pane.addChild(_loc2_);
         this._titleItem = new Label(Globalization.getString("activity.73"),TextFormatLib.format_0xFFB932_14px);
         this._titleItem.x = 25;
         this._titleItem.y = 14;
         pane.addChild(this._titleItem);
         var _loc3_:UISkin = UIManager.getUISkin("gold_conch");
         _loc3_.x = 52;
         _loc3_.y = 53;
         pane.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("pane_normal");
         _loc4_.setSize(120,40);
         _loc4_.x = _loc3_.x + _loc3_.width + 5;
         _loc4_.y = 45;
         pane.addChild(_loc4_);
         this._buyNumLabel = new Label("0",TextFormatLib.format_0xfffb00_18px);
         this._buyNumLabel.x = _loc4_.x + 3;
         this._buyNumLabel.y = _loc4_.y + 5;
         pane.addChild(this._buyNumLabel);
         this._clearText = new Label("",TextFormatLib.format_0x00FF00_14px);
         var _loc5_:String = Globalization.getString("buyKongdaobei1");
         _loc5_ = HTMLForTextField.getUnderlineTag(_loc5_);
         this._clearText.htmlText = _loc5_;
         this._clearText.x = _loc4_.x + _loc4_.width + 4;
         this._clearText.y = 53;
         this._clearText.buttonMode = true;
         pane.addChild(this._clearText);
         this._clearText.addEventListener(MouseEvent.CLICK,this.clearBuyNumHandler);
         var _loc6_:Array = XmlManager.getXml("card_config").card_config.@buyKongdaobei.split("|");
         this._addBeiNumBtn1 = new ImgButton(UIManager.getMultiUISkin("addChipblue2"));
         this._addBeiNumBtn1.x = 38;
         this._addBeiNumBtn1.y = 95;
         this._addBeiNumBtn1.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._addBeiNumBtn1.text = StringUtil.substitute(Globalization.getString("buyKongdaobei2"),_loc6_[0]);
         pane.addChild(this._addBeiNumBtn1);
         this._addBeiNumBtn2 = new ImgButton(UIManager.getMultiUISkin("addChipyellow2"));
         this._addBeiNumBtn2.x = this._addBeiNumBtn1.x + this._addBeiNumBtn1.width + 3;
         this._addBeiNumBtn2.y = 95;
         this._addBeiNumBtn2.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._addBeiNumBtn2.text = StringUtil.substitute(Globalization.getString("buyKongdaobei2"),_loc6_[1]);
         pane.addChild(this._addBeiNumBtn2);
         this._addBeiNumBtn3 = new ImgButton(UIManager.getMultiUISkin("addChipred2"));
         this._addBeiNumBtn3.x = this._addBeiNumBtn2.x + this._addBeiNumBtn2.width + 3;
         this._addBeiNumBtn3.y = 95;
         this._addBeiNumBtn3.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._addBeiNumBtn3.text = StringUtil.substitute(Globalization.getString("buyKongdaobei2"),_loc6_[2]);
         pane.addChild(this._addBeiNumBtn3);
         this._addBeiNumBtn4 = new ImgButton(UIManager.getMultiUISkin("addChippurple2"));
         this._addBeiNumBtn4.x = this._addBeiNumBtn3.x + this._addBeiNumBtn3.width + 3;
         this._addBeiNumBtn4.y = 95;
         this._addBeiNumBtn4.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._addBeiNumBtn4.text = StringUtil.substitute(Globalization.getString("buyKongdaobei2"),_loc6_[3]);
         pane.addChild(this._addBeiNumBtn4);
         this._costLabel = new Label(StringUtil.substitute(Globalization.getString("user.4"),0),TextFormatLib.format_0xFFF600_12px);
         this._costLabel.width = 292;
         this._costLabel.autoSize = TextFieldAutoSize.CENTER;
         this._costLabel.y = 158;
         pane.addChild(this._costLabel);
         this._okBtn = new Button(Globalization.queding,null,78);
         this._okBtn.x = 48;
         this._okBtn.y = 178;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,null,78);
         this._cancelBtn.x = 156;
         this._cancelBtn.y = 178;
         pane.addChild(this._cancelBtn);
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
         this.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._buySite = int(param1);
         if(this._buySite == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
         {
            this._titleItem.text = Globalization.getString("activity.73");
            this._costLabel.text = StringUtil.substitute(Globalization.getString("user.4"),0);
         }
         else if(this._buySite == ShopBuyTypeConfig.BUY_CARD_WIN)
         {
            this._titleItem.text = Globalization.getString("activity.76");
            this._costLabel.text = StringUtil.substitute(Globalization.getString("activity.77"),0);
         }
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         if(this._buySite == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
         {
            _loc3_ = MainData.getInstance().userData.gold_num;
         }
         else if(this._buySite == ShopBuyTypeConfig.BUY_CARD_WIN)
         {
            _loc3_ = CardManager.getInstance().myself.bankGold;
         }
         var _loc4_:Array = XmlManager.getXml("card_config").card_config.@buyKongdaobei.split("|");
         var _loc5_:Array = XmlManager.getXml("card_config").card_config.@exchange.split(",");
         _loc6_ = int(_loc5_[0].split("|")[0]);
         _loc7_ = int(_loc5_[0].split("|")[1]);
         switch(_loc2_)
         {
            case this._addBeiNumBtn1:
               this._buyKongBeiNum += int(_loc4_[0]);
               this.updateCost();
               break;
            case this._addBeiNumBtn2:
               this._buyKongBeiNum += int(_loc4_[1]);
               this.updateCost();
               break;
            case this._addBeiNumBtn3:
               this._buyKongBeiNum += int(_loc4_[2]);
               this.updateCost();
               break;
            case this._addBeiNumBtn4:
               this._buyKongBeiNum += int(_loc4_[3]);
               this.updateCost();
               break;
            case this._okBtn:
               _loc8_ = int(this._buyKongBeiNum * _loc6_) / _loc7_;
               if(_loc8_ > _loc3_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Gl.51"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._buyKongBeiNum <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("shop.5"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_BUY_KONGDAOBEI,{
                  "num":this._buyKongBeiNum,
                  "site":this._buySite
               });
               this.resetStatus();
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      private function clearBuyNumHandler(param1:Event) : void
      {
         this.resetStatus();
      }
      
      private function updateCost() : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc1_:Array = XmlManager.getXml("card_config").card_config.@exchange.split(",");
         var _loc2_:int = int(_loc1_[0].split("|")[0]);
         var _loc3_:int = int(_loc1_[0].split("|")[1]);
         if(this._buySite == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
         {
            _loc4_ = MainData.getInstance().userData.gold_num;
            _loc5_ = uint(_loc4_ / _loc2_) * _loc3_;
         }
         else if(this._buySite == ShopBuyTypeConfig.BUY_CARD_WIN)
         {
            _loc4_ = CardManager.getInstance().myself.bankGold;
            _loc5_ = uint(_loc4_ / _loc2_) * _loc3_;
            _loc7_ = Number(XmlManager.getXml("card_config").card_config.@buyMaxNum);
            _loc8_ = CardManager.getInstance().myself.bankChip;
            _loc5_ = _loc8_ + _loc5_ <= _loc7_ ? _loc5_ : _loc7_ - _loc8_;
            _loc5_ = _loc5_ <= 0 ? 0 : _loc5_;
         }
         if(this._buyKongBeiNum > 0)
         {
            this._buyKongBeiNum = this._buyKongBeiNum <= _loc5_ ? this._buyKongBeiNum : int(_loc5_);
         }
         else
         {
            this._buyKongBeiNum = 0;
         }
         this._buyNumLabel.text = String(this._buyKongBeiNum);
         var _loc6_:int = int(this._buyKongBeiNum * _loc2_) / _loc3_;
         if(this._buySite == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
         {
            this._costLabel.text = StringUtil.substitute(Globalization.getString("user.4"),_loc6_);
         }
         else if(this._buySite == ShopBuyTypeConfig.BUY_CARD_WIN)
         {
            this._costLabel.text = StringUtil.substitute(Globalization.getString("activity.77"),_loc6_);
         }
      }
      
      private function resetStatus() : void
      {
         this._buyKongBeiNum = 0;
         this._buyNumLabel.text = String(this._buyKongBeiNum);
         if(this._buySite == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
         {
            this._costLabel.text = StringUtil.substitute(Globalization.getString("user.4"),0);
         }
         else if(this._buySite == ShopBuyTypeConfig.BUY_CARD_WIN)
         {
            this._costLabel.text = StringUtil.substitute(Globalization.getString("activity.77"),0);
         }
      }
   }
}

