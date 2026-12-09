package talks.ui
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CtrlTalkDialog extends Sprite
   {
      
      public var ico:Icon;
      
      public var lblDes:Label;
      
      public var lblTitle:Label;
      
      public var lblAward:Label;
      
      public var mouseBmp:Bitmap;
      
      public function CtrlTalkDialog()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("talk_bg");
         _loc1_.width = 560;
         _loc1_.height = 150;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
         _loc2_.width = 74;
         _loc2_.height = 74;
         _loc2_.x = 15;
         _loc2_.y = 40;
         addChild(_loc2_);
         this.ico = new Icon();
         this.ico.x = 17;
         this.ico.y = 42;
         addChild(this.ico);
         this.mouseBmp = new Bitmap();
         this.mouseBmp.x = 415;
         this.mouseBmp.y = 110;
         addChild(this.mouseBmp);
         var _loc3_:UISkin = UIManager.getUISkin("linkdir");
         _loc3_.x = this.mouseBmp.x + this.mouseBmp.width + 34;
         _loc3_.y = this.mouseBmp.y + 19;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("talks.23"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = _loc3_.x + _loc3_.width + 4;
         _loc4_.y = _loc3_.y - 2;
         addChild(_loc4_);
         this.lblDes = new Label("",TextFormatLib.format_0xfff5ce_14px,null,false);
         this.lblDes.x = 96;
         this.lblDes.y = 48;
         this.lblDes.width = 440;
         this.lblDes.multiline = true;
         this.lblDes.wordWrap = true;
         this.lblDes.height = 55;
         addChild(this.lblDes);
         this.lblTitle = new Label("",TextFormatLib.format_0xFFB932_14px_center,null,false);
         this.lblTitle.width = 150;
         this.lblTitle.height = 20;
         this.lblTitle.y = 5;
         this.lblTitle.x = 25;
         addChild(this.lblTitle);
         this.lblAward = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblAward.x = 95;
         this.lblAward.y = 95;
         addChild(this.lblAward);
      }
   }
}

