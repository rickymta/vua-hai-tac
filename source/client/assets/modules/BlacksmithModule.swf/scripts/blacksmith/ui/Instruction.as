package blacksmith.ui
{
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class Instruction extends Sprite
   {
      
      private var _head:Shape;
      
      private var _title:Label;
      
      private var _info:Label;
      
      public function Instruction()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.setSize(375,66);
         addChild(_loc1_);
         this._title = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this._title.autoSize = "center";
         this._title.x = 0;
         this._title.y = 0;
         this._title.width = 375;
         addChild(this._title);
         this._info = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         var _loc2_:TextFormat = this._info.defaultTextFormat;
         _loc2_.leading = 4;
         this._info.defaultTextFormat = _loc2_;
         this._info.x = 19;
         this._info.y = 43;
         addChild(this._info);
      }
      
      public function setTile(param1:String, param2:String = "top") : void
      {
         this._title.htmlText = param1;
         if(param2 == "top")
         {
            this._title.autoSize = "center";
            this._title.x = 0;
            this._title.y = 0;
            this._title.width = 375;
         }
         else
         {
            this._title.autoSize = "left";
            this._title.x = 5;
            this._title.y = 25;
            this._title.width = 68;
         }
      }
      
      public function setInfo(param1:String, param2:String = "top") : void
      {
         this._info.htmlText = param1;
         if(param2 == "top")
         {
            this._info.x = 19;
            this._info.y = 23;
         }
         else
         {
            this._info.x = 86;
            this._info.y = 6;
         }
      }
   }
}

