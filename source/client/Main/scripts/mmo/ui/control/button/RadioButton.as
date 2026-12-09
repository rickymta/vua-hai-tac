package mmo.ui.control.button
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   
   public class RadioButton extends GpButton
   {
      
      private var _selRadioId:int = 0;
      
      private var _gap:int = 4;
      
      public function RadioButton(param1:String, param2:TextFormat = null, param3:String = null, param4:Boolean = false, param5:Vector.<UISkin> = null, param6:Boolean = false)
      {
         super(param5 || UIManager.getMultiUISkin("btn_radio2"),param3,param4);
         this._textLabel.defaultTextFormat = param2 || TextFormatLib.white_14px;
         this.setRadioText(param1,param6);
      }
      
      public function setRadioText(param1:String, param2:Boolean = true) : void
      {
         if(param2)
         {
            this._textLabel.htmlText = param1;
            this.htmlText = param1;
         }
         else
         {
            this._textLabel.text = param1;
            this.text = param1;
         }
      }
      
      override protected function resTxtPos() : void
      {
         this._textLabel.x = this.skin.width + this._gap;
         this._textLabel.y = this.skin.height - this._textLabel.height >> 1;
      }
      
      public function get selRadioId() : int
      {
         return this._selRadioId;
      }
      
      public function set selRadioId(param1:int) : void
      {
         this._selRadioId = param1;
      }
      
      public function set gap(param1:int) : void
      {
         this._gap = param1;
         this.resTxtPos();
      }
   }
}

