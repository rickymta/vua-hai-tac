package collections.view.dress
{
   import collections.view.CollectionPane;
   import collections.view.activation.DressRow;
   import game.manager.XmlManager;
   
   public class DressCollectionPane extends CollectionPane
   {
      
      public function DressCollectionPane()
      {
         super(DressSlotUI,DressRow,XmlManager.collectionsXml.dress[0].children());
      }
   }
}

