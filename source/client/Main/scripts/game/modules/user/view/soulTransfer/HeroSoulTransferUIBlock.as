package game.modules.user.view.soulTransfer
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HeroSoulTransferUIBlock extends UISprite
   {
      
      private var uiskin:UISkin;
      
      private var _label:Label;
      
      public function HeroSoulTransferUIBlock()
      {
         super();
         this.uiskin = UIManager.getUISkin("propertyLabelBackSkin");
         this.uiskin.width = 63;
         this.addChild(this.uiskin);
         this._label = new Label(Globalization.getString("trainHero.6"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this._label.y = 3;
         this.addChild(this._label);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.uiskin.width = param1;
         this.uiskin.height = param2;
         this._label.x = (this.uiskin.width - this.label.getWidth()) / 2;
      }
      
      public function set text(param1:String) : void
      {
         this._label.text = param1;
         if(this.uiskin.rotationY == -180)
         {
            this._label.x = -this.uiskin.width / 2 + (this.uiskin.width - this.label.getWidth()) / 2;
         }
         else
         {
            this._label.x = this.uiskin.x + (this.uiskin.width - this.label.getWidth()) / 2;
         }
      }
      
      public function get label() : Label
      {
         return this._label;
      }
      
      public function directionToLeft() : void
      {
         this.uiskin.rotationY = -180;
         this.uiskin.x = 43;
      }
   }
}

