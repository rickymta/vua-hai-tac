package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class HeroPreciouseBlock extends UISprite
   {
      
      private var titleSkin:UISkin;
      
      public var titleLabel:Label;
      
      private var backSkin:UISkin;
      
      public function HeroPreciouseBlock(param1:UISkin = null, param2:TextFormat = null, param3:GlowFilter = null)
      {
         if(param1 == null)
         {
            this.backSkin = UIManager.getUISkin("bg_hero_normal");
         }
         else
         {
            this.backSkin = param1;
         }
         this.addChild(this.backSkin);
         this.titleSkin = UIManager.getUISkin("title_bg");
         this.addChild(this.titleSkin);
         if(param2 == null)
         {
            param2 = TextFormatLib.format_0xFFB932_12px;
         }
         if(param3 == null)
         {
            param3 = FilterLib.glow_0x272727;
         }
         this.titleLabel = new Label("aaaaa",param2,[param3]);
         this.addChild(this.titleLabel);
         this.setSize(165,82);
         super();
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         if(this.backSkin)
         {
            this.backSkin.width = param1;
            this.backSkin.height = param2;
         }
         if(this.titleSkin)
         {
            this.titleSkin.width = this.titleLabel.width * 2;
            this.titleSkin.y = -this.titleSkin.height / 2;
         }
         if(this.titleLabel)
         {
            this.titleLabel.y = this.titleSkin.y + 7;
            this.titleLabel.x = (param1 - this.titleLabel.width) / 2;
            if(this.titleSkin)
            {
               this.titleSkin.x = this.titleLabel.x - 10 - this.titleLabel.width;
            }
         }
      }
      
      public function setTitle(param1:String) : void
      {
         if(this.titleLabel)
         {
            this.titleLabel.text = param1;
            if(this.backSkin)
            {
               this.titleLabel.x = (this.backSkin.width - this.titleLabel.width) / 2;
            }
            else
            {
               this.titleLabel.x = (this.width - this.titleLabel.width) / 2;
            }
            this.titleSkin.width = this.titleLabel.width + 20;
            this.titleLabel.x = (this.backSkin.width - this.titleLabel.width) / 2;
            this.titleSkin.x = this.titleLabel.x - 10;
         }
      }
   }
}

