package pet.mvc.view.petInfo
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PetDeputInfoPane extends UISprite
   {
      
      public var leftInfo:PetDeputOnlyInfo;
      
      public var rightInfo:PetDeputOnlyInfo;
      
      public var goldminBtn:RadioButton;
      
      public var goldmodBtn:RadioButton;
      
      public var goldmaxBtn:RadioButton;
      
      public var deputTransfer:Button;
      
      public function PetDeputInfoPane()
      {
         var _loc1_:UISkin = null;
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         var _loc4_:Label = null;
         var _loc5_:Label = null;
         var _loc6_:UISkin = null;
         var _loc7_:Label = null;
         super();
         _loc1_ = UIManager.getUISkin("text_bg_19");
         _loc1_.setSize(380,408);
         _loc1_.x = -4;
         _loc1_.y = -3;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg_11");
         _loc1_.setSize(167,190);
         _loc1_.x = 5;
         _loc1_.y = 10;
         addChild(_loc1_);
         this.leftInfo = new PetDeputOnlyInfo();
         this.leftInfo.x = 10;
         this.leftInfo.y = 20;
         addChild(this.leftInfo);
         _loc2_ = UIManager.getUISkin("arrow");
         _loc2_.x = 172;
         _loc2_.y = 30;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("arrow");
         _loc2_.x = 172;
         _loc2_.y = 130;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("text_bg_11");
         _loc1_.setSize(167,190);
         _loc1_.x = 198;
         _loc1_.y = 10;
         addChild(_loc1_);
         this.rightInfo = new PetDeputOnlyInfo();
         this.rightInfo.x = 203;
         this.rightInfo.y = 20;
         addChild(this.rightInfo);
         _loc3_ = UIManager.getUISkin("text_bg_15");
         _loc3_.setSize(358,91);
         _loc3_.x = 10;
         _loc3_.y = 205;
         addChild(_loc3_);
         _loc4_ = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.text = Globalization.getString("deputyPet.60");
         _loc4_.x = 15;
         _loc4_.y = 210;
         _loc4_.multiline = true;
         _loc4_.wordWrap = true;
         _loc4_.width = 348;
         addChild(_loc4_);
         _loc4_ = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.text = Globalization.getString("deputyPet.61");
         _loc4_.x = 15;
         _loc4_.y = 238;
         _loc4_.multiline = true;
         _loc4_.wordWrap = true;
         _loc4_.width = 348;
         addChild(_loc4_);
         _loc5_ = new Label(Globalization.getString("deputyPet.62"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 50;
         _loc5_.y = 310;
         addChild(_loc5_);
         _loc5_ = new Label(Globalization.getString("deputyPet.64"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 165;
         _loc5_.y = 310;
         addChild(_loc5_);
         _loc5_ = new Label(Globalization.getString("demutationPet.6"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 285;
         _loc5_.y = 310;
         addChild(_loc5_);
         _loc3_ = UIManager.getUISkin("text_bg_11");
         _loc3_.setSize(60,15);
         _loc3_.x = 38;
         _loc3_.y = 330;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("text_bg_11");
         _loc3_.setSize(60,15);
         _loc3_.x = 158;
         _loc3_.y = 330;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("text_bg_11");
         _loc3_.setSize(60,15);
         _loc3_.x = 278;
         _loc3_.y = 330;
         addChild(_loc3_);
         _loc6_ = UIManager.getUISkin("gold");
         _loc6_.x = 40;
         _loc6_.y = 331;
         addChild(_loc6_);
         _loc6_ = UIManager.getUISkin("gold");
         _loc6_.x = 160;
         _loc6_.y = 331;
         addChild(_loc6_);
         _loc6_ = UIManager.getUISkin("gold");
         _loc6_.x = 280;
         _loc6_.y = 331;
         addChild(_loc6_);
         _loc7_ = new Label("10",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 60;
         _loc7_.y = 331;
         addChild(_loc7_);
         _loc7_ = new Label("1000",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 180;
         _loc7_.y = 331;
         addChild(_loc7_);
         _loc7_ = new Label("2000",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 300;
         _loc7_.y = 331;
         addChild(_loc7_);
         this.goldminBtn = new RadioButton("");
         this.goldminBtn.x = 28;
         this.goldminBtn.y = 311;
         this.goldminBtn.name = "10";
         this.goldminBtn.isCheck = false;
         addChild(this.goldminBtn);
         this.goldmodBtn = new RadioButton("");
         this.goldmodBtn.x = 145;
         this.goldmodBtn.y = 311;
         this.goldmodBtn.name = "1000";
         this.goldmodBtn.isCheck = false;
         addChild(this.goldmodBtn);
         this.goldmaxBtn = new RadioButton("");
         this.goldmaxBtn.x = 265;
         this.goldmaxBtn.y = 311;
         this.goldmaxBtn.name = "2000";
         this.goldmaxBtn.isCheck = true;
         addChild(this.goldmaxBtn);
         this.goldminBtn.gpName = this.goldmaxBtn.gpName = this.goldmodBtn.gpName = "radio";
         this.deputTransfer = new Button(Globalization.getString("deputyPet.65"),TextFormatLib.format_0xFFB932_12px_center,80,UIManager.getMultiUISkin("button_big"));
         this.deputTransfer.x = 140;
         this.deputTransfer.y = 360;
         addChild(this.deputTransfer);
      }
   }
}

