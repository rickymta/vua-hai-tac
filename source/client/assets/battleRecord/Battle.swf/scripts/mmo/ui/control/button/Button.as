package mmo.ui.control.button
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   
   public class Button extends ImgButton
   {
      
      private var lbloffset:int;
      
      public function Button(param1:String = "", param2:TextFormat = null, param3:int = 120, param4:Vector.<UISkin> = null)
      {
         super(param4 || UIManager.getMultiUISkin("btn_normal"));
         this._textLabel.defaultTextFormat = param2 || TextFormatLib.format_0xFFB932_12px;
         this.text = param1;
         this._textLabel.filters = [FilterLib.glow_0x272727];
         if(Boolean($defaultWidth) && Boolean($defaultHeight))
         {
            this.setSize($defaultWidth,$defaultHeight);
         }
         else
         {
            this.width = param3;
         }
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         super.setSize(param1,param2);
         this.resTxtPos();
      }
      
      override protected function updateState(param1:int) : void
      {
         super.updateState(param1);
         var _loc2_:int = param1 == 2 ? 1 : 0;
         if(_loc2_ != this.lbloffset)
         {
            this.lbloffset = _loc2_;
            this.resTxtPos();
         }
      }
      
      override protected function resTxtPos() : void
      {
         super.resTxtPos();
         this._textLabel.y += this.lbloffset;
         this._textLabel.x += this.lbloffset;
      }
   }
}

