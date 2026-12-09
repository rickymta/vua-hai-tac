package game.stringformat.strategy
{
   import game.items.framework.items.DevilFruit;
   import game.items.framework.templates.Template_DevilFruit;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   
   public class FruitFine_propertyListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function FruitFine_propertyListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc3_:Template_DevilFruit = null;
         var _loc7_:IAffix = null;
         var _loc2_:String = "";
         var _loc4_:int = 0;
         if(param1 is DevilFruit)
         {
            _loc3_ = Template_DevilFruit(DevilFruit(param1).template);
            _loc4_ = DevilFruit(param1).evo_level;
         }
         else
         {
            _loc3_ = Template_DevilFruit(param1);
         }
         var _loc5_:int = _loc3_.fine_property_num + 1;
         var _loc6_:Number = 0;
         var _loc8_:uint = 1;
         while(_loc8_ < _loc5_)
         {
            _loc6_ = _loc3_["fine_value" + _loc8_] + _loc4_ * _loc3_.getFineLv_addValue(_loc8_);
            _loc7_ = AffixManager.creatAffix(_loc3_["fine_property" + _loc8_],_loc6_);
            _loc2_ += "" + _loc7_.print() + "\n";
            _loc8_++;
         }
         return _loc2_;
      }
   }
}

