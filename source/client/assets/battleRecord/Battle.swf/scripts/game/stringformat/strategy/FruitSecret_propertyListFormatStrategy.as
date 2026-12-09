package game.stringformat.strategy
{
   import game.items.framework.items.DevilFruit;
   import game.items.framework.templates.Template_DevilFruit;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FruitSecret_propertyListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function FruitSecret_propertyListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc2_:DevilFruit = param1.item;
         var _loc3_:Template_DevilFruit = param1.temp;
         var _loc4_:String = "";
         var _loc5_:Array = _loc3_.mist_level_limit;
         var _loc6_:int = int(_loc3_.mist_level_limit.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            if(Boolean(_loc2_) && _loc2_.evo_level >= _loc3_.mist_level_limit[_loc7_])
            {
               _loc4_ += _loc3_["mist_dem" + (_loc7_ + 1)] + "\n";
            }
            else
            {
               _loc4_ += StringUtil.substitute(Globalization.getString("finestrength.1"),_loc3_.mist_level_limit[_loc7_]) + "\n";
            }
            _loc4_ += "</font>";
            _loc7_++;
         }
         return _loc4_;
      }
   }
}

