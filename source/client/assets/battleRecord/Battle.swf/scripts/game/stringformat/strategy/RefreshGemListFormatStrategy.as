package game.stringformat.strategy
{
   import game.items.ItemManager;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   
   public class RefreshGemListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshGemListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc3_:Gem = null;
         var _loc4_:Template_Gem = null;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         var _loc8_:IAffix = null;
         var _loc9_:String = null;
         var _loc2_:String = "";
         for each(_loc3_ in param1)
         {
            _loc2_ += "<p align=\'left\'>";
            _loc4_ = Template_Gem(ItemManager.getInstance().getItemTemplate(_loc3_.itemTemplateID.toString()));
            _loc5_ = _loc4_.numProperties + 1;
            _loc6_ = 1;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = _loc4_["value" + _loc6_] + _loc4_["property" + _loc6_ + "_grow"] * (_loc3_.level - 1);
               _loc8_ = AffixManager.creatAffix(_loc4_["property" + _loc6_],_loc7_);
               _loc9_ = _loc8_.print();
               _loc2_ += _loc9_ + "\n";
               _loc6_++;
            }
            _loc2_ += "</p>";
         }
         return _loc2_;
      }
   }
}

