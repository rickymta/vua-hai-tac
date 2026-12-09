package application.view.battleInfo.HeroPropertyPanel.property
{
   import application.model.BattleItemFactory;
   import game.items.framework.items.Item;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class ElementInfoItem extends ItemRender
   {
      
      public var iconElement:Slot;
      
      public function ElementInfoItem()
      {
         super();
         this.iconElement = addChild(new Slot()) as Slot;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         var _loc3_:Item = BattleItemFactory.creatItem(param1,false,false);
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.item = _loc3_;
         this.iconElement.setItem(_loc4_,false,false,false,false);
      }
   }
}

