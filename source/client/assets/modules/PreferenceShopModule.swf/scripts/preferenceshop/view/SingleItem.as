package preferenceshop.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import preferenceshop.utils.Texture;
   import util.Globalization;
   
   public class SingleItem extends UISprite
   {
      
      public var itemNameLb:Label;
      
      public var itemCostLb:Label;
      
      public var itemCostValueLb:Label;
      
      public var itemNowCostLb:Label;
      
      public var itemNowValueLb:Label;
      
      public var itemId:int;
      
      public var itemNumC:int;
      
      public var buyBtn:Button;
      
      public var itemSlot:Slot;
      
      public var awardId:int;
      
      public var awardItemIndex:int;
      
      private var costLine:UISkin;
      
      public var itemLvl:int;
      
      private var goldIcon:UISkin;
      
      private var goldIcon1:UISkin;
      
      public function SingleItem()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.itemNameLb = new Label("",TextFormatLib.format_0xf3fa37_12px);
         this.itemNameLb.x = 4;
         this.itemNameLb.y = 5;
         addChild(this.itemNameLb);
         this.itemNameLb.visible = false;
         this.itemSlot = new Slot();
         this.itemSlot.x = 5;
         this.itemSlot.y = this.itemNameLb.y + 25;
         addChild(this.itemSlot);
         this.itemCostLb = new Label(Globalization.getString("preferenceshop.7"),TextFormatLib.format_Verdana_0xFFB932_12px);
         this.itemCostLb.x = 0;
         this.itemCostLb.y = this.itemNameLb.y + 80;
         addChild(this.itemCostLb);
         this.itemCostValueLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.itemCostValueLb.x = this.itemCostLb.x + 50;
         this.itemCostValueLb.y = this.itemCostLb.y;
         addChild(this.itemCostValueLb);
         this.itemNowCostLb = new Label(Globalization.getString("preferenceshop.6"),TextFormatLib.format_verdana_0xff0000_12px);
         this.itemNowCostLb.x = this.itemCostLb.x;
         this.itemNowCostLb.y = this.itemCostLb.y + 20;
         addChild(this.itemNowCostLb);
         this.itemNowValueLb = new Label("",TextFormatLib.format_0xf3fa37_12px);
         this.itemNowValueLb.x = this.itemNowCostLb.x + 50;
         this.itemNowValueLb.y = this.itemNowCostLb.y;
         addChild(this.itemNowValueLb);
         this.buyBtn = new Button(Globalization.getString("union.45"),TextFormatLib.format_verdana_0xffed89_12px,70);
         this.buyBtn.x = -5;
         this.buyBtn.y = this.itemNowCostLb.y + 23;
         addChild(this.buyBtn);
         this.goldIcon = UIManager.getUISkin("gold");
         this.goldIcon.x = this.itemCostLb.x + 35;
         this.goldIcon.y = this.itemCostLb.y + 2;
         addChild(this.goldIcon);
         this.goldIcon1 = UIManager.getUISkin("gold");
         this.goldIcon1.x = this.itemNowCostLb.x + 35;
         this.goldIcon1.y = this.itemNowCostLb.y + 2;
         addChild(this.goldIcon1);
         this.costLine = UIManager.getUISkin(Texture.PRICELINE);
         this.costLine.x = this.itemCostLb.x - 2;
         this.costLine.y = this.itemCostLb.y + 7;
         addChild(this.costLine);
         this.buyBtn.addEventListener(MouseEvent.CLICK,this.buyHandler);
      }
      
      public function updataItem(param1:int, param2:int) : void
      {
         var itemCost:int = 0;
         var itemNowCost:int = 0;
         var itemName:String = null;
         var si:SlotTemplete = null;
         var itemIndex:int = param1;
         var itemNum:int = param2;
         this.itemId = XmlManager.preferenceItemXML.children().(@id == itemIndex).attribute("itemid");
         this.itemNumC = itemNum;
         itemCost = int(XmlManager.preferenceItemXML.children().(@id == itemIndex).attribute("excost"));
         itemNowCost = int(XmlManager.preferenceItemXML.children().(@id == itemIndex).attribute("nowcost"));
         itemName = XmlManager.itemsConf.children().item.(@id == itemId).attribute("name");
         si = new SlotTemplete();
         si.tempID = this.itemId;
         this.itemSlot.setItem(si,false,false,false,false);
         if(itemNum > 1)
         {
            this.itemSlot._itemNum_txt.text = String(itemNum);
         }
         this.itemCostValueLb.text = String(itemCost * itemNum);
         this.itemNowValueLb.text = String(itemNowCost * itemNum);
         this.itemNameLb.text = itemName;
      }
      
      public function lastItemIni() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("preferenceShopQue");
         _loc1_.x = this.itemSlot.x;
         _loc1_.y = this.itemSlot.y - 5;
         addChild(_loc1_);
         this.itemCostValueLb.text = "？？？";
         this.itemNowValueLb.text = "？？？";
         this.itemNameLb.text = "？？？";
      }
      
      private function buyHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = int(param1.target.parent.itemNowValueLb.text);
         if(MainData.getInstance().userData.gold_num >= _loc2_)
         {
            _loc3_ = int(param1.target.parent.awardId);
            _loc4_ = int(param1.target.parent.awardItemIndex);
            _loc5_ = int(param1.target.parent.itemLvl);
            AppFacade.instance.sendNotification(NoticeConst.PREFRENCE_SHOP_BUY_NOTICE,{
               "id":_loc3_,
               "index":_loc4_,
               "level":_loc5_,
               "cost":_loc2_,
               "button":param1.target.parent,
               "itemid":param1.target.parent.itemId,
               "itemNm":param1.target.parent.itemNumC
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("Gl.25"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      public function updateXY() : void
      {
         this.itemSlot.x = 5;
         this.itemSlot.y = this.itemNameLb.y + 20;
         this.itemCostLb.x = 0;
         this.itemCostLb.y = this.itemNameLb.y + 70;
         this.itemCostValueLb.x = this.itemCostLb.x + 50;
         this.itemCostValueLb.y = this.itemCostLb.y;
         this.itemNowCostLb.x = this.itemCostLb.x;
         this.itemNowCostLb.y = this.itemCostLb.y + 15;
         this.itemNowValueLb.x = this.itemNowCostLb.x + 50;
         this.itemNowValueLb.y = this.itemNowCostLb.y;
         this.buyBtn.x = -5;
         this.buyBtn.y = this.itemNowCostLb.y + 18;
         this.goldIcon.x = this.itemCostLb.x + 35;
         this.goldIcon.y = this.itemCostLb.y + 2;
         this.goldIcon1.x = this.itemNowCostLb.x + 35;
         this.goldIcon1.y = this.itemNowCostLb.y + 2;
         this.costLine.x = this.itemCostLb.x - 2;
         this.costLine.y = this.itemCostLb.y + 7;
      }
   }
}

