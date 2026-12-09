package game.modules.world.view.tips
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class WorldMapItemTips extends UISprite
   {
      
      public static var instance:WorldMapItemTips = new WorldMapItemTips();
      
      private var bgSkin:UISkin;
      
      private var label:TextField;
      
      public function WorldMapItemTips()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.bgSkin = UIManager.getUISkin("pane_tips");
         addChild(this.bgSkin);
         this.filters = [FilterLib.drop_shadow];
         this.label = new TextField();
         this.addChild(this.label);
         this.label.defaultTextFormat = TextFormatLib.white_12px;
         this.label.filters = [FilterLib.glow_soft];
         this.label.autoSize = "left";
         this.label.x = 7;
         this.label.y = 7;
      }
      
      public function showText(param1:String, param2:Number, param3:Number) : void
      {
         this.setText(param1);
         this.resetPos(param2,param3);
      }
      
      private function resetPos(param1:Number, param2:Number) : void
      {
         Core.topView.addChild(this);
         this.x = param1;
         this.y = param2;
         if(this.y + this.height > Core.stgH)
         {
            this.y = Core.stgH - this.height;
         }
         if(this.x + this.width > Core.stgW)
         {
            this.x = Core.stgW - this.width;
         }
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
      }
      
      private function setText(param1:String) : void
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
         this.bgSkin.setSize(this.label.width + 15,this.label.height + 15);
      }
      
      public function hide() : void
      {
         this.parent && this.parent.removeChild(this);
      }
   }
}

