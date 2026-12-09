package user.view.achievement
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class CtrlShowAchieve extends UISprite
   {
      
      public var border:UISkin;
      
      public var cIco:CtrlAchievementIco;
      
      public var lblName:Label;
      
      public var btnClose:Button;
      
      public var achieveId:int = -1;
      
      public function CtrlShowAchieve()
      {
         super();
         this.border = UIManager.getUISkin("select_mask");
         this.border.width = 52;
         this.border.height = 52;
         this.border.x = 9;
         this.border.y = 16;
         this.border.visible = false;
         this.addChild(this.border);
         this.cIco = new CtrlAchievementIco();
         this.cIco.x = 10;
         this.cIco.y = 17;
         addChild(this.cIco);
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.width = 70;
         _loc1_.height = 20;
         _loc1_.y = 69;
         addChild(_loc1_);
         this.btnClose = new Button("",null,14,UIManager.getMultiUISkin("btn_close"));
         this.btnClose.x = 70 - this.btnClose.width - 10;
         this.btnClose.y = 17;
         this.btnClose.visible = false;
         addChild(this.btnClose);
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px_center,null,false);
         this.lblName.width = 70;
         this.lblName.height = 20;
         this.lblName.y = 69;
         addChild(this.lblName);
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         this.border.visible = false;
         this.btnClose.visible = false;
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         this.border.visible = true;
         this.btnClose.visible = true;
      }
      
      public function set achievementName(param1:String) : void
      {
         this.setToolTip(param1,RIGHT_TOP);
         this.lblName.setText(param1,60);
      }
      
      public function get achievementName() : String
      {
         return this.lblName.text;
      }
   }
}

