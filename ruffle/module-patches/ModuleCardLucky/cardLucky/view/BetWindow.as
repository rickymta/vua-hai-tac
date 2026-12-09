package cardLucky.view
{
   import cardLucky.manager.CardLuckyManager;
   import cardLucky.proxy.CardLuckyProxy;
   import cardLucky.view.mc.BetCardBase;
   import cardLucky.view.mc.DragIcon;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BetWindow extends PopUpWindow
   {
      
      public static const NAME:String = "cardLucky.view.BetWindow";
      
      private var _cardListArr:Array = [];
      
      private var _betNumInput:TextInput;
      
      private var _goldValue:Label;
      
      private var _plusBtn:ImgButton;
      
      private var _minusBtn:ImgButton;
      
      private var _maxBtn:Button;
      
      private var _confirmBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _selNum:int;
      
      private var _needGold:int;
      
      private var _isBet:Boolean;
      
      private var _assemId:int;
      
      private var _alreadyBetNum:int;
      
      private var _assemCardIds:Array;
      
      public function BetWindow(param1:Boolean = true, param2:int = 0)
      {
         this._isBet = param1;
         this._alreadyBetNum = param2;
         super(305,270);
         this.isLive = false;
         if(this._isBet)
         {
            this.setTitleImageData(UIManager.getUISkin("betTitle").bitmapData,-16);
         }
         else
         {
            this.setTitleImageData(UIManager.getUISkin("fillBetTitle").bitmapData,-16);
         }
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc10_:DragIcon = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(285,188);
         _loc1_.x = 2;
         pane.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < BetCardBase.CARD_SEL_NUM_MAX)
         {
            _loc10_ = new DragIcon();
            _loc10_.x = 38 + _loc2_ * 78;
            _loc10_.y = 18;
            _loc10_.enableMouseOver(true);
            pane.addChild(_loc10_);
            this._cardListArr.push(_loc10_);
            _loc2_++;
         }
         var _loc3_:UISkin = UIManager.getUISkin("black_bg3");
         _loc3_.x = 16;
         _loc3_.y = 73;
         _loc3_.setSize(257,96);
         pane.addChild(_loc3_);
         var _loc4_:String = this._isBet ? Globalization.getString("cardLucky.21") : Globalization.getString("cardLucky.23");
         var _loc5_:Label = new Label(_loc4_,TextFormatLib.format_0xFFED89_12px_center);
         _loc5_.y = 80;
         _loc5_.width = 300;
         _loc5_.autoSize = "center";
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("cardLucky.22"),TextFormatLib.format_0xffb932_12px);
         _loc6_.x = 35;
         _loc6_.y = 110;
         pane.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("pane_normal");
         _loc7_.setSize(65,20);
         _loc7_.x = 64;
         _loc7_.y = 110;
         pane.addChild(_loc7_);
         this._betNumInput = new TextInput("0",65,TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._betNumInput.x = 64;
         this._betNumInput.y = 110;
         this._betNumInput.restrict = "0-9";
         pane.addChild(this._betNumInput);
         this._betNumInput.addEventListener(Event.CHANGE,this.onTextInputChange);
         this._betNumInput.setCenter();
         var _loc8_:Label = new Label(Globalization.getString("Globalization.171"),TextFormatLib.format_0xffb932_12px);
         _loc8_.x = 35;
         _loc8_.y = 136;
         pane.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("pane_normal");
         _loc9_.setSize(65,20);
         _loc9_.x = 64;
         _loc9_.y = 136;
         pane.addChild(_loc9_);
         this._goldValue = new Label("0",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._goldValue.x = 64;
         this._goldValue.y = 136;
         this._goldValue.width = 65;
         this._goldValue.autoSize = "center";
         pane.addChild(this._goldValue);
         this._plusBtn = new ImgButton(UIManager.getMultiUISkin("plus"));
         this._plusBtn.x = 140;
         this._plusBtn.y = 110;
         pane.addChild(this._plusBtn);
         this._minusBtn = new ImgButton(UIManager.getMultiUISkin("minus"));
         this._minusBtn.x = 163;
         this._minusBtn.y = 110;
         pane.addChild(this._minusBtn);
         this._maxBtn = new Button(Globalization.getString("user.2"),TextFormatLib.format_0xffb932_12px,46,UIManager.getMultiUISkin("btn_topMenu"));
         this._maxBtn.x = 190;
         this._maxBtn.y = 110;
         pane.addChild(this._maxBtn);
         this._confirmBtn = new Button(Globalization.getString("Gl.161"),TextFormatLib.format_0xffb932_12px,75);
         this._confirmBtn.x = 64;
         this._confirmBtn.y = 190;
         pane.addChild(this._confirmBtn);
         this._cancelBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xffb932_12px,75);
         this._cancelBtn.x = 160;
         this._cancelBtn.y = 190;
         pane.addChild(this._cancelBtn);
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function onTextInputChange(param1:Event) : void
      {
         var _loc2_:int = this.getBuyMaxTimes();
         if(int(this._betNumInput.text) > _loc2_)
         {
            this._selNum = _loc2_;
         }
         else
         {
            this._selNum = int(this._betNumInput.text);
         }
         this.updateCost();
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:XML = XmlManager.getXml("cardguess_activity").children()[0];
         var _loc4_:Number = Number(MainData.getInstance().userData.gold_num);
         _loc5_ = int(_loc3_.@betGold);
         var _loc6_:int = this.getBuyMaxTimes();
         switch(_loc2_)
         {
            case this._minusBtn:
               --this._selNum;
               this._selNum = this._selNum <= 0 ? 0 : this._selNum;
               this.updateCost();
               break;
            case this._plusBtn:
               this._selNum += 1;
               this._selNum = this._selNum >= _loc6_ ? _loc6_ : this._selNum;
               this.updateCost();
               break;
            case this._maxBtn:
               this._selNum = _loc6_;
               this.updateCost();
               break;
            case this._confirmBtn:
               _loc7_ = CardLuckyProxy.surFreeTimes;
               _loc8_ = _loc5_ * (this._selNum - _loc7_);
               if(_loc8_ > _loc4_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Gl.51"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc6_ <= 0)
               {
                  _loc9_ = _loc4_ <= 0 ? Globalization.getString("Gl.51") : Globalization.getString("cardLucky.34");
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc9_,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._selNum <= 0)
               {
                  _loc10_ = this._isBet ? Globalization.getString("cardLucky.21") : Globalization.getString("cardLucky.23");
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc10_,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_BET_CARDLUCKY,{
                  "assemId":this._assemId,
                  "assemCards":this._assemCardIds,
                  "betNum":this._selNum,
                  "isBet":this._isBet
               });
               this.close();
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      private function updateCost() : void
      {
         this._betNumInput.text = String(this._selNum);
         var _loc1_:XML = XmlManager.getXml("cardguess_activity").children()[0];
         var _loc2_:int = int(_loc1_.@betGold);
         var _loc3_:int = CardLuckyProxy.surFreeTimes;
         if(this._selNum - _loc3_ <= 0)
         {
            this._goldValue.text = "0";
         }
         else
         {
            this._goldValue.text = String(_loc2_ * (this._selNum - _loc3_));
         }
      }
      
      private function getBuyMaxTimes() : int
      {
         var _loc1_:XML = XmlManager.getXml("cardguess_activity").children()[0];
         var _loc2_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc3_:int = int(_loc1_.@betGold);
         var _loc4_:int = int(CardLuckyManager.getBetNumMaxByVip()[1]);
         var _loc5_:int = _loc4_ - this._alreadyBetNum;
         var _loc6_:int = Math.floor(_loc2_ / _loc3_);
         _loc6_ = _loc6_ + CardLuckyProxy.surFreeTimes;
         var _loc7_:int = _loc6_ >= _loc5_ ? _loc5_ : _loc6_;
         if(_loc7_ <= 0)
         {
            _loc7_ = 0;
         }
         return _loc7_;
      }
      
      public function showBetCardData(param1:Array) : void
      {
         var cardSuitId:int = 0;
         var xml:XML = null;
         var i:int = 0;
         var cardIcon:DragIcon = null;
         var iconUrl:String = null;
         var cardIdsArr:Array = param1;
         cardSuitId = CardLuckyProxy.curCardSuitId;
         this._assemCardIds = cardIdsArr;
         xml = XmlManager.getXml("cardguess_series").children().(@id == cardSuitId)[0];
         i = 0;
         while(i < BetCardBase.CARD_SEL_NUM_MAX)
         {
            cardIcon = this._cardListArr[i];
            iconUrl = "bitmaps/" + xml.attribute("card_" + cardIdsArr[i]);
            cardIcon.setData(iconUrl,true);
            i++;
         }
      }
      
      public function set assemId(param1:int) : void
      {
         this._assemId = param1;
      }
   }
}

