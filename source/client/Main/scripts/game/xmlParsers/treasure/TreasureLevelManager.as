package game.xmlParsers.treasure
{
   public class TreasureLevelManager
   {
      
      public function TreasureLevelManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         TreasureLevel.init(param1);
      }
      
      public static function getTreasureLevelById(param1:uint) : TreasureLevel
      {
         return TreasureLevel.getTreasureLevelById(param1);
      }
      
      public static function getTreasureLevelByLevel(param1:uint) : TreasureLevel
      {
         return TreasureLevel.getTreasureLevelByLevel(param1);
      }
   }
}

