package gemSignature.view.component
{
   import flash.display.Sprite;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import gemSignature.manager.GemPrintManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class PrintSlotItem extends Sprite
   {
      
      private var _gemName:Label;
      
      private var _gemSlot:Slot;
      
      private var _printLevel:Label;
      
      public function PrintSlotItem(param1:String)
      {
         super();
         this._gemName = new Label("",TextFormatLib.format_0xFFED89_12px);
         this._gemName.x = 0;
         this._gemName.autoSize = "center";
         this._gemName.width = 80;
         this.addChild(this._gemName);
         this._gemSlot = new Slot(UIManager.getUISkin(param1));
         this._gemSlot.x = 15;
         this._gemSlot.y = 25;
         this.addChild(this._gemSlot);
         var _loc2_:UISkin = UIManager.getUISkin("state_print");
         _loc2_.x = 17;
         _loc2_.y = 80;
         this.addChild(_loc2_);
         this._printLevel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._printLevel.x = 32;
         this._printLevel.y = 82;
         this.addChild(this._printLevel);
      }
      
      public function setGemData(param1:Gem, param2:Boolean = false) : void
      {
         var obj:Object;
         var printProperty:int = 0;
         var propertyXML:XML = null;
         var nextGem:Gem = null;
         var slotItem:SlotItem = null;
         var gem:Gem = param1;
         var isNext:Boolean = param2;
         var temp:Template_Gem = gem.template as Template_Gem;
         var gemMaxLv:int = GemPrintManager.getCurPrintMaxLv(temp);
         if(gem.printLv == gemMaxLv && isNext)
         {
            this.clearData();
            return;
         }
         if(isNext)
         {
            this._printLevel.text = "+" + (gem.printLv + 1);
         }
         else
         {
            this._printLevel.text = "+" + gem.printLv;
         }
         obj = {};
         if(isNext)
         {
            nextGem = gem.clone() as Gem;
            nextGem.gem_imprint_lv = gem.printLv + 1;
            this._gemName.text = nextGem.template.name;
            printProperty = isNext ? int(temp.qualityId[gem.printLv]) : int(temp.qualityId[gem.printLv - 1]);
            propertyXML = XmlManager.getXml("imprintQuality").children().(@id == printProperty)[0];
            obj[propertyXML.@quality] = propertyXML.@value;
            nextGem.gem_imprint_attr = obj;
            slotItem = new SlotItem();
            slotItem.item = nextGem;
            this._gemSlot.setItem(slotItem,false,false,false,false);
         }
         else
         {
            this._gemName.text = gem.template.name;
            slotItem = new SlotItem();
            slotItem.item = gem;
            this._gemSlot.setItem(slotItem,false,false,false,false);
         }
      }
      
      public function clearData() : void
      {
         this._gemName.text = "";
         this._printLevel.text = "";
         this._gemSlot.clearInfo();
      }
   }
}

