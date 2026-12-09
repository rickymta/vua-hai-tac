package game.stringformat.strategy
{
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   
   public class RefreshPotentialListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshPotentialListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc3_:String = null;
         var _loc4_:IAffix = null;
         var _loc2_:String = "";
         for(_loc3_ in param1)
         {
            _loc4_ = AffixManager.creatAffix(int(_loc3_),param1[_loc3_]);
            _loc2_ += _loc4_.print() + "\n";
         }
         return _loc2_;
      }
   }
}

