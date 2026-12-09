package game.modules.user.view.HeroInfoBoard
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HeroInfoPanelBlockBackSkin extends UISprite
   {
      
      public var tile:Label;
      
      private var skin:UISkin;
      
      private var skinName:String = "pane_bg";
      
      public function HeroInfoPanelBlockBackSkin(param1:String = null)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         if(param1 != null)
         {
            this.skinName = param1;
         }
         this.addUI();
      }
      
      public function set tileString(param1:String) : void
      {
         this.tile.text = param1;
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.tile.width = param1;
         this.tile.y = 2;
         this.skin.setSize(param1,param2);
      }
      
      override public function set width(param1:Number) : void
      {
         super.width = param1;
         if(this.tile)
         {
            this.tile.width = param1;
         }
      }
      
      private function addUI() : void
      {
         this.skin = UIManager.getUISkin(this.skinName);
         this.addChild(this.skin);
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.align = "center";
         this.tile = new Label(Globalization.getString("trainHero.5"),TextFormatLib.format_0xEBCE82_12px_center,[FilterLib.glow_0x272727],false);
         this.tile.defaultTextFormat = _loc1_;
         this.addChild(this.tile);
      }
      
      private function removeUI() : void
      {
      }
   }
}

