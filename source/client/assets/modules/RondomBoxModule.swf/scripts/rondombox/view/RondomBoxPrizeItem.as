package rondombox.view
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class RondomBoxPrizeItem extends ItemRender
   {
      
      private var iconParent:DisplayObjectContainer;
      
      public function RondomBoxPrizeItem()
      {
         super();
         addChild(this.iconParent = new Sprite());
         this.iconParent.x = 5;
         this.iconParent.y = 3;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         var _loc3_:Slot = new Slot();
         var _loc4_:SlotTemplete = new SlotTemplete();
         _loc4_.tempID = param1.id;
         _loc3_.setItem(_loc4_);
         while(this.iconParent.numChildren)
         {
            this.iconParent.removeChildAt(0);
         }
         this.iconParent.addChild(_loc3_);
      }
   }
}

