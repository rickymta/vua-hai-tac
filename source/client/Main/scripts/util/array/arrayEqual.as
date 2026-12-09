package util.array
{
   public function arrayEqual(param1:Array, param2:Array) : Boolean
   {
      if(param1.length != param2.length)
      {
         return false;
      }
      var _loc3_:int = int(param1.length);
      var _loc4_:int = 0;
      while(_loc4_ < _loc3_)
      {
         if(param1[_loc4_] != param2[_loc4_])
         {
            return false;
         }
         _loc4_++;
      }
      return true;
   }
}

