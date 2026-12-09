package team.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class TeamMopupAttackItem extends ItemRender
   {
      
      private var bg:UISkin;
      
      private var goodsId:int;
      
      private var iconParent:DisplayObjectContainer;
      
      public function TeamMopupAttackItem()
      {
         super();
         this.iconParent = addChild(new Sprite()) as DisplayObjectContainer;
         this.iconParent.x = 0;
         this.iconParent.y = 0;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1);
         this.goodsId = int(param1);
         var _loc3_:Slot = new Slot();
         var _loc4_:SlotTemplete = new SlotTemplete();
         _loc4_.tempID = this.goodsId;
         _loc3_.setItem(_loc4_);
         while(this.iconParent.numChildren)
         {
            this.iconParent.removeChildAt(0);
         }
         this.iconParent.addChild(_loc3_);
      }
   }
}

