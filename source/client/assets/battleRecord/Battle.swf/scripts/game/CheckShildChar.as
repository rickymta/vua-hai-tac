package game
{
   public class CheckShildChar
   {
      
      private static const CHAR:String = "~|`|,|.|!|@|#|$|%|^|&|*|(|)|-|=|+|{|}|[|]|·|！|￥|——|（|）|【|】|｛|｝|……|;|:| |>|<";
      
      public function CheckShildChar()
      {
         super();
      }
      
      public static function hasShildChar(param1:String) : Boolean
      {
         var _loc2_:Array = CHAR.split("|");
         var _loc3_:Boolean = false;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(param1.indexOf(_loc2_[_loc4_]) != -1)
            {
               _loc3_ = true;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

