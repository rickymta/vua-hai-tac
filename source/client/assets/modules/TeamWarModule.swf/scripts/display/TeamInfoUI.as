package display
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import modelOfTW.TeamModelOfTW;
   
   public final class TeamInfoUI extends UISprite
   {
      
      public var underSkin:UISkin;
      
      public var teamLevelAndName:Label;
      
      private var _attackIcon:UISkin;
      
      private var _defenseIcon:UISkin;
      
      private var _attackLevel:Label;
      
      private var _defenseLevel:Label;
      
      private var _isRight:Boolean = true;
      
      private var _showAttackAndDefense:Boolean;
      
      public function TeamInfoUI(param1:Boolean = false)
      {
         super();
         this._showAttackAndDefense = param1;
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.underSkin = UIManager.getUISkin("talkwordsBack");
         this.addChild(this.underSkin);
         this.teamLevelAndName = new Label("Lv.99 xx",TextFormatLib.format_0xFFB932_12px);
         this.addChild(this.teamLevelAndName);
         if(this._showAttackAndDefense)
         {
            this._attackIcon = UIManager.getUISkin("arrowboss");
            this._attackIcon.x = 54;
            this._attackIcon.y = 9;
            this.addChild(this._attackIcon);
            this._defenseIcon = UIManager.getUISkin("battleFieldShield");
            this._defenseIcon.x = 124;
            this._defenseIcon.y = 9;
            this.addChild(this._defenseIcon);
            this._attackLevel = new Label("0",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
            this.addChild(this._attackLevel);
            this._attackLevel.x = this._attackIcon.x + this._attackIcon.width + 5;
            this._attackLevel.y = this._attackIcon.y;
            this._defenseLevel = new Label("0",TextFormatLib.format_0xfff5ce_12px,[FilterLib.glow_0x272727]);
            this.addChild(this._defenseLevel);
            this._defenseLevel.x = this._defenseIcon.x + this._defenseIcon.width + 5;
            this._defenseLevel.y = this._defenseIcon.y;
            this.teamLevelAndName.x = 44;
            this.teamLevelAndName.y = 30;
         }
         else
         {
            this.teamLevelAndName.x = 44;
            this.teamLevelAndName.y = 30;
         }
      }
      
      private function removeUI() : void
      {
      }
      
      public function refresh(param1:TeamModelOfTW) : void
      {
         this.teamLevelAndName.text = "Lv." + param1.leaderLevel + "   " + param1.leaderName;
         if(this._showAttackAndDefense)
         {
            this._attackLevel.text = param1.attackLevel + "";
            this._defenseLevel.text = param1.defenLevel + "";
         }
      }
      
      public function toLeftStyle() : void
      {
         this._isRight = false;
         this.underSkin.rotationY = 180;
         this.underSkin.x = 235;
         this.teamLevelAndName.x = 54;
      }
      
      public function toRightStyle() : void
      {
         this._isRight = true;
         this.underSkin.x = 0;
         this.teamLevelAndName.x = 44;
      }
   }
}

