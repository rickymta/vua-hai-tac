package game.stringformat.strategy
{
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_ShipEquipment;
   import game.modules.chat.msgInfo.MessageReceive;
   
   public class RefreshGetItemListFormatStrategy extends AbstractStringFormatStrategy
   {
      
      public function RefreshGetItemListFormatStrategy()
      {
         super();
      }
      
      override public function format(param1:*) : String
      {
         var _loc6_:uint = 0;
         var _loc7_:String = null;
         var _loc9_:IBasicInterface = null;
         var _loc2_:int = param1.getItemsNum + 1;
         var _loc3_:String = "";
         var _loc4_:String = "";
         var _loc5_:String = "";
         var _loc8_:int = 1;
         while(_loc8_ < _loc2_)
         {
            _loc9_ = ItemManager.getInstance().getItemTemplate(param1["resID" + _loc8_]);
            if(_loc9_ is Template_Equipment || _loc9_ is Template_ShipEquipment)
            {
               _loc6_ = ItemQualityInfo.getQualityColor(_loc9_.quality);
               _loc7_ = MessageReceive.parseColor(_loc6_);
               _loc3_ += _loc9_.name + " ";
               if(param1["num" + _loc8_] > 1)
               {
                  _loc3_ += "* " + param1["num" + _loc8_];
               }
               _loc3_ = "<font color=\'" + _loc7_ + "\'>" + _loc3_ + "</font>";
               _loc3_ += "\n";
            }
            else
            {
               _loc4_ += _loc9_.name + " ";
               if(param1["num" + _loc8_] > 1)
               {
                  _loc4_ += "* " + param1["num" + _loc8_];
               }
               _loc4_ += "\n";
            }
            _loc8_++;
         }
         return _loc5_ + (_loc3_ + "<font color=\'#ffcc00\'>" + _loc4_ + "</font>");
      }
   }
}

