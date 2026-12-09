package prize.view.ui.listUnit
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class AppraiseUI extends UISprite
   {
      
      private var _appraiseBg:UISkin;
      
      public var starNum:Label;
      
      public var appraiseStar:UISkin;
      
      public var armyName:Label;
      
      public var appraise:UISkin;
      
      public var armyId:int;
      
      public function AppraiseUI(param1:String)
      {
         super();
         this._appraiseBg = UIManager.getUISkin("descBorder");
         this._appraiseBg.width = 160;
         this._appraiseBg.height = 23;
         this.addChild(this._appraiseBg);
         this.starNum = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.starNum.x = 2;
         this.starNum.y = 2;
         this.addChild(this.starNum);
         this.appraiseStar = UIManager.getUISkin("star");
         this.addChild(this.appraiseStar);
         this.armyName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.armyName.y = 2;
         this.addChild(this.armyName);
         this.appraise = UIManager.getUISkin(param1);
         this.appraise.x = 148 - this.appraise.x - 8;
         this.appraise.y = 3;
         this.addChild(this.appraise);
      }
   }
}

