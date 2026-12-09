package game.stringformat.strategy
{
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.xmlParsers.affix.AffixManager;
   
   public class GemPrintInfoList extends AbstractStringFormatStrategy
   {
      
      public function GemPrintInfoList()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Gem = null;
         var _loc6_:Template_Gem = null;
         var _loc7_:Object = null;
         var _loc8_:* = undefined;
         var _loc2_:String = "";
         for each(_loc5_ in param1)
         {
            _loc6_ = Template_Gem(ItemManager.getInstance().getItemTemplate(_loc5_.itemTemplateID.toString()));
            _loc7_ = _loc5_.gemPrintProperties;
            for(_loc8_ in _loc7_)
            {
               _loc3_ = int(_loc8_);
               _loc4_ = int(_loc7_[_loc8_]);
               _loc2_ += "<font color=\'" + this.parseColor(_loc6_.quality) + "\'>" + AffixManager.creatAffix(_loc3_,_loc4_).print() + "</font>\n";
            }
         }
         return _loc2_;
      }
      
      private function parseColor(param1:int) : String
      {
         var _loc2_:int = int(ItemQualityInfo.getQualityColor(param1));
         return "#" + _loc2_.toString(16);
      }
   }
}

