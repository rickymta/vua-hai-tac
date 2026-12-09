package game.xmlParsers.talksEvent
{
   public class TalksDataManager
   {
      
      private static var _xml:XML = null;
      
      public function TalksDataManager()
      {
         super();
      }
      
      public static function getSpendGold() : int
      {
         return int(_xml.spendGold);
      }
      
      public static function getLevelTimesArr() : Array
      {
         var _loc3_:XML = null;
         var _loc1_:Array = new Array();
         var _loc2_:TalkLevelTimes = null;
         for each(_loc3_ in _xml.lvNeeds.lvNeed)
         {
            _loc2_ = new TalkLevelTimes();
            _loc2_.level = _loc3_.lv;
            _loc2_.times = _loc3_.times;
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public static function init(param1:XML) : void
      {
         _xml = param1;
      }
   }
}

class Singlton
{
   
   public function Singlton()
   {
      super();
   }
}
