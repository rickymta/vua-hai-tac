package game.data.copy
{
   import flash.utils.Dictionary;
   
   public class CopyNeedMonsterMaping
   {
      
      private const _ids:Dictionary = new Dictionary();
      
      public function CopyNeedMonsterMaping(param1:XML)
      {
         var _loc2_:XML = null;
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         super();
         for each(_loc2_ in param1.elements())
         {
            _loc3_ = _loc2_.@index.toString();
            _loc4_ = _loc2_.@ids.toString().split(",");
            for each(_loc5_ in _loc4_)
            {
               if(Boolean(_loc5_) && _loc5_ != "")
               {
                  this._ids[_loc5_] = isNaN(Number(_loc3_)) ? _loc3_ : int(_loc3_);
               }
            }
         }
      }
      
      public function get ids() : Dictionary
      {
         return this._ids;
      }
   }
}

