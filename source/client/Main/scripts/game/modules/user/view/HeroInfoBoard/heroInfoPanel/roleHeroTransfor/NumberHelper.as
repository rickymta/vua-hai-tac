package game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor
{
   public class NumberHelper
   {
      
      public function NumberHelper()
      {
         super();
      }
      
      public static function getRandomInt(param1:int, param2:int) : int
      {
         return Math.round(Math.random() * (param2 - param1) + param1);
      }
      
      public static function getUnitCount(param1:Number) : int
      {
         return Math.ceil(Math.log(param1) / Math.LN10);
      }
      
      public static function getNumberString(param1:Number, param2:uint = 0) : String
      {
         if(param1 - Math.floor(param1) < 0.0001)
         {
            return Math.round(param1).toString();
         }
         var _loc3_:String = param1.toString();
         if(_loc3_.indexOf(".") >= 0)
         {
            _loc3_ = _loc3_.substring(0,_loc3_.indexOf(".") + 1 + param2);
         }
         var _loc4_:String = _loc3_;
         var _loc5_:* = int(_loc3_.length - 1);
         var _loc6_:String = _loc3_.charAt(_loc5_);
         while(_loc6_ != "." && _loc5_ >= 0)
         {
            if(_loc6_ == "0")
            {
               _loc4_ = _loc4_.substring(0,_loc5_);
            }
            else
            {
               _loc5_ = -1;
            }
            _loc5_--;
            _loc6_ = _loc3_.charAt(_loc5_);
         }
         if(_loc4_.charAt(_loc4_.length - 1) == ".")
         {
            _loc4_ = _loc4_.substring(0,_loc4_.length - 1);
         }
         return _loc4_;
      }
   }
}

