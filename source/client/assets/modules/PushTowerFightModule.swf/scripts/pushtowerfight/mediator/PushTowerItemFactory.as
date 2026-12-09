package pushtowerfight.mediator
{
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   
   public class PushTowerItemFactory
   {
      
      public function PushTowerItemFactory()
      {
         super();
      }
      
      public static function creatItem(param1:Object, param2:Boolean = true, param3:Boolean = true) : Item
      {
         var _loc5_:Item = null;
         if(!param1)
         {
            return null;
         }
         if(param1 is Array && param1.length == 0)
         {
            return null;
         }
         var _loc4_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.item_template_id);
         return ItemFactory.creatItem(param1,param2,param3);
      }
   }
}

