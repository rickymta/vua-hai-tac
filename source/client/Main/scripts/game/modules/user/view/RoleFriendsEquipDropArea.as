package game.modules.user.view
{
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.SlotItem;
   
   public class RoleFriendsEquipDropArea extends UISprite implements IDropable
   {
      
      public var dropCallBack:Function;
      
      public var dragOverCallBack:Function;
      
      public var dragOutCallBack:Function;
      
      public var WIDTH_AREA:uint = 225;
      
      public var HEIGHT_AREA:uint = 220;
      
      public function RoleFriendsEquipDropArea(param1:uint = 225, param2:uint = 220, param3:Number = 0)
      {
         super();
         this.WIDTH_AREA = param1;
         this.HEIGHT_AREA = param2;
         this.graphics.beginFill(16777215,param3);
         this.graphics.drawRect(0,0,this.WIDTH_AREA,this.HEIGHT_AREA);
         this.graphics.endFill();
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.width = param1;
         this.height = param2;
      }
      
      override public function set width(param1:Number) : void
      {
         this.WIDTH_AREA = param1;
         this.graphics.beginFill(16777215,0);
         this.graphics.drawRect(0,0,param1,this.HEIGHT_AREA);
         this.graphics.endFill();
      }
      
      override public function set height(param1:Number) : void
      {
         this.HEIGHT_AREA = param1;
         this.graphics.beginFill(16777215,0);
         this.graphics.drawRect(0,0,this.WIDTH_AREA,param1);
         this.graphics.endFill();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.dropCallBack = null;
         this.dragOverCallBack = null;
         this.dragOverCallBack = null;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:int = 0;
         switch(param1)
         {
            case DragManager.DROP:
               if(Boolean(param2.data) && param2.data is IBaseSlotItem)
               {
                  _loc4_ = param2.data as SlotItem;
                  this.dropCallBack && this.dropCallBack(_loc4_);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
               break;
            case DragManager.OVER:
               if(Boolean(param2.data) && param2.data is IBaseSlotItem)
               {
                  _loc4_ = param2.data as SlotItem;
                  this.dragOverCallBack && this.dragOverCallBack(_loc4_);
               }
               break;
            case DragManager.OUT:
               if(Boolean(param2.data) && param2.data is IBaseSlotItem)
               {
                  this.dragOutCallBack && this.dragOutCallBack(_loc4_);
               }
         }
      }
   }
}

