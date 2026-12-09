package mmo.utils
{
   public class Guid
   {
      
      public function Guid()
      {
         super();
      }
      
      public static function getUID() : String
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = [48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70];
         var _loc2_:Array = new Array(36);
         var _loc3_:* = 0;
         _loc4_ = 0;
         while(_loc4_ < 8)
         {
            var _loc8_:Number;
            _loc2_[_loc8_ = _loc3_++] = _loc1_[Math.floor(Math.random() * 16)];
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_[_loc8_ = _loc3_++] = 45;
            _loc5_ = 0;
            while(_loc5_ < 4)
            {
               var _loc9_:Number;
               _loc2_[_loc9_ = _loc3_++] = _loc1_[Math.floor(Math.random() * 16)];
               _loc5_++;
            }
            _loc4_++;
         }
         _loc2_[_loc8_ = _loc3_++] = 45;
         var _loc6_:Number = new Date().getTime();
         var _loc7_:String = ("0000000" + _loc6_.toString(16).toUpperCase()).substr(-8);
         _loc4_ = 0;
         while(_loc4_ < 8)
         {
            _loc2_[_loc9_ = _loc3_++] = _loc7_.charCodeAt(_loc4_);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_[_loc9_ = _loc3_++] = _loc1_[Math.floor(Math.random() * 16)];
            _loc4_++;
         }
         return String.fromCharCode.apply(null,_loc2_);
      }
   }
}

