package collections.view.activation
{
   import collections.view.mount.MountSlotUI;
   import game.manager.XmlManager;
   
   public class MountRow extends ActivationRow
   {
      
      public function MountRow()
      {
         super(MountSlotUI);
      }
      
      override protected function getItemName(id:int) : String
      {
         return XmlManager.mountsRidingHash[id].@name;
      }
      
      override protected function getHowToGet(id:int) : String
      {
         var htg:String = XmlManager.mountsRidingHash[id].attribute("how_to_get");
         return Boolean(htg) ? htg : "";
      }
   }
}

