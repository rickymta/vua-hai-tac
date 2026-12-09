package consumptiontotalmodule.mvc.view.components
{
   import flash.text.TextFormat;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class DataButton extends Button
   {
      
      private var _data:Object;
      
      public function DataButton(param1:String = "", param2:TextFormat = null, param3:int = 120, param4:Vector.<UISkin> = null)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
      }
   }
}

