package game.stringformat.strategy
{
   public class RefreshPotentialAddtionListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshPotentialAddtionListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc6_:String = null;
         var _loc2_:String = "";
         var _loc3_:uint = 0;
         var _loc4_:Object = param1.add;
         var _loc5_:Object = param1.src;
         for(_loc6_ in _loc5_)
         {
            if(_loc4_[_loc6_] != undefined)
            {
               if(int(_loc4_[_loc6_]) == 0)
               {
                  _loc2_ += "<font color=\'#44ff55\'>+" + _loc4_[_loc6_] + "</font>\n";
               }
               else
               {
                  if(int(_loc4_[_loc6_]) < 0)
                  {
                     _loc2_ += "<font color=\'#f13f53\'>- " + Math.abs(_loc4_[_loc6_]) + "</font> :]\n";
                  }
                  else
                  {
                     _loc2_ += "<font color=\'#44ff55\'>+" + _loc4_[_loc6_] + "</font> :)\n";
                  }
                  _loc3_++;
               }
            }
         }
         return _loc2_;
      }
   }
}

