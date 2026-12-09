package game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class SkillItemOfLearnPage extends UISprite
   {
      
      public var skillName:Label;
      
      public var skill:SkillButton;
      
      private var _skillid:int;
      
      public function SkillItemOfLearnPage()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.skillName = new Label(Globalization.getString("hero.27"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.addChild(this.skillName);
         this.skillName.maxChars = 4;
         this.skill = new SkillButton();
         this.skill.y = 30;
         this.addChild(this.skill);
         this.graphics.beginFill(16777215,0);
         this.graphics.drawRect(0,0,52,52);
         this.graphics.endFill();
      }
      
      private function removeUI() : void
      {
      }
      
      public function get skillid() : int
      {
         return this._skillid;
      }
      
      public function set skillid(param1:int) : void
      {
         this._skillid = param1;
      }
      
      public function set bimapGray(param1:Boolean) : void
      {
         if(param1)
         {
            this.skill.image.filters = [];
         }
         else
         {
            this.skill.image.filters = [FilterLib.enbaleFilter];
         }
      }
   }
}

