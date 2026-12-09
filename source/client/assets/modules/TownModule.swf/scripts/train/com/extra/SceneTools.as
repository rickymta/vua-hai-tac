package train.com.extra
{
   import flash.geom.Point;
   import train.map.avatar.DirType;
   
   public class SceneTools
   {
      
      public static var moveSpeed:int = 120;
      
      public static var moveSpeedMonster:int = 400;
      
      public static var npcTalkLen:int = 3;
      
      public static var followLen:int = 4;
      
      public static var followMinLen:int = 2;
      
      public static var myFollowMinLen:int = 0;
      
      public static var delayFrmStop:int = 3;
      
      public function SceneTools()
      {
         super();
      }
      
      public static function chkPathDistance(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         var _loc6_:int = param3 - param1;
         var _loc7_:int = param4 - param2;
         return _loc6_ * _loc6_ + _loc7_ * _loc7_ <= param5 * param5;
      }
      
      public static function getPathDistance(param1:int, param2:int, param3:int, param4:int) : Number
      {
         var _loc5_:int = param3 - param1;
         var _loc6_:int = param4 - param2;
         return Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
      }
      
      public static function nextRandom(param1:int, param2:int) : int
      {
         return (param2 - param1) * Math.random() + param1 >> 0;
      }
      
      public static function getAngle(param1:Number, param2:Number) : Number
      {
         return Math.atan2(param1,param2) / Math.PI * 180;
      }
      
      public static function getMoveTime(param1:int, param2:int, param3:int = -1) : int
      {
         param3 = int(SceneTools.moveSpeed);
         param3 == -1 && (param3);
         var _loc4_:Number = !param1 || !param2 ? 1 : 1.4;
         return _loc4_ * param3;
      }
      
      public static function getAngleDirStep(param1:int, param2:int, param3:int, param4:int) : Point
      {
         var _loc5_:Point = new Point();
         var _loc6_:Number = getAngle(param4 - param2,param3 - param1);
         if(_loc6_ < -67.5 && _loc6_ > -112.5)
         {
            _loc5_.x = 0;
            _loc5_.y = -1;
         }
         else if(_loc6_ <= -22.5 && _loc6_ >= -67.5)
         {
            _loc5_.x = 1;
            _loc5_.y = -1;
         }
         else if(_loc6_ > -22.5 && _loc6_ < 22.5)
         {
            _loc5_.x = 1;
            _loc5_.y = 0;
         }
         else if(_loc6_ >= 22.5 && _loc6_ <= 67.5)
         {
            _loc5_.x = 1;
            _loc5_.y = 1;
         }
         else if(_loc6_ > 67.5 && _loc6_ < 112.5)
         {
            _loc5_.x = 0;
            _loc5_.y = 1;
         }
         else if(_loc6_ >= 112.5 && _loc6_ <= 157.5)
         {
            _loc5_.x = -1;
            _loc5_.y = 1;
         }
         else if(_loc6_ > 157.5 || _loc6_ < -157.5)
         {
            _loc5_.x = -1;
            _loc5_.y = 0;
         }
         else if(_loc6_ >= -157.5 && _loc6_ <= -112.5)
         {
            _loc5_.x = -1;
            _loc5_.y = -1;
         }
         return _loc5_;
      }
      
      public static function getDirForAngle(param1:int, param2:int, param3:int, param4:int) : int
      {
         var _loc5_:Number = getAngle(param4 - param2,param3 - param1);
         if(_loc5_ < -67.5 && _loc5_ > -112.5)
         {
            return 0;
         }
         if(_loc5_ <= -22.5 && _loc5_ >= -67.5)
         {
            return 1;
         }
         if(_loc5_ > -22.5 && _loc5_ < 22.5)
         {
            return 2;
         }
         if(_loc5_ >= 22.5 && _loc5_ <= 67.5)
         {
            return 3;
         }
         if(_loc5_ > 67.5 && _loc5_ < 112.5)
         {
            return 4;
         }
         if(_loc5_ >= 112.5 && _loc5_ <= 157.5)
         {
            return 5;
         }
         if(_loc5_ > 157.5 || _loc5_ < -157.5)
         {
            return 6;
         }
         if(_loc5_ >= -157.5 && _loc5_ <= 112.5)
         {
            return 7;
         }
         return 4;
      }
      
      public static function getDir(param1:int, param2:int, param3:int, param4:int) : int
      {
         var _loc5_:int = param3 - param1;
         if(_loc5_ >= 0)
         {
            return DirType.right;
         }
         return DirType.left;
      }
   }
}

