package sailBoat.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CabinMC extends Sprite
   {
      
      public var icon:Icon;
      
      public var desc_txt:Label;
      
      public var name_txt:Label;
      
      public var upgrade_btn:Button;
      
      public var btn1:Button;
      
      public var btn2:Button;
      
      public var cost_txt:Label;
      
      public var costTime_txt:Label;
      
      public var notice_txt:Label;
      
      public var lv_txt:Label;
      
      public var cost_label:Label;
      
      public var costTime_label:Label;
      
      public function CabinMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("group_bg");
         _loc1_.setSize(373,222);
         _loc1_.x = 6;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("board_bg");
         _loc1_.setSize(358,89);
         _loc1_.x = 14;
         _loc1_.y = 10;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(218,27);
         _loc1_.x = 10;
         _loc1_.y = 150;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(218,27);
         _loc1_.x = 10;
         _loc1_.y = 112;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("formation_bg");
         _loc1_.setSize(70,70);
         _loc1_.x = 22;
         _loc1_.y = 18;
         addChild(_loc1_);
         this.icon = new Icon();
         this.icon.x = 22;
         this.icon.y = 18;
         addChild(this.icon);
         this.desc_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.desc_txt.wordWrap = true;
         this.desc_txt.multiline = true;
         this.desc_txt.x = 120;
         this.desc_txt.y = 40;
         this.desc_txt.width = 250;
         addChild(this.desc_txt);
         this.name_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.name_txt.x = 120;
         this.name_txt.y = 16;
         addChild(this.name_txt);
         this.upgrade_btn = new Button(Globalization.getString("sail.56"),TextFormatLib.format_0xFFB932_12px,69,UIManager.getMultiUISkin("btn_topMenu"));
         this.upgrade_btn.setTextOffset(0,-2);
         this.upgrade_btn.x = 283;
         this.upgrade_btn.y = 110;
         addChild(this.upgrade_btn);
         this.btn1 = new Button("",TextFormatLib.format_0xFFB932_12px,69,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn1.setTextOffset(0,-2);
         this.btn1.x = 283;
         this.btn1.y = 140;
         addChild(this.btn1);
         this.btn2 = new Button("",TextFormatLib.format_0xFFB932_12px,69,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn2.setTextOffset(0,-2);
         this.btn2.x = 283;
         this.btn2.y = 170;
         addChild(this.btn2);
         this.cost_txt = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.cost_txt.autoSize = "center";
         this.cost_txt.x = 82;
         this.cost_txt.y = 117;
         this.cost_txt.width = 110;
         addChild(this.cost_txt);
         this.costTime_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.costTime_txt.autoSize = "center";
         this.costTime_txt.x = 82;
         this.costTime_txt.y = 154;
         this.costTime_txt.width = 110;
         addChild(this.costTime_txt);
         this.notice_txt = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.notice_txt.x = 85;
         this.notice_txt.y = 194;
         addChild(this.notice_txt);
         this.lv_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.lv_txt.x = 22;
         this.lv_txt.y = 16;
         addChild(this.lv_txt);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 64;
         _loc1_.x = 10;
         _loc1_.y = 112;
         addChild(_loc1_);
         this.cost_label = new Label(Globalization.getString("sail.57"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.cost_label.x = 13;
         this.cost_label.y = 116;
         addChild(this.cost_label);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 64;
         _loc1_.x = 10;
         _loc1_.y = 150;
         addChild(_loc1_);
         this.costTime_label = new Label(Globalization.getString("sail.58"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.costTime_label.x = 13;
         this.costTime_label.y = 154;
         addChild(this.costTime_label);
      }
   }
}

