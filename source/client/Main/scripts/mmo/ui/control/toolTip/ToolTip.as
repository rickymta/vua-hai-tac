package mmo.ui.control.toolTip
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class ToolTip extends UISprite
   {
      
      public var label:TextField;
      
      private var bgSkin:UISkin;
      
      public var target:Object;
      
      public function ToolTip(param1:String)
      {
         super();
         this.bgSkin = UIManager.getUISkin("info_bg");
         addChild(this.bgSkin);
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.filters = [FilterLib.drop_shadow];
         this.label = new TextField();
         this.addChild(this.label);
         this.label.defaultTextFormat = TextFormatLib.white_12px;
         this.label.filters = [FilterLib.glow_soft];
         this.label.x = 7;
         this.label.y = 7;
         this.label.autoSize = "left";
         this.setText(param1);
      }
      
      public function setText(param1:String) : void
      {
         this.label.wordWrap = false;
         this.label.multiline = false;
         this.label.text = param1;
         var _loc2_:TextFormat = this.label.defaultTextFormat;
         if(this.label.width >= 180)
         {
            this.label.width = 180;
            this.label.wordWrap = true;
            this.label.multiline = true;
            _loc2_.leading = 2;
         }
         else
         {
            _loc2_.leading = 0;
         }
         this.label.setTextFormat(_loc2_);
         this.label.htmlText = param1;
         this.bgSkin.setSize(this.label.textWidth + 15,this.label.height + 15);
      }
   }
}

