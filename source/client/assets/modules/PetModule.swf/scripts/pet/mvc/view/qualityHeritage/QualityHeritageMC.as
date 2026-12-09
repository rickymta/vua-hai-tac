package pet.mvc.view.qualityHeritage
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.pet.mvc.view.mc.DescRadioButton;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class QualityHeritageMC extends UISprite
   {
      
      public var txt_notice_aim:Label;
      
      public var radio_item:DescRadioButton;
      
      public var radio_gold:DescRadioButton;
      
      public var btn_HeritageDesc:Button;
      
      public var btn_heritage:Button;
      
      public var icon1:Icon;
      
      public var icon2:Icon;
      
      public var txt_11:Label;
      
      public var txt_12:Label;
      
      public var txt_21:Label;
      
      public var txt_22:Label;
      
      public var notice_lbl1:Label;
      
      public var notice_lbl2:Label;
      
      public var line1:UISkin;
      
      public var line2:UISkin;
      
      public var txt_notice_aim_desc:Label;
      
      public var txt_notice_exp:Label;
      
      public function QualityHeritageMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(335,380);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc2_.x = 8;
         _loc2_.y = 10;
         _loc2_.setSize(320,76);
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("formation_bg");
         _loc3_.setSize(50,50);
         _loc3_.x = 10;
         _loc3_.y = 17;
         addChild(_loc3_);
         this.icon1 = new Icon();
         this.icon1.x = 10;
         this.icon1.y = 17;
         addChild(this.icon1);
         var _loc4_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc4_.leading = 2;
         this.txt_11 = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc4_.leading = 0;
         this.txt_11.x = 60;
         this.txt_11.y = 15;
         addChild(this.txt_11);
         _loc4_.leading = 2;
         this.txt_12 = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc4_.leading = 0;
         this.txt_12.x = 180;
         this.txt_12.y = 15;
         addChild(this.txt_12);
         this.notice_lbl1 = new Label(Globalization.getString("petSys.99"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.notice_lbl1.autoSize = "center";
         this.notice_lbl1.x = 68;
         this.notice_lbl1.y = 37;
         this.notice_lbl1.width = 256;
         addChild(this.notice_lbl1);
         var _loc5_:UISkin = UIManager.getUISkin("arrow_down2");
         _loc5_.x = 65;
         _loc5_.y = 85;
         _loc5_.setSize(49,27);
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("arrow_down2");
         _loc6_.x = 195;
         _loc6_.y = 85;
         _loc6_.setSize(49,27);
         addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc7_.x = 8;
         _loc7_.y = 110;
         _loc7_.setSize(320,76);
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("formation_bg");
         _loc8_.setSize(50,50);
         _loc8_.x = 10;
         _loc8_.y = 117;
         addChild(_loc8_);
         this.icon2 = new Icon();
         this.icon2.x = 10;
         this.icon2.y = 117;
         addChild(this.icon2);
         _loc4_.leading = 2;
         this.txt_21 = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc4_.leading = 0;
         this.txt_21.x = 60;
         this.txt_21.y = 114;
         addChild(this.txt_21);
         _loc4_.leading = 2;
         this.txt_22 = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc4_.leading = 0;
         this.txt_22.x = 180;
         this.txt_22.y = 114;
         addChild(this.txt_22);
         this.notice_lbl2 = new Label(Globalization.getString("petSys.100"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.notice_lbl2.autoSize = "center";
         this.notice_lbl2.x = 68;
         this.notice_lbl2.y = 140;
         this.notice_lbl2.width = 256;
         addChild(this.notice_lbl2);
         var _loc9_:Label = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc9_.text = Globalization.getString("petSys.113");
         _loc9_.x = 15;
         _loc9_.y = 188;
         addChild(_loc9_);
         this.txt_notice_exp = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice_exp.multiline = true;
         this.txt_notice_exp.wordWrap = true;
         this.txt_notice_exp.x = 10;
         this.txt_notice_exp.y = 226;
         this.txt_notice_exp.width = 316;
         addChild(this.txt_notice_exp);
         this.txt_notice_aim = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice_aim.x = 10;
         this.txt_notice_aim.y = 226;
         addChild(this.txt_notice_aim);
         this.txt_notice_aim_desc = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice_aim_desc.wordWrap = true;
         this.txt_notice_aim_desc.multiline = true;
         this.txt_notice_aim_desc.x = 66;
         this.txt_notice_aim_desc.y = 226;
         this.txt_notice_aim_desc.width = 262;
         addChild(this.txt_notice_aim_desc);
         var _loc10_:String = "petHeritageCostObject";
         this.radio_item = new DescRadioButton("",TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFB932_12px,_loc10_,25,254);
         this.radio_item.x = 32;
         this.radio_item.y = 278;
         addChild(this.radio_item);
         this.radio_gold = new DescRadioButton(Globalization.getString("petSys.80"),TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFB932_12px,_loc10_,25,254);
         this.radio_gold.x = 32;
         this.radio_gold.y = 314;
         addChild(this.radio_gold);
         this.btn_HeritageDesc = new Button(Globalization.getString("petSys.82"),null,70,UIManager.getMultiUISkin("button_big"));
         this.btn_HeritageDesc.x = 77;
         this.btn_HeritageDesc.y = 344;
         addChild(this.btn_HeritageDesc);
         this.btn_heritage = new Button(Globalization.getString("petSys.83"),null,70,UIManager.getMultiUISkin("button_big"));
         this.btn_heritage.x = 186;
         this.btn_heritage.y = 344;
         addChild(this.btn_heritage);
      }
   }
}

