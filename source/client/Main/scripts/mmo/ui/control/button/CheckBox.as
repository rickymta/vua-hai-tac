package mmo.ui.control.button
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   
   public class CheckBox extends SwitchButton
   {
      
      private var _position:int;
      
      public function CheckBox(param1:String, param2:TextFormat = null, param3:Vector.<UISkin> = null, param4:int = 0)
      {
         this._position = param4;
         super(param3 ? param3 : UIManager.getMultiUISkin("btn_check"));
         this._textLabel.defaultTextFormat = param2 || TextFormatLib.white_14px;
         this.text = param1;
      }
      
      override protected function resTxtPos() : void
      {
         if(this._position == 0)
         {
            this._textLabel.x = this.skin.width + 2;
            this._textLabel.y = this.skin.height - this._textLabel.height >> 1;
         }
         else if(this._position == 1)
         {
            this.skin.x = this._textLabel.width + 2;
            this.skin.y = (this._textLabel.textHeight - this.skin.height >> 1) + 3;
         }
      }
   }
}

