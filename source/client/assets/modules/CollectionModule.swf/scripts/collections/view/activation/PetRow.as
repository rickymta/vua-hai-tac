package collections.view.activation
{
   import collections.view.pet.PetSlotUI;
   import game.manager.XmlManager;
   
   public class PetRow extends ActivationRow
   {
      
      public function PetRow()
      {
         super(PetSlotUI);
      }
      
      override protected function getItemName(id:int) : String
      {
         return XmlManager.pet.children().(@id == id).attribute("name");
      }
      
      override protected function getHowToGet(id:int) : String
      {
         var htg:String = null;
         htg = XmlManager.pet.children().(@id == id).attribute("how_to_get");
         return Boolean(htg) ? htg : "";
      }
   }
}

