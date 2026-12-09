package partnerTrialRank.mvc.view.shop
{
   import flash.events.MouseEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import partnerTrialRank.mvc.proxy.data.TrialShopVO;
   import util.Globalization;
   
   public class ShopItem extends UISprite
   {
      
      public var itemSlot:Slot;
      
      private var _slotTemp:SlotTemplete;
      
      private var _itemName:Label;
      
      private var _integral:Label;
      
      private var _level:Label;
      
      private var _split:UISkin;
      
      public var exchangeBtn:Button;
      
      private var _exchangeId:int;
      
      private var _data:TrialShopVO;
      
      private var _shopValue:int;
      
      private var _exchangeHandler:Function;
      
      private var _exchangeWin:ItemExchangeWin;
      
      public function ShopItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc1_.setSize(193,122);
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("honourBorder");
         _loc2_.setSize(193,122);
         this.addChild(_loc2_);
         this.itemSlot = new Slot();
         this.itemSlot.x = 9;
         this.itemSlot.y = 11;
         this.addChild(this.itemSlot);
         this._slotTemp = new SlotTemplete();
         this._itemName = new Label("",TextFormatLib.format_0xffb932_12px);
         this._itemName.x = 66;
         this._itemName.y = 9;
         this.addChild(this._itemName);
         this._integral = new Label("",TextFormatLib.format_0xffb932_12px);
         this._integral.x = 66;
         this._integral.y = 28;
         this.addChild(this._integral);
         this._level = new Label("",TextFormatLib.format_0xffb932_12px);
         this._level.x = 66;
         this._level.y = 47;
         this.addChild(this._level);
         this._split = UIManager.getUISkin("line2");
         this._split.width = 186;
         this._split.x = 3;
         this._split.y = 73;
         this.addChild(this._split);
         this.exchangeBtn = new Button(Globalization.getString("equipmentExchange.5"),null,64,UIManager.getMultiUISkin("button_big"));
         this.exchangeBtn.x = 64;
         this.exchangeBtn.y = 85;
         this.addChild(this.exchangeBtn);
         this.exchangeBtn.addEventListener(MouseEvent.CLICK,this.onExchangeClick);
      }
      
      private function onExchangeClick(param1:MouseEvent) : void
      {
         if(!this._data)
         {
            return;
         }
         if(this._data.canBatch == 0)
         {
            this._exchangeHandler && this._exchangeHandler(this._data,1);
            return;
         }
         PopUpCenter.addPopUp(ItemExchangeWin.NAME,this._exchangeWin,true,true);
         this._exchangeWin.setExchangeData(this._data,this._shopValue,this._exchangeHandler);
      }
      
      public function setData(param1:TrialShopVO, param2:int, param3:Function, param4:ItemExchangeWin) : void
      {
         this._data = param1;
         this._shopValue = param2;
         this._exchangeHandler = param3;
         this._exchangeWin = param4;
         this._exchangeId = param1.id;
         this._slotTemp.tempID = param1.itemTempId;
         this.itemSlot.setItem(this._slotTemp,false,false,false,false);
         if(param1.getNum <= 1)
         {
            this.itemSlot._itemNum_txt.text = "";
         }
         else
         {
            this.itemSlot._itemNum_txt.text = "" + param1.getNum;
         }
         var _loc5_:IBasicInterface = ItemManager.getInstance().getItemTemplate(String(param1.itemTempId)) as IBasicInterface;
         var _loc6_:String = _loc5_.name;
         var _loc7_:int = int(_loc5_.quality);
         var _loc8_:String = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc7_));
         this._itemName.htmlText = StringUtil.substitute(Globalization.getString("activity.62"),_loc6_,_loc8_);
         this._integral.htmlText = StringUtil.substitute(Globalization.getString("peakedness.58"),param1.consumeScore);
         this._level.htmlText = StringUtil.substitute(Globalization.getString("activity.51"),param1.needLevel);
      }
      
      public function clearData() : void
      {
      }
      
      public function get exchangeId() : int
      {
         return this._exchangeId;
      }
   }
}

