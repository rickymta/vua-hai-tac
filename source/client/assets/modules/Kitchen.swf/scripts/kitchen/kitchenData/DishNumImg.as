package kitchen.kitchenData
{
   import flash.display.BitmapData;
   import game.manager.UrlManager;
   import mmo.Core;
   
   public class DishNumImg
   {
      
      public function DishNumImg()
      {
         super();
      }
      
      public static function getDishNumImg(param1:int) : BitmapData
      {
         switch(param1)
         {
            case 5:
               return Core.dataLib.getImgData(UrlManager.getKitchenDishUrl("5.png"));
            case 6:
               return Core.dataLib.getImgData(UrlManager.getKitchenDishUrl("6.png"));
            case 7:
               return Core.dataLib.getImgData(UrlManager.getKitchenDishUrl("7.png"));
            default:
               return null;
         }
      }
   }
}

