package collections.view.pet
{
   import collections.view.CollectionPane;
   import collections.view.activation.PetRow;
   import game.manager.XmlManager;
   
   public class PetCollectionPane extends CollectionPane
   {
      
      public function PetCollectionPane()
      {
         super(PetSlotUI,PetRow,XmlManager.collectionsXml.pet[0].children());
      }
   }
}

