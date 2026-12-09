package collections.view.activation
{
   import collections.view.hero.HeroSlotUI;
   import game.data.group.HeroDataUtil;
   import game.manager.XmlManager;
   import util.HTMLForTextField;
   
   public class HeroRow extends ActivationRow
   {
      
      public function HeroRow()
      {
         super(HeroSlotUI);
      }
      
      override protected function getItemName(id:int) : String
      {
         return HTMLForTextField.getFontTag(XmlManager.heroTemplete.children().(@htid == id).attribute("name"),HeroDataUtil.indexHeroNameColor(id),12);
      }
      
      override protected function getHowToGet(id:int) : String
      {
         var htg:String = null;
         htg = XmlManager.heroTemplete.children().(@htid == id).attribute("how_to_get");
         return Boolean(htg) ? htg : "";
      }
   }
}

