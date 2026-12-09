package game.items
{
   import mmo.ext.color.ColorLib;
   
   public class ItemQualityInfo
   {
      
      public function ItemQualityInfo()
      {
         super();
      }
      
      public static function getQualityColor(param1:int) : uint
      {
         switch(param1)
         {
            case 1:
               return ColorLib.white;
            case 2:
               return 45056;
            case 3:
               return 43263;
            case 4:
               return ColorLib.orange;
            case 5:
               return 12255232;
            case 6:
               return 16515327;
            case 7:
               return 16739584;
            case 8:
               return 16697222;
            default:
               return ColorLib.white;
         }
      }
   }
}

