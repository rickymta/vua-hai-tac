package cardActivity.view.ui
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.GpButton;
   import mmo.ui.control.label.Label;
   
   public class CardListBtn extends GpButton
   {
      
      private var _checkTextFormat:TextFormat = TextFormatLib.format_0xFFB932_12px;
      
      private var _normalTextFormat:TextFormat = TextFormatLib.format_0xFFF5CE_12px;
      
      public var cardId:int;
      
      public var cardName:String;
      
      public var _NumTxtLb:Label;
      
      public function CardListBtn(param1:String, param2:Vector.<UISkin>, param3:String = null)
      {
         super(param2,param3);
         this._textLabel.defaultTextFormat = TextFormatLib.format_0xFFF5CE_12px;
         this._textLabel.filters = [FilterLib.glow_0x272727];
         this.text = param1;
         this._NumTxtLb = new Label("",TextFormatLib.format_0xFFED89_12px);
         addChild(this._NumTxtLb);
         this._NumTxtLb.x = 50;
         this._NumTxtLb.y = 17;
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      override protected function resTxtPos() : void
      {
         this._textLabel.x = this.skin.width - this._textLabel.width >> 1;
      }
      
      public function set checkTextFormat(param1:TextFormat) : void
      {
         this._checkTextFormat = param1;
         this.updateTextFormat();
      }
      
      public function set normalTextFormat(param1:TextFormat) : void
      {
         this._normalTextFormat = param1;
         this.updateTextFormat();
      }
      
      private function updateTextFormat() : void
      {
         if(this._isCheck)
         {
            textFormat = this._checkTextFormat;
         }
         else
         {
            textFormat = this._normalTextFormat;
         }
      }
      
      public function set offsetY(param1:int) : void
      {
         this._textLabel.y = param1;
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         var _loc3_:int = int(getCurState());
         super.setSize(param1,param2);
         this.skin.bitmapData = this.skinArr[_loc3_].bitmapData;
         this.resTxtPos();
      }
      
      override protected function turnOn(param1:Boolean = true) : void
      {
         super.turnOn();
         this.updateTextFormat();
      }
      
      override protected function turnOff(param1:Boolean = true) : void
      {
         super.turnOff();
         this.updateTextFormat();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(this._isCheck)
         {
            return;
         }
      }
   }
}

