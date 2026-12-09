package collections.view.activation
{
   import collections.view.dress.DressSlotUI;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import util.HTMLForTextField;
   
   public class DressRow extends ActivationRow
   {
      
      public function DressRow()
      {
         super(DressSlotUI);
      }
      
      override protected function getItemName(id:int) : String
      {
         var item:IBasicInterface = ItemManager.getInstance().getItemTemplate(id.toString());
         return HTMLForTextField.getFontTag(item.name,ItemQualityInfo.getQualityColor(item.quality),12);
      }
      
      override protected function getHowToGet(id:int) : String
      {
         var htg:String = null;
         htg = XmlManager.itemsConf.items[0].children().(@id == id).attribute("how_to_get");
         return Boolean(htg) ? htg : "";
      }
   }
}

