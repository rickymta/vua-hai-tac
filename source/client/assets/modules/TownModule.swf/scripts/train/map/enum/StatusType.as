package train.map.enum
{
   import flash.utils.Dictionary;
   import train.map.EffectData;
   
   public class StatusType
   {
      
      private static var _dic:Dictionary;
      
      public static var sit:int = 1;
      
      public function StatusType()
      {
         super();
      }
      
      public static function getEffectData(param1:int) : EffectData
      {
         return _dic[param1];
      }
      
      public static function init() : void
      {
         if(_dic)
         {
            return;
         }
         _dic = new Dictionary();
         var _loc1_:EffectData = new EffectData();
         _loc1_.imgid = 24;
         _loc1_.seatType = SeatType.inFoot;
         _dic[sit] = _loc1_;
      }
   }
}

