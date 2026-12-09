package blacksmith.ui.gemRefresh
{
   import blacksmith.mc.ViewPropertyMc;
   import blacksmith.ui.refresh.RefreshViewPropertyBase;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   
   public class GemPropertyViewWin extends RefreshViewPropertyBase
   {
      
      public static const NAME:String = "blacksmith.ui.gem.GemPropertyViewWin";
      
      public function GemPropertyViewWin()
      {
         super();
      }
      
      override public function setSmithProperty(param1:Item) : void
      {
         var _loc8_:ViewPropertyMc = null;
         var _loc9_:Array = null;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:Template_Gem = param1.template as Template_Gem;
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = param1;
         itemSlot.setItem(_loc3_);
         itemName.htmlText = StringUtil.substitute("{0} <font color=\'#00ff00\'>+{1}</font>",param1.name,Gem(param1).level);
         var _loc4_:int = int(_loc2_.max_sealLayer);
         var _loc5_:Array = _loc2_.viewProperties;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc8_ = new ViewPropertyMc();
            _loc9_ = _loc5_[_loc7_].split("|");
            _loc8_.setPropetyData(_loc7_ + 1,_loc9_);
            _loc8_.y = _loc6_;
            _loc6_ = _loc8_.y + _loc8_.height + 4;
            propertyLayer.addChild(_loc8_);
            _loc7_++;
         }
      }
   }
}

