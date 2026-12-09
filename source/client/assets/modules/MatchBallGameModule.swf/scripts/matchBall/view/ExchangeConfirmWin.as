package matchBall.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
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
   
   public class ExchangeConfirmWin extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopBuyWin";
      
      public static const EVENT_CONFIRM:String = "eventConfirmSendComp";
      
      private var _slot:Slot;
      
      private var _goodName:Label;
      
      private var _point:Label;
      
      private var _canBuy:Label;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _costLableValue:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _max:int;
      
      private var single_price:int;
      
      private var buyItemId:int;
      
      private var buyItemNum:int;
      
      private var buyItemIndexId:int;
      
      public function ExchangeConfirmWin()
      {
         super(280,265);
         this.title = Globalization.getString("AttackTeamGroupUpMoudle.42");
         var _loc1_:UISkin = pane.addChild(UIManager.getUISkin("group_bg")) as UISkin;
         _loc1_.x = 6;
         _loc1_.setSize(258,184);
         this._slot = pane.addChild(new Slot()) as Slot;
         this._slot.x = 30;
         this._slot.y = 12;
         this._goodName = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._goodName.x = 90;
         this._goodName.y = 14;
         this._point = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._point.x = 90;
         this._point.y = 34;
         var _loc2_:UISkin = pane.addChild(UIManager.getUISkin("text_bg_2")) as UISkin;
         _loc2_.x = 11;
         _loc2_.y = 65;
         _loc2_.setSize(245,108);
         this._canBuy = pane.addChild(new Label("",TextFormatLib.format_0x00FF00_14px)) as Label;
         this._canBuy.x = 40;
         this._canBuy.y = 68;
         var _loc3_:Label = pane.addChild(new Label(Globalization.getString("AttackTeamGroupUpMoudle.43"),TextFormatLib.format_0xFFFFFF_14px)) as Label;
         _loc3_.x = 40;
         _loc3_.y = 88;
         this._numInput = pane.addChild(new TextInput("",100)) as TextInput;
         this._numInput.x = 40;
         this._numInput.y = 114;
         this._numInput.restrict = "0-9";
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         this._reduceBtn = pane.addChild(new ImgButton(UIManager.getMultiUISkin("minus"))) as ImgButton;
         this._reduceBtn.x = 150;
         this._reduceBtn.y = 114;
         this._addBtn = pane.addChild(new ImgButton(UIManager.getMultiUISkin("plus"))) as ImgButton;
         this._addBtn.x = 180;
         this._addBtn.y = 114;
         var _loc4_:UISkin = pane.addChild(UIManager.getUISkin("key_value_bg")) as UISkin;
         _loc4_.width = 165;
         _loc4_.x = 40;
         _loc4_.y = 142;
         var _loc5_:Label = pane.addChild(new Label(Globalization.getString("elementSys.2"),TextFormatLib.format_0xffb932_12px)) as Label;
         _loc5_.x = 40;
         _loc5_.y = 142;
         _loc5_.width = 66;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         this._costLableValue = pane.addChild(new Label("",TextFormatLib.format_verdana_0xffed89_12px)) as Label;
         this._costLableValue.x = 110;
         this._costLableValue.y = 142;
         this._costLableValue.width = 100;
         this._costLableValue.autoSize = TextFieldAutoSize.CENTER;
         this._okBtn = pane.addChild(new Button(Globalization.queding,null,78)) as Button;
         this._okBtn.x = 48;
         this._okBtn.y = 190;
         this._cancelBtn = pane.addChild(new Button(Globalization.quxiao,null,78)) as Button;
         this._cancelBtn.x = 156;
         this._cancelBtn.y = 190;
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function onChangeText(param1:Event) : void
      {
         this.updateCost(int(this._numInput.text));
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_)
         {
            case this._addBtn:
               this.updateCost(int(this._numInput.text) + 1);
               break;
            case this._reduceBtn:
               this.updateCost(int(this._numInput.text) - 1);
               break;
            case this._okBtn:
               _loc3_ = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
               if(_loc3_ < this.buyItemNum)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("elementSys.15"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               if(this.buyItemNum <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AttackTeamGroupUpMoudle.43"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.EXCHANGE_BALL_ITEMINFO,{
                  "itid":this.buyItemIndexId,
                  "itNum":this.buyItemNum,
                  "singleP":this.single_price
               });
               this.close();
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      private function updateCost(param1:int = 1) : void
      {
         if(param1 <= 0)
         {
            this._numInput.text = String(0);
         }
         else if(param1 >= this._max)
         {
            this._numInput.text = String(this._max);
         }
         else
         {
            this._numInput.text = String(param1);
         }
         var _loc2_:int = int(this._numInput.text);
         this.buyItemNum = _loc2_;
         if(this._max == 1)
         {
            this._addBtn.enabled = false;
            this._reduceBtn.enabled = false;
         }
         else
         {
            if(_loc2_ < this._max)
            {
               this._addBtn.enabled = true;
            }
            else
            {
               this._addBtn.enabled = false;
            }
            if(_loc2_ > 1)
            {
               this._reduceBtn.enabled = true;
            }
            else
            {
               this._reduceBtn.enabled = false;
            }
         }
         this._costLableValue.text = String(_loc2_ * int(this.single_price));
      }
      
      public function updateData(param1:Object, param2:int) : void
      {
         this.buyItemIndexId = param1.itemIndex;
         this._max = int(param2 / param1.singlePrice);
         this.single_price = int(param1.singlePrice);
         var _loc3_:SlotTemplete = new SlotTemplete();
         _loc3_.tempID = param1.itemId;
         this.buyItemId = int(param1.itemId);
         var _loc4_:* = ItemManager.getInstance().getItemTemplate(String(param1.itemId));
         this._slot.setItem(_loc3_,false,false,false,false);
         this._goodName.htmlText = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc4_.quality)) + "\'>[" + _loc4_.name + "]</font>";
         this._point.htmlText = Globalization.getString("elementSys.19") + param2;
         this._canBuy.htmlText = StringUtil.substitute(Globalization.getString("DiscountPromotions.11"),this._max);
         this._canBuy.visible = false;
         this.updateCost();
      }
   }
}

