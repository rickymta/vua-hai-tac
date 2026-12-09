package application.view.battleInfo.HeroPropertyPanel.property
{
   import application.model.BattleItemFactory;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.TreasureSuitProperty;
   import game.items.framework.items.Item;
   import game.items.framework.items.TreasureItem;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class TreasureInfoItem extends ItemRender
   {
      
      public var iconElement:Slot;
      
      public function TreasureInfoItem()
      {
         super();
         this.iconElement = addChild(new Slot()) as Slot;
         this.iconElement.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this.iconElement.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         var _loc3_:game.items.framework.items.Item = BattleItemFactory.creatItem(param1,false,false);
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.item = _loc3_;
         this.iconElement.setItem(_loc4_,false,false,false,false);
      }
      
      private function onTreasureMouseOver(param1:MouseEvent) : void
      {
         if(CurrentSelectHeroUtil.currentSelectedHeroInfoModel == null)
         {
            return;
         }
         var _loc2_:Slot = param1.currentTarget as Slot;
         if(!_loc2_.slotItem)
         {
            return;
         }
         var _loc3_:TreasureItem = (_loc2_.slotItem as SlotItem).item as TreasureItem;
         var _loc4_:Point = new Point(param1.currentTarget.x,param1.currentTarget.y);
         TreasureSuitProperty.showTreasureSuit(_loc3_,CurrentSelectHeroUtil.currentSelectedHeroInfoModel.id,_loc4_,_loc2_);
      }
      
      private function onTreasureMouseOut(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
   }
}

