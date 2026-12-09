package mmo.ui.control
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class ClickOutEventUISprite extends UISprite
   {
      
      public static const CLICK_OUT_SIDE:String = "clickOutSide";
      
      private var _regStage:Boolean;
      
      public function ClickOutEventUISprite()
      {
         super();
         this.addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         if(this._regStage)
         {
            this._regStage = false;
            stage.removeEventListener(MouseEvent.CLICK,this.onClick,true);
            stage.removeEventListener(MouseEvent.CLICK,this.onClickSelf);
         }
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         if(hasEventListener(CLICK_OUT_SIDE))
         {
            this._regStage = true;
            stage.addEventListener(MouseEvent.CLICK,this.onClick,true,1000);
            stage.addEventListener(MouseEvent.CLICK,this.onClickSelf);
         }
      }
      
      private function onClickSelf(param1:MouseEvent) : void
      {
         if(param1.target == stage)
         {
            dispatchEvent(new Event(CLICK_OUT_SIDE));
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         contains(param1.target as DisplayObject) || dispatchEvent(new Event(CLICK_OUT_SIDE));
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         if(Boolean(param1 == CLICK_OUT_SIDE) && Boolean(stage) && !this._regStage)
         {
            this._regStage = true;
            stage.addEventListener(MouseEvent.CLICK,this.onClick,true);
            stage.addEventListener(MouseEvent.CLICK,this.onClickSelf);
         }
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         if(Boolean(param1 == CLICK_OUT_SIDE) && Boolean(stage) && !this._regStage)
         {
            this._regStage = false;
            stage.removeEventListener(MouseEvent.CLICK,this.onClick);
            stage.removeEventListener(MouseEvent.CLICK,this.onClickSelf);
         }
         super.removeEventListener(param1,param2,param3);
      }
   }
}

