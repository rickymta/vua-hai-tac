package WorldResSignup.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class SignupUI extends Sprite
   {
      
      public var signupList:SignupList = null;
      
      public var pageNav:PageNavigator = null;
      
      public function SignupUI()
      {
         var _loc16_:UISkin = null;
         super();
         var _loc1_:uint = 28;
         var _loc2_:UISkin = UIManager.getUISkin("descBorder");
         _loc2_.width = 390;
         _loc2_.height = 295;
         _loc2_.x = 15;
         _loc2_.y = _loc1_;
         addChild(_loc2_);
         var _loc3_:Sprite = new Sprite();
         var _loc4_:Label = new Label(Globalization.getString("worldResBattle.44"),TextFormatLib.format_0xffb932_12px_center,null,false);
         _loc4_.width = 42;
         _loc4_.height = 18;
         var _loc5_:Label = new Label(Globalization.getString("worldResBattle.45"),TextFormatLib.format_0xffb932_12px_center,null,false);
         _loc5_.width = 160;
         _loc5_.x = 42;
         _loc5_.height = 18;
         var _loc6_:Label = new Label(Globalization.getString("worldResBattle.46"),TextFormatLib.format_0xffb932_12px_center,null,false);
         _loc6_.width = 52;
         _loc6_.x = 202;
         _loc6_.height = 18;
         var _loc7_:Label = new Label(Globalization.getString("worldResBattle.47"),TextFormatLib.format_0xffb932_12px_center,null,false);
         _loc7_.width = 140;
         _loc7_.x = 254;
         _loc7_.height = 18;
         _loc3_.addChild(_loc4_);
         _loc3_.addChild(_loc5_);
         _loc3_.addChild(_loc6_);
         _loc3_.addChild(_loc7_);
         _loc3_.x = 15;
         _loc3_.y = _loc1_ + 5;
         addChild(_loc3_);
         var _loc8_:uint = 0;
         while(_loc8_ < 10)
         {
            _loc16_ = UIManager.getUISkin("text_bg");
            _loc16_.width = 390;
            _loc16_.height = 22;
            _loc16_.x = 15;
            _loc16_.y = _loc1_ + 26 + 24 * _loc8_;
            addChild(_loc16_);
            _loc8_++;
         }
         this.signupList = new SignupList();
         this.signupList.x = 19;
         this.signupList.y = _loc1_ + 26;
         addChild(this.signupList);
         this.pageNav = new PageNavigator();
         this.pageNav.x = 160;
         this.pageNav.y = 297;
         addChild(this.pageNav);
         var _loc9_:Sprite = new Sprite();
         _loc16_ = UIManager.getUISkin("text_bg");
         _loc16_.width = 405;
         _loc16_.height = 70;
         _loc9_.addChild(_loc16_);
         var _loc10_:Label = new Label(Globalization.getString("worldResBattle.48"),TextFormatLib.format_0x00a8ff_12px);
         _loc9_.addChild(_loc10_);
         _loc10_.x = 20;
         _loc10_.y = 5;
         var _loc11_:Label = new Label(Globalization.getString("worldResBattle.49"),TextFormatLib.format_0xfff5ce_12px);
         _loc11_.x = 20;
         _loc11_.y = 25;
         _loc9_.addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.getString("worldResBattle.50"),TextFormatLib.format_0xfff5ce_12px);
         _loc12_.x = 20;
         _loc12_.y = 45;
         _loc9_.addChild(_loc12_);
         _loc9_.x = 0;
         _loc9_.y = 327;
         addChild(_loc9_);
         var _loc13_:UISkin = UIManager.getUISkin("split_vertical");
         _loc13_.height = 261;
         _loc13_.x = 56;
         _loc13_.y = _loc1_ + 2;
         addChild(_loc13_);
         var _loc14_:UISkin = UIManager.getUISkin("split_vertical");
         _loc14_.height = 261;
         _loc14_.x = 216;
         _loc14_.y = _loc1_ + 2;
         addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("split_vertical");
         _loc15_.height = 261;
         _loc15_.x = 270;
         _loc15_.y = _loc1_ + 2;
         addChild(_loc15_);
      }
   }
}

