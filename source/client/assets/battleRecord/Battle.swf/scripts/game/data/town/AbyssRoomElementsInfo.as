package game.data.town
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class AbyssRoomElementsInfo
   {
      
      public const armies:Dictionary = new Dictionary();
      
      public const elements:Dictionary = new Dictionary();
      
      public const teleports:Dictionary = new Dictionary();
      
      public function AbyssRoomElementsInfo(param1:XML)
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         var _loc4_:Array = null;
         var _loc5_:XML = null;
         super();
         for each(_loc5_ in param1.abyss_room)
         {
            _loc2_ = 0;
            while(_loc2_ < 10)
            {
               _loc4_ = _loc5_["@armyCoor" + (_loc2_ + 1)].split(",");
               if(_loc4_.length == 2)
               {
                  _loc3_ = new Point(int(_loc4_[0]),int(_loc4_[1]));
                  this.armies[int(_loc5_["@army" + (_loc2_ + 1)])] = _loc3_;
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               _loc4_ = _loc5_["@elementCoor" + (_loc2_ + 1)].split(",");
               if(_loc4_.length == 2)
               {
                  _loc3_ = new Point(int(_loc4_[0]),int(_loc4_[1]));
                  this.elements[int(_loc5_["@element" + (_loc2_ + 1)])] = _loc3_;
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               _loc4_ = _loc5_["@teleportCoor" + (_loc2_ + 1)].split(",");
               if(_loc4_.length == 2)
               {
                  _loc3_ = new Point(int(_loc4_[0]),int(_loc4_[1]));
                  this.teleports[int(_loc5_["@teleport" + (_loc2_ + 1)])] = _loc3_;
               }
               _loc2_++;
            }
         }
      }
   }
}

