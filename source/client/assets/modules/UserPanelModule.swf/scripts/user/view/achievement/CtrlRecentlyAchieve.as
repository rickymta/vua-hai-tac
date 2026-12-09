package user.view.achievement
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class CtrlRecentlyAchieve extends UISprite
   {
      
      public var cIco:CtrlAchievementIco;
      
      public var lblName:Label;
      
      private var cIcoContainer:UISprite;
      
      private var _achieveDescription:String;
      
      private var _achievementName:String;
      
      public function CtrlRecentlyAchieve()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("split_line2");
         _loc1_.width = 163;
         _loc1_.x = 2;
         _loc1_.y = 56;
         addChild(_loc1_);
         this.cIcoContainer = new UISprite();
         this.cIco = new CtrlAchievementIco();
         this.cIco.y = 3;
         this.cIcoContainer.addChild(this.cIco);
         addChild(this.cIcoContainer);
         this.lblName = new Label("",TextFormatLib.format_0xFFED89_12px_center,null,false);
         this.lblName.y = 16;
         this.lblName.x = 51;
         this.lblName.width = 115;
         this.lblName.height = 20;
         addChild(this.lblName);
      }
      
      public function set achievementName(param1:String) : void
      {
         this._achievementName = param1;
         this.lblName.setText(param1,115);
      }
      
      public function get achievementName() : String
      {
         return this._achievementName;
      }
      
      public function set achieveDescription(param1:String) : void
      {
         this._achieveDescription = param1;
         this.cIcoContainer.setToolTip(this._achieveDescription,RIGHT_TOP);
      }
      
      public function get achieveDescription() : String
      {
         return this._achieveDescription;
      }
   }
}

