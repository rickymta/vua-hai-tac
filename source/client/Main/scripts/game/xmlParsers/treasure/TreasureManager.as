package game.xmlParsers.treasure
{
   public class TreasureManager
   {
      
      public function TreasureManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         Treasure.init(param1);
      }
      
      public static function getTreasure(param1:uint) : Treasure
      {
         return Treasure.getTreasure(param1);
      }
   }
}

