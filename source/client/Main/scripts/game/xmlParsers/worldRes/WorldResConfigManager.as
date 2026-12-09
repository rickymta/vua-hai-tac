package game.xmlParsers.worldRes
{
   public class WorldResConfigManager
   {
      
      private static var _data:XML;
      
      private static var _warFlagInfoArray:Array = null;
      
      public function WorldResConfigManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         var _loc3_:XML = null;
         _data = param1;
         _warFlagInfoArray = new Array();
         var _loc2_:WarFlag = null;
         for each(_loc3_ in param1.warFlags.warFlag)
         {
            _loc2_ = new WarFlag();
            _loc2_.id = uint(_loc3_.id);
            _loc2_.des = _loc3_.des;
            _warFlagInfoArray.push(_loc2_);
         }
      }
      
      public static function get warFlagInfoArray() : Array
      {
         return _warFlagInfoArray;
      }
      
      public static function get inspireCostGold() : uint
      {
         return uint(_data.inspireCostGold);
      }
      
      public static function get inspireCostExperience() : uint
      {
         return uint(_data.inspireCostExperience);
      }
      
      public static function get inspireCDTime() : uint
      {
         return uint(_data.inspireCDTime);
      }
   }
}

