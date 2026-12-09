package WorldRes.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class WorldResUI extends Sprite
   {
      
      public var pageNav:PageNavigator = null;
      
      public var cwr1:CtrlWorldRes;
      
      public var cwr2:CtrlWorldRes;
      
      public var cwr3:CtrlWorldRes;
      
      public function WorldResUI()
      {
         super();
         this.cwr1 = new CtrlWorldRes();
         this.cwr2 = new CtrlWorldRes();
         this.cwr3 = new CtrlWorldRes();
         this.cwr1.y = this.cwr2.y = this.cwr3.y = 25;
         this.cwr2.x = 225;
         this.cwr3.x = 450;
         addChild(this.cwr1);
         addChild(this.cwr2);
         addChild(this.cwr3);
         var _loc1_:UISkin = UIManager.getUISkin("title_bg");
         _loc1_.y = 13;
         _loc1_.width = 665;
         _loc1_.height = 26;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("WorldRes.4"),TextFormatLib.format_0xEBCE82_12px_center,null,false);
         _loc2_.width = 665;
         _loc2_.height = 26;
         _loc2_.y = 17;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("WorldRes.5"),TextFormatLib.format_0xFFED89_12px);
         _loc3_.x = 155;
         _loc3_.y = 380;
         addChild(_loc3_);
         this.pageNav = new PageNavigator();
         this.pageNav.x = 285;
         this.pageNav.y = 405;
         addChild(this.pageNav);
      }
   }
}

