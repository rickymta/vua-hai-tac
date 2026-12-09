package game.stringformat.strategy
{
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Gem;
   
   public class RefreshGemNameListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshGemNameListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc3_:* = undefined;
         var _loc4_:Template_Gem = null;
         var _loc5_:int = 0;
         var _loc2_:String = "";
         for(_loc3_ in param1)
         {
            _loc2_ += "<p align=\'left\'>";
            _loc4_ = Template_Gem(ItemManager.getInstance().getItemTemplate(param1[_loc3_].itemTemplateID.toString()));
            _loc5_ = _loc4_.numProperties + 1;
            _loc2_ += _loc4_.name + "\n";
            _loc2_ += "</p>";
         }
         return _loc2_;
      }
   }
}

