package collections.view.mount
{
   import collections.view.CollectionPane;
   import collections.view.activation.MountRow;
   import game.manager.XmlManager;
   
   public class MountCollectionPane extends CollectionPane
   {
      
      public function MountCollectionPane()
      {
         super(MountSlotUI,MountRow,XmlManager.collectionsXml.mount[0].children());
      }
   }
}

