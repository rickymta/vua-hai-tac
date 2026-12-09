package game.modules.rideDecoration.view.component
{
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import mmo.ui.control.UISprite;
   
   public class DecorationEquipDropArea extends UISprite implements IDropable
   {
      
      public var dropCallBack:Function;
      
      public var dragOverCallBack:Function;
      
      public var dragOutCallBack:Function;
      
      public function DecorationEquipDropArea(param1:uint = 225, param2:uint = 220, param3:Number = 0)
      {
         super();
         this.graphics.beginFill(16777215,param3);
         this.graphics.drawRect(0,0,param1,param2);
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
         var _loc4_:DragDecorationIcon = null;
         switch(param1)
         {
            case DragManager.DROP:
               if(Boolean(param2.sourceSp) && param2.sourceSp is DragDecorationIcon)
               {
                  _loc4_ = param2.sourceSp as DragDecorationIcon;
                  this.dropCallBack && this.dropCallBack(_loc4_);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
               break;
            case DragManager.OVER:
               if(Boolean(param2.sourceSp) && param2.sourceSp is DragDecorationIcon)
               {
                  _loc4_ = param2.sourceSp as DragDecorationIcon;
                  this.dragOverCallBack && this.dragOverCallBack(_loc4_);
               }
               break;
            case DragManager.OUT:
               if(Boolean(param2.sourceSp) && param2.sourceSp is DragDecorationIcon)
               {
                  this.dragOutCallBack && this.dragOutCallBack();
               }
         }
      }
   }
}

