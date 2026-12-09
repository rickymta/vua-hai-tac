package user.view.userInfoBox
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CombatValueTip extends AbToolTipContainer
   {
      
      public function CombatValueTip(param1:UISkin = null)
      {
         super(param1);
         resizeBackGroundSize(200,440);
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc1_:Label = new Label(Globalization.getString("user.91"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc1_.autoSize = "center";
         _loc1_.width = 180;
         _loc1_.x = 12;
         _loc1_.y = 8;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.width = 190;
         _loc2_.x = 5;
         _loc2_.y = 28;
         addChild(_loc2_);
         var _loc3_:UIBox = new UIBox();
         _loc3_.leftSpace = 12;
         _loc3_.topSpace = 0;
         _loc3_.lineSpace = 3;
         _loc3_.lineMaxChildrenNumber = 1;
         _loc3_.y = 34;
         addChild(_loc3_);
         var _loc4_:TextFormat = TextFormatLib.format_0xFFFFFF_12px;
         _loc4_.leading = 0;
         _loc1_ = new Label(Globalization.getString("user.75"),_loc4_,[FilterLib.glow_0x272727]);
         _loc3_.addChild(_loc1_);
         _loc1_ = new Label(Globalization.getString("user.76"),TextFormatLib.format_0xFF2A00_12,[FilterLib.glow_0x272727]);
         _loc3_.addChild(_loc1_);
         _loc1_ = new Label(Globalization.getString("user.77"),TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         _loc3_.addChild(_loc1_);
         _loc1_ = new Label("",TextFormatLib.format_0xFF00AE_12,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.78");
         _loc3_.addChild(_loc1_);
         _loc1_ = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.101");
         _loc3_.addChild(_loc1_);
         _loc2_ = UIManager.getUISkin("split_line2");
         _loc2_.width = 190;
         _loc2_.x = 5;
         _loc2_.y = 135;
         addChild(_loc2_);
         var _loc5_:UIBox = new UIBox();
         _loc5_.leftSpace = 12;
         _loc5_.topSpace = 0;
         _loc5_.lineSpace = 3;
         _loc5_.lineMaxChildrenNumber = 1;
         _loc5_.y = 140;
         addChild(_loc5_);
         _loc1_ = new Label(Globalization.getString("user.79"),_loc4_,[FilterLib.glow_0x272727]);
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.80");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.81");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.82");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.83");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.84");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.85");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.86");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.87");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.88");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.89");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.90");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.94");
         _loc5_.addChild(_loc1_);
         _loc1_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc1_.htmlText = Globalization.getString("user.100");
         _loc5_.addChild(_loc1_);
      }
   }
}

