package collections.view.hero
{
   import collections.view.CollectionPane;
   import collections.view.activation.HeroRow;
   import game.manager.XmlManager;
   
   public class HeroCollectionPane extends CollectionPane
   {
      
      public function HeroCollectionPane()
      {
         super(HeroSlotUI,HeroRow,XmlManager.collectionsXml.hero[0].children());
      }
   }
}

