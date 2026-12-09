package strengthen.mvc.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.tab.TabButton;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class StrengthenInfoMC extends Sprite
   {
      
      private var label_foreRate:Label;
      
      public var proBar:ProgressBar;
      
      private var barBorder:UISkin;
      
      public var rate_txt:Label;
      
      public var txt_name:Label;
      
      public var txt_foreLv:Label;
      
      public var itemIcon:Slot;
      
      public var fun_label:Label;
      
      public var life_label:Label;
      
      public var fun_txt:Label;
      
      public var life_txt:Label;
      
      public var label_cost:Label;
      
      public var txt_cost:Label;
      
      public var label_cdTime:Label;
      
      public var txt_cdTime:Label;
      
      public var btn_cd:Button;
      
      public var strengthenMC:Sprite;
      
      public var btn_select:TabButton;
      
      public var txt_selectCost:Label;
      
      private var label_sell:Label;
      
      public var txt_sell:Label;
      
      public var btn_strengthen:Button;
      
      public var btn_suoding:Button;
      
      public var title:Label;
      
      public var fullStren_label:Label;
      
      public function StrengthenInfoMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("Strengthen.53"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 12;
         this.title.y = 2;
         this.title.width = 180;
         addChild(this.title);
         this.label_foreRate = new Label(Globalization.getString("Strengthen.54"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_foreRate.x = 66;
         this.label_foreRate.y = 32;
         addChild(this.label_foreRate);
         this.barBorder = UIManager.getUISkin("pro_bg_battle");
         this.barBorder.width = 146;
         this.barBorder.x = 30;
         this.barBorder.y = 58;
         addChild(this.barBorder);
         this.proBar = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),140);
         this.proBar.x = 33;
         this.proBar.y = 61;
         addChild(this.proBar);
         this.rate_txt = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.rate_txt.autoSize = TextFieldAutoSize.CENTER;
         this.rate_txt.x = 34;
         this.rate_txt.y = 56;
         this.rate_txt.width = 130;
         addChild(this.rate_txt);
         this.txt_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = TextFieldAutoSize.RIGHT;
         this.txt_name.x = 30;
         this.txt_name.y = 78;
         this.txt_name.width = 100;
         addChild(this.txt_name);
         this.txt_foreLv = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_foreLv.x = 136;
         this.txt_foreLv.y = 78;
         addChild(this.txt_foreLv);
         this.itemIcon = new Slot();
         this.itemIcon.x = 80;
         this.itemIcon.y = 101;
         addChild(this.itemIcon);
         this.fun_label = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.fun_label.autoSize = TextFieldAutoSize.RIGHT;
         this.fun_label.x = 16;
         this.fun_label.y = 157;
         this.fun_label.width = 100;
         addChild(this.fun_label);
         this.fun_txt = new Label("",TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.fun_txt.x = 122;
         this.fun_txt.y = 157;
         this.fun_txt.width = 100;
         addChild(this.fun_txt);
         this.life_label = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.life_label.autoSize = TextFieldAutoSize.RIGHT;
         this.life_label.x = 16;
         this.life_label.y = 178;
         this.life_label.width = 100;
         addChild(this.life_label);
         this.life_txt = new Label("",TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.life_txt.x = 122;
         this.life_txt.y = 178;
         this.life_txt.width = 100;
         addChild(this.life_txt);
         var _loc2_:UISkin = UIManager.getUISkin("level_bg");
         _loc2_.width = 150;
         _loc2_.x = 27;
         _loc2_.y = 209;
         addChild(_loc2_);
         this.label_cost = new Label(Globalization.getString("Strengthen.56"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_cost.autoSize = TextFieldAutoSize.CENTER;
         this.label_cost.x = 28;
         this.label_cost.y = 210;
         this.label_cost.width = 58;
         addChild(this.label_cost);
         this.txt_cost = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_cost.autoSize = TextFieldAutoSize.CENTER;
         this.txt_cost.x = 88;
         this.txt_cost.y = 210;
         this.txt_cost.width = 78;
         addChild(this.txt_cost);
         var _loc3_:UISkin = UIManager.getUISkin("level_bg");
         _loc3_.width = 150;
         _loc3_.x = 27;
         _loc3_.y = 238;
         addChild(_loc3_);
         this.label_cdTime = new Label(Globalization.getString("Strengthen.57"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_cdTime.x = 28;
         this.label_cdTime.y = 238;
         this.label_cdTime.width = 58;
         addChild(this.label_cdTime);
         this.txt_cdTime = new Label("",TextFormatLib.format_verdana_0xff0000_12px,[FilterLib.glow_0x272727]);
         this.txt_cdTime.autoSize = TextFieldAutoSize.CENTER;
         this.txt_cdTime.x = 88;
         this.txt_cdTime.y = 240;
         this.txt_cdTime.width = 78;
         addChild(this.txt_cdTime);
         this.btn_cd = new Button("",null,15,UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.x = 176;
         this.btn_cd.y = 240;
         addChild(this.btn_cd);
         var _loc4_:Label = new Label("",TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727]);
         _loc4_.x = 24;
         _loc4_.y = 261;
         _loc4_.multiline = true;
         _loc4_.wordWrap = true;
         var _loc5_:TextFormat = _loc4_.defaultTextFormat;
         _loc5_.leading = 3;
         _loc4_.defaultTextFormat = _loc5_;
         _loc4_.width = 164;
         addChild(_loc4_);
         _loc4_.text = Globalization.getString("Strengthen.49");
         this.fullStren_label = new Label(Globalization.getString("Strengthen.76"),TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.fullStren_label.x = 28;
         this.fullStren_label.y = 300;
         this.fullStren_label.visible = false;
         addChild(this.fullStren_label);
         this.strengthenMC = new Sprite();
         this.strengthenMC.x = 28;
         this.strengthenMC.y = 300;
         this.strengthenMC.visible = false;
         addChild(this.strengthenMC);
         this.btn_select = new TabButton("",UIManager.getMultiUISkin("btn_check"),Guid.getUID());
         this.btn_select.y = 4;
         this.strengthenMC.addChild(this.btn_select);
         var _loc6_:Label = new Label(Globalization.getString("Strengthen.58"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 14;
         this.strengthenMC.addChild(_loc6_);
         this.txt_selectCost = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.txt_selectCost.x = 100;
         this.strengthenMC.addChild(this.txt_selectCost);
         this.label_sell = new Label(Globalization.getString("Strengthen.59"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.label_sell.x = 30;
         this.label_sell.y = 320;
         addChild(this.label_sell);
         this.txt_sell = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_sell.x = 114;
         this.txt_sell.y = 320;
         addChild(this.txt_sell);
         this.btn_strengthen = new Button(Globalization.getString("Strengthen.60"),TextFormatLib.format_0xFFB932_12px,96,UIManager.getMultiUISkin("button_big"));
         this.btn_strengthen.setTextOffset(0,-2);
         this.btn_strengthen.x = 59;
         this.btn_strengthen.y = 340;
         addChild(this.btn_strengthen);
         this.btn_suoding = new Button(Globalization.getString("Strengthen.61"),TextFormatLib.format_0xFFB932_12px,96,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.btn_suoding.x = 59;
         this.btn_suoding.y = 376;
         addChild(this.btn_suoding);
      }
   }
}

