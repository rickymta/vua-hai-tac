package prize.view.ui.listUnit
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ChallengeUI extends UISprite
   {
      
      private var _iconBg:UISkin;
      
      public var armyIcon:Icon;
      
      public var startNum:Label;
      
      public var challengeStar:UISkin;
      
      public var defeatNum:Label;
      
      public var armyId:int;
      
      public function ChallengeUI()
      {
         super();
         this._iconBg = UIManager.getUISkin("formation_bg");
         this._iconBg.x = 8;
         this.addChild(this._iconBg);
         this.armyIcon = new Icon();
         this.armyIcon.x = 8;
         this.addChild(this.armyIcon);
         this.startNum = new Label("",TextFormatLib.format_0xffb932_12px_verdana,null,true);
         this.startNum.y = 32;
         this.addChild(this.startNum);
         this.challengeStar = UIManager.getUISkin("star");
         this.challengeStar.x = 37;
         this.challengeStar.y = 29;
         this.addChild(this.challengeStar);
         this.defeatNum = new Label("",TextFormatLib.format_0xffb932_12px_verdana,null,true);
         this.defeatNum.y = 51;
         this.defeatNum.autoSize = "center";
         this.defeatNum.width = 66;
         this.addChild(this.defeatNum);
      }
   }
}

