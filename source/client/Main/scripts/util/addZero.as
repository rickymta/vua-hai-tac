package util
{
   public function addZero(param1:String, param2:int) : String
   {
      var _loc3_:String = "";
      var _loc4_:int = Math.max(0,param2 - param1.length);
      var _loc5_:int = 0;
      while(_loc5_ < _loc4_)
      {
         _loc3_ += "0";
         _loc5_++;
      }
      return _loc3_ + param1;
   }
}

