package game.stringformat.strategy
{
   import util.Globalization;
   
   public class RefreshPotentialFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshPotentialFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc2_:* = param1.potentiality;
         var _loc3_:int = int(param1.max);
         var _loc4_:int = 0;
         for(_loc5_ in _loc2_)
         {
            _loc4_++;
         }
         return Globalization.getString("info.3") + _loc4_ + "/" + _loc3_;
      }
   }
}

