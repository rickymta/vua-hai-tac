package team.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CtrlTeam extends Sprite
   {
      
      public var lblName:Label;
      
      public var lblMemberNum:Label;
      
      public var teamId:int;
      
      public var lblLimit:Label;
      
      public var btnJoin:Button;
      
      public var lbl_yijiaru:Label;
      
      public function CtrlTeam()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.width = 220;
         _loc1_.height = 68;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.y = 28;
         _loc2_.x = 2;
         _loc2_.width = 200;
         this.addChild(_loc2_);
         this.lblName = new Label("",TextFormatLib.format_0x00A8FF_12px);
         this.lblName.x = 8;
         this.lblName.y = 4;
         addChild(this.lblName);
         this.lblMemberNum = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblMemberNum.x = 165;
         this.lblMemberNum.y = 4;
         addChild(this.lblMemberNum);
         var _loc3_:Label = new Label(Globalization.getString("teamModule.18"),TextFormatLib.format_0xFFED89_12px);
         _loc3_.y = 40;
         _loc3_.x = 8;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("pane_normal");
         _loc4_.width = 90;
         _loc4_.height = 25;
         _loc4_.x = 67;
         _loc4_.y = 37;
         this.addChild(_loc4_);
         this.lblLimit = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblLimit.x = 70;
         this.lblLimit.y = 40;
         addChild(this.lblLimit);
         this.btnJoin = new Button(Globalization.getString("teamModule.29"),null,54,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnJoin.x = 160;
         this.btnJoin.y = 40;
         addChild(this.btnJoin);
         this.lbl_yijiaru = new Label(Globalization.getString("teamModule.30"),TextFormatLib.format_0xffb932_12px);
         this.lbl_yijiaru.x = 160;
         this.lbl_yijiaru.y = 40;
         this.lbl_yijiaru.visible = false;
         addChild(this.lbl_yijiaru);
      }
   }
}

