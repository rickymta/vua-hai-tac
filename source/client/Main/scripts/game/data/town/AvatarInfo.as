package game.data.town
{
   import flash.utils.Dictionary;
   
   public class AvatarInfo
   {
      
      public const avatars:Dictionary = new Dictionary();
      
      public const rides:Dictionary = new Dictionary();
      
      public function AvatarInfo(param1:XML)
      {
         var _loc2_:XML = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         super();
         for each(_loc2_ in param1.avatar)
         {
            _loc3_ = _loc2_.@id.toString().split(",");
            _loc4_ = _loc2_.@roleToImgArray.toString().split(",");
            _loc5_ = int(_loc3_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = _loc4_[_loc6_].split("|");
               this.avatars[int(_loc3_[_loc6_])] = int(_loc7_[1]);
               this.rides[int(_loc3_[_loc6_])] = int(_loc7_[2]);
               _loc6_++;
            }
         }
      }
   }
}

