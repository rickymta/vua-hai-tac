package util
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextFormat;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public function createLabel(param1:String, param2:Number, param3:Number, param4:Number, param5:DisplayObjectContainer, param6:* = "left", param7:TextFormat = null, param8:Array = null, param9:Boolean = false, param10:Boolean = false) : Label
   {
      param7 = param7 ? param7 : TextFormatLib.format_0xFFB932_12px;
      param8 = param8 ? param8 : [FilterLib.glow_0x272727];
      var _loc11_:Label = new Label("",param7,param8);
      _loc11_.autoSize = param6;
      param10 && (_loc11_.wordWrap = param10);
      param9 && (_loc11_.multiline = param9);
      _loc11_.x = param2;
      _loc11_.y = param3;
      param4 && (_loc11_.width = param4);
      _loc11_.text = param1;
      param5 && param5.addChild(_loc11_);
      return _loc11_;
   }
}

