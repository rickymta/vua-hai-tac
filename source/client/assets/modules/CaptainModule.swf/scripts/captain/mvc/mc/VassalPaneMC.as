package captain.mvc.mc
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class VassalPaneMC extends Sprite
   {
      
      public var vassalList:UIBox;
      
      public var trainList:ScrollPane;
      
      public var title:Label;
      
      public var title_tuningSubordinate:Label;
      
      public var title_subordinateInfo:Label;
      
      public var txt_subordinate_name:Label;
      
      public var txt_subordinate_rewardValue:Label;
      
      public var txt_subordinate_lv:Label;
      
      public var txt_subordinate_position:Label;
      
      public var txt_subordinate_team:Label;
      
      public var btn_release:Button;
      
      public var btn_resist:Button;
      
      public var btn_tuning:Button;
      
      public var txt_battle_ph:Label;
      
      public var label_name:Label;
      
      public function VassalPaneMC()
      {
         var _loc1_:UISkin = null;
         var _loc2_:Label = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(310,390);
         _loc1_.x = 252;
         _loc1_.y = 0;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(234,216);
         _loc1_.x = 11;
         _loc1_.y = 175;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(234,164);
         _loc1_.x = 11;
         _loc1_.y = 0;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,18);
         _loc1_.x = 25;
         _loc1_.y = 212;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,18);
         _loc1_.x = 25;
         _loc1_.y = 235;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,18);
         _loc1_.x = 25;
         _loc1_.y = 258;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,18);
         _loc1_.x = 25;
         _loc1_.y = 281;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,18);
         _loc1_.x = 25;
         _loc1_.y = 305;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(200,18);
         _loc1_.x = 25;
         _loc1_.y = 328;
         addChild(_loc1_);
         this.vassalList = new UIBox();
         this.vassalList.x = 21;
         this.vassalList.y = 27;
         addChild(this.vassalList);
         _loc2_ = new Label(Globalization.getString("sail.30"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 32;
         _loc2_.y = 2;
         _loc2_.width = 204;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.31"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 268;
         _loc2_.y = 2;
         _loc2_.width = 284;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.32"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 28;
         _loc2_.y = 177;
         _loc2_.width = 204;
         addChild(_loc2_);
         this.label_name = new Label(Globalization.getString("sail.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_name.x = 28;
         this.label_name.y = 211;
         addChild(this.label_name);
         _loc2_ = new Label(Globalization.getString("sail.33"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 234;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.47"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 257;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.34"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 280;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.46"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 304;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.35"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 327;
         addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFF5CE_12px;
         _loc3_.underline = true;
         this.txt_subordinate_name = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         this.txt_subordinate_name.autoSize = "center";
         this.txt_subordinate_name.x = 85;
         this.txt_subordinate_name.y = 211;
         this.txt_subordinate_name.width = 142;
         addChild(this.txt_subordinate_name);
         _loc3_.underline = false;
         this.txt_subordinate_rewardValue = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_subordinate_rewardValue.autoSize = "center";
         this.txt_subordinate_rewardValue.x = 85;
         this.txt_subordinate_rewardValue.y = 280;
         this.txt_subordinate_rewardValue.width = 142;
         addChild(this.txt_subordinate_rewardValue);
         this.txt_battle_ph = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.txt_battle_ph.autoSize = "center";
         this.txt_battle_ph.x = 85;
         this.txt_battle_ph.y = 234;
         this.txt_battle_ph.width = 142;
         addChild(this.txt_battle_ph);
         this.txt_subordinate_lv = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_subordinate_lv.autoSize = "center";
         this.txt_subordinate_lv.x = 85;
         this.txt_subordinate_lv.y = 257;
         this.txt_subordinate_lv.width = 142;
         addChild(this.txt_subordinate_lv);
         _loc1_ = UIManager.getUISkin("star");
         _loc1_.x = 170;
         _loc1_.y = 255;
         addChild(_loc1_);
         this.txt_subordinate_position = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_subordinate_position.autoSize = "center";
         this.txt_subordinate_position.x = 85;
         this.txt_subordinate_position.y = 327;
         this.txt_subordinate_position.width = 142;
         addChild(this.txt_subordinate_position);
         this.btn_release = new Button("",TextFormatLib.format_0xFFB932_12px,59);
         this.btn_release.x = 96;
         this.btn_release.y = 356;
         addChild(this.btn_release);
         this.btn_resist = new Button("",TextFormatLib.format_0xFFB932_12px,59);
         this.btn_resist.x = 96;
         this.btn_resist.y = 356;
         addChild(this.btn_resist);
         _loc3_.underline = true;
         this.txt_subordinate_team = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         this.txt_subordinate_team.autoSize = "center";
         this.txt_subordinate_team.x = 85;
         this.txt_subordinate_team.y = 304;
         this.txt_subordinate_team.width = 142;
         addChild(this.txt_subordinate_team);
         _loc3_.underline = false;
         this.btn_tuning = new Button(Globalization.getString("sail.31"),TextFormatLib.format_0xFFB932_12px,77);
         this.btn_tuning.x = 374;
         this.btn_tuning.y = 356;
         addChild(this.btn_tuning);
         this.trainList = new ScrollPane(298,325);
         this.trainList.x = 254;
         this.trainList.y = 30;
         addChild(this.trainList);
      }
   }
}

