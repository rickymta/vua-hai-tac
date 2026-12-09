package mmo.ui.control.input
{
   import flash.events.KeyboardEvent;
   import flash.text.TextFieldType;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class InputModel extends UISprite
   {
      
      protected var label:Label;
      
      protected var _textFilter:Array;
      
      public function InputModel()
      {
         super();
         this.label.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this.label.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
      }
      
      override public function dispose() : void
      {
         this.label.removeEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this.label.removeEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         super.dispose();
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(param1)
         {
            this.label.type = TextFieldType.INPUT;
         }
         else
         {
            this.label.type = TextFieldType.DYNAMIC;
         }
      }
      
      public function set maxChars(param1:uint) : void
      {
         this.label.maxChars = param1;
      }
      
      public function set textFilters(param1:Array) : void
      {
         if(this._textFilter == param1)
         {
            return;
         }
         this._textFilter = param1;
         this.label.filters = this._textFilter;
      }
      
      public function get textFilters() : Array
      {
         return this._textFilter;
      }
   }
}

