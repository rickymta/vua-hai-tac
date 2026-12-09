package fire.view
{
   import fire.manager.FireworkManager;
   import fire.proxy.FireworksProxy;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FireworksExchangeDetailWin extends PopUpWindow
   {
      
      private var _itemSlot:Slot;
      
      private var _slotTemp:SlotTemplete;
      
      private var _itemName:Label;
      
      private var _ticketsLabel:Label;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _ticketsCostValue:Label;
      
      private var _goldCostValue:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _myTickets:int;
      
      private var _ticketPer:int;
      
      private var _goldPer:int;
      
      private var _exchangeId:int;
      
      private var _exchangeTempId:int;
      
      public var confirmExchange:Function;
      
      public function FireworksExchangeDetailWin()
      {
         super(280,289);
         this.isLive = true;
         this.title = Globalization.getString("horseFireworks.14");
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 6;
         _loc1_.setSize(258,208);
         pane.addChild(_loc1_);
         this._itemSlot = new Slot();
         this._itemSlot.x = 30;
         this._itemSlot.y = 12;
         pane.addChild(this._itemSlot);
         this._slotTemp = new SlotTemplete();
         this._itemName = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._itemName.x = 90;
         this._itemName.y = 10;
         pane.addChild(this._itemName);
         this._ticketsLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._ticketsLabel.x = 90;
         this._ticketsLabel.y = 30;
         pane.addChild(this._ticketsLabel);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc2_.x = 11;
         _loc2_.y = 65;
         _loc2_.setSize(245,132);
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("activity.99"));
         _loc3_.x = 30;
         _loc3_.y = 75;
         pane.addChild(_loc3_);
         this._numInput = new TextInput("",100);
         this._numInput.x = 40;
         this._numInput.y = 100;
         this._numInput.restrict = "0-9";
         pane.addChild(this._numInput);
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         this._reduceBtn = new ImgButton(UIManager.getMultiUISkin("minus"));
         this._reduceBtn.x = 150;
         this._reduceBtn.y = 100;
         pane.addChild(this._reduceBtn);
         this._addBtn = new ImgButton(UIManager.getMultiUISkin("plus"));
         this._addBtn.x = 180;
         this._addBtn.y = 100;
         pane.addChild(this._addBtn);
         var _loc4_:UISkin = UIManager.getUISkin("key_value_bg");
         _loc4_.width = 165;
         _loc4_.x = 40;
         _loc4_.y = 136;
         pane.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("horseFireworks.9"),TextFormatLib.format_0xffb932_12px);
         _loc5_.x = 40;
         _loc5_.y = 136;
         _loc5_.width = 66;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(_loc5_);
         this._ticketsCostValue = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._ticketsCostValue.x = 110;
         this._ticketsCostValue.y = 136;
         this._ticketsCostValue.width = 100;
         this._ticketsCostValue.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(this._ticketsCostValue);
         var _loc6_:UISkin = UIManager.getUISkin("key_value_bg");
         _loc6_.width = 165;
         _loc6_.x = 40;
         _loc6_.y = 160;
         pane.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("fresh.13"),TextFormatLib.format_0xffb932_12px);
         _loc7_.x = 40;
         _loc7_.y = 160;
         _loc7_.width = 66;
         _loc7_.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(_loc7_);
         this._goldCostValue = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._goldCostValue.x = 110;
         this._goldCostValue.y = 160;
         this._goldCostValue.width = 100;
         this._goldCostValue.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(this._goldCostValue);
         this._okBtn = new Button(Globalization.queding,null,78);
         this._okBtn.x = 48;
         this._okBtn.y = 214;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,null,78);
         this._cancelBtn.x = 156;
         this._cancelBtn.y = 214;
         pane.addChild(this._cancelBtn);
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function getMaxNum() : int
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = Math.floor(this._myTickets / this._ticketPer);
         var _loc2_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc3_:int = this._myTickets % this._ticketPer;
         if(_loc3_ > 0)
         {
            _loc5_ = this._ticketPer - _loc3_;
            _loc6_ = _loc5_ * FireworkManager.getTicketPerGold();
            _loc2_ = _loc2_ - _loc6_ > 0 ? int(_loc2_ - _loc6_) : _loc2_;
         }
         _loc1_ += Math.floor(_loc2_ / this._goldPer);
         var _loc4_:FireworksProxy = AppFacade.instance.retrieveProxy(FireworksProxy.NAME) as FireworksProxy;
         return _loc1_ >= _loc4_.exchangeNum ? _loc4_.exchangeNum : _loc1_;
      }
      
      private function onChangeText(param1:Event) : void
      {
         var _loc2_:int = this.getMaxNum();
         if(_loc2_ == 0)
         {
            this._numInput.text = String(1);
            return;
         }
         if(int(this._numInput.text) >= _loc2_)
         {
            this._numInput.text = String(_loc2_);
         }
         else
         {
            this._numInput.text = String(int(this._numInput.text));
         }
         this.updateCost(int(this._numInput.text));
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = this.getMaxNum();
         var _loc4_:Point = this._itemSlot.localToGlobal(new Point(0,0));
         switch(_loc2_)
         {
            case this._addBtn:
               if(int(this._numInput.text) >= _loc3_)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) + 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._reduceBtn:
               if(int(this._numInput.text) <= 1)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) - 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._okBtn:
               if(int(this._numInput.text) <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("activity.90"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               this.confirmExchange && this.confirmExchange(this._exchangeId,this._exchangeTempId,int(this._numInput.text),this._myTickets,_loc4_);
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      private function updateCost(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = param1 * this._ticketPer;
         if(_loc2_ < this._myTickets)
         {
            this._ticketsCostValue.text = String(_loc2_);
            this._goldCostValue.text = String(0);
         }
         else
         {
            _loc3_ = Math.floor(this._myTickets / this._ticketPer);
            this._ticketsCostValue.text = String(this._myTickets);
            _loc4_ = this._myTickets % this._ticketPer;
            _loc5_ = 0;
            if(_loc4_ > 0)
            {
               _loc7_ = this._ticketPer - _loc4_;
               _loc5_ += _loc7_ * FireworkManager.getTicketPerGold();
               _loc6_ = param1 - _loc3_ - 1;
            }
            else
            {
               _loc6_ = param1 - _loc3_;
            }
            _loc5_ += _loc6_ * this._goldPer;
            this._goldCostValue.text = String(_loc5_);
         }
      }
      
      public function setExchangeData(param1:int, param2:int, param3:int) : void
      {
         this._exchangeId = param1;
         this._exchangeTempId = param2;
         this._myTickets = param3;
         this._slotTemp.tempID = param2;
         this._itemSlot.setItem(this._slotTemp,false,false,false,false);
         this._itemName.htmlText = MessageReceive.getItemColorName(param2);
         this._ticketsLabel.htmlText = StringUtil.substitute(Globalization.getString("horseFireworks.8"),param3);
         this._ticketPer = FireworkManager.getExchangeTicketsById(param2);
         this._goldPer = FireworkManager.getExchangeGoldById(param2);
         this._numInput.text = "1";
         this.updateCost(1);
      }
      
      public function updateData(param1:int) : void
      {
         this._ticketsLabel.htmlText = StringUtil.substitute(Globalization.getString("horseFireworks.8"),param1);
         this._numInput.text = "1";
         this.updateCost(1);
      }
   }
}

