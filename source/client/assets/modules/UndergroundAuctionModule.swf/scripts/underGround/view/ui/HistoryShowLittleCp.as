package underGround.view.ui
{
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class HistoryShowLittleCp extends UISprite
   {
      
      public var stIcon:Slot;
      
      private var itNameLb:Label;
      
      private var highPriceCp:GoldComp;
      
      private var highNameLb:Label;
      
      private var redSK:UISkin;
      
      public function HistoryShowLittleCp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.redSK = UIManager.getUISkin("bg_underGround");
         this.redSK.width = 225;
         this.redSK.height = 60;
         addChild(this.redSK);
         this.stIcon = new Slot();
         this.stIcon.x = this.redSK.x + 10;
         this.stIcon.y = this.redSK.y + 5;
         addChild(this.stIcon);
         this.itNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.itNameLb.x = this.redSK.x + 63;
         this.itNameLb.y = this.redSK.y + 15;
         addChild(this.itNameLb);
         this.highPriceCp = new GoldComp();
         this.highPriceCp.x = this.redSK.x + 150;
         this.highPriceCp.y = this.redSK.y + 25;
         addChild(this.highPriceCp);
         this.highNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.highNameLb.x = this.highPriceCp.x + 150;
         addChild(this.highNameLb);
      }
      
      public function refreshData(param1:Object, param2:Boolean = true) : void
      {
         if(param2)
         {
            this.highNameLb.visible = true;
         }
         else
         {
            this.highNameLb.visible = false;
         }
      }
      
      public function refreshItemShowData(param1:String, param2:Boolean = true) : void
      {
         var itemStr:String = null;
         var curItemArr:Array = null;
         var startPrice:String = null;
         var itemId:int = 0;
         var itemNum:int = 0;
         var si:SlotTemplete = null;
         var itema:* = undefined;
         var dataId:String = param1;
         var nameVisible:Boolean = param2;
         if(nameVisible)
         {
            this.highNameLb.visible = true;
         }
         else
         {
            this.highNameLb.visible = false;
         }
         itemStr = XmlManager.underGroundItemXml.children().(@sell_item == dataId).attribute("item");
         curItemArr = itemStr.split("|");
         startPrice = XmlManager.underGroundItemXml.children().(@sell_item == dataId).attribute("start_price");
         itemId = int(curItemArr[0]);
         itemNum = int(curItemArr[1]);
         si = new SlotTemplete();
         itema = ItemManager.getInstance().getItemTemplate(String(itemId));
         si.tempID = itemId;
         si.num = itemNum;
         this.itNameLb.text = itema.name + "*" + itemNum.toString();
         this.stIcon.setItem(si,false,false,false,false);
         this.highPriceCp.refreshGoldNum(int(startPrice));
      }
   }
}

