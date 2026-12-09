package game.data.town
{
   import flash.utils.Dictionary;
   
   public class MountInfo
   {
      
      private const _mounts:Dictionary = new Dictionary();
      
      public function MountInfo(param1:XML)
      {
         var _loc2_:XML = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Dictionary = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         super();
         for each(_loc2_ in param1.mounts)
         {
            _loc3_ = _loc2_.@avartar.toString().split(",");
            _loc4_ = int(_loc3_.length);
            _loc5_ = new Dictionary();
            this._mounts[int(_loc2_.@ID)] = _loc5_;
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc7_ = _loc3_[_loc6_].split("|");
               _loc5_[int(_loc7_[0])] = int(_loc7_[1]);
               _loc6_++;
            }
         }
      }
      
      public function get mounts() : Dictionary
      {
         return this._mounts;
      }
   }
}

