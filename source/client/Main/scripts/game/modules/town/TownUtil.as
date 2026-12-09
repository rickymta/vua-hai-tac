package game.modules.town
{
   import flash.geom.Point;
   import game.manager.XmlManager;
   import mmo.utils.MathUtil;
   
   public class TownUtil
   {
      
      public function TownUtil()
      {
         super();
      }
      
      public static function getLoginPos(param1:int) : Point
      {
         var _loc2_:XML = XmlManager.townConf[param1];
         var _loc3_:Point = new Point();
         _loc3_.x = MathUtil.random(int(_loc2_.@startX),int(_loc2_.@endX));
         _loc3_.y = MathUtil.random(int(_loc2_.@startY),int(_loc2_.@endY));
         return _loc3_;
      }
   }
}

