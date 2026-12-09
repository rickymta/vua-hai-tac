package spirit.view
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.text.RichTextArea;
   import util.Globalization;
   
   public class SpiritPetQualityMC extends Sprite
   {
      
      public var txt_lv:Label;
      
      public var txt_quality:Label;
      
      public var pro_stren:ProgressBar;
      
      public var pro_agi:ProgressBar;
      
      public var pro_int:ProgressBar;
      
      public var pro_body:ProgressBar;
      
      public var txt_body:Label;
      
      public var txt_int:Label;
      
      public var txt_agi:Label;
      
      public var txt_stren:Label;
      
      public var txt_str_add:RichTextArea;
      
      public var txt_agi_add:RichTextArea;
      
      public var txt_int_add:RichTextArea;
      
      public var txt_body_add:RichTextArea;
      
      public var agiAreaTip:ToolTipArea;
      
      public var strAreaTip:ToolTipArea;
      
      public var intAreaTip:ToolTipArea;
      
      public var bodyAreaTip:ToolTipArea;
      
      public var agiSkin:UISkin;
      
      public var strSkin:UISkin;
      
      public var intSkin:UISkin;
      
      public var bodySkin:UISkin;
      
      public function SpiritPetQualityMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.setSize(200,155);
         addChild(_loc1_);
         _loc1_.x += 5;
         _loc1_.y += 20;
         this.createLabel(Globalization.getString("petSys.11"),"left",70,20,28,TextFormatLib.format_0xEBCE82_12px_s);
         this.txt_lv = this.createLabel("","center",80,100,28,TextFormatLib.format_0x00FF00_12px_verdana);
         _loc1_ = UIManager.getUISkin("line");
         _loc1_.setSize(180,1);
         addChild(_loc1_);
         _loc1_.x = 10;
         _loc1_.y = 50;
         this.createLabel(Globalization.getString("petSys.12"),"left",70,20,50,TextFormatLib.format_0xEBCE82_12px_s);
         this.txt_quality = this.createLabel("","center",80,100,50,TextFormatLib.format_0xFC00E7_12px_s);
         _loc1_ = UIManager.getUISkin("line");
         _loc1_.setSize(180,1);
         addChild(_loc1_);
         _loc1_.x = 10;
         _loc1_.y = 70;
         this.createLabel(Globalization.getString("petSys.13"),"left",70,16,71,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_stren = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_stren.x = 74;
         this.pro_stren.y = 79;
         addChild(this.pro_stren);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 96;
         _loc1_.x = 71;
         _loc1_.y = 76;
         addChild(_loc1_);
         this.txt_stren = this.createLabel("","center",96,71,74,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_str_add = this.createRichText("",167,74,TextFormatLib.format_0x00FF00_9px);
         this.strAreaTip = new ToolTipArea(152,20);
         this.strAreaTip.x = 16;
         this.strAreaTip.y = 72;
         this.addChild(this.strAreaTip);
         this.strAreaTip.showString = Globalization.getString("petSys.38");
         this.createLabel(Globalization.getString("petSys.14"),"left",70,16,97,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_agi = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_agi.x = 74;
         this.pro_agi.y = 105;
         addChild(this.pro_agi);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 96;
         _loc1_.x = 71;
         _loc1_.y = 102;
         addChild(_loc1_);
         this.txt_agi = this.createLabel("","center",96,71,100,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_agi_add = this.createRichText("",167,100,TextFormatLib.format_0x00FF00_9px);
         this.agiAreaTip = new ToolTipArea(152,20);
         this.agiAreaTip.x = 16;
         this.agiAreaTip.y = 98;
         this.addChild(this.agiAreaTip);
         this.agiAreaTip.showString = Globalization.getString("petSys.39");
         this.createLabel(Globalization.getString("petSys.15"),"left",70,16,123,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_int = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_int.x = 74;
         this.pro_int.y = 131;
         addChild(this.pro_int);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 96;
         _loc1_.x = 71;
         _loc1_.y = 128;
         addChild(_loc1_);
         this.txt_int = this.createLabel("","center",96,71,126,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_int_add = this.createRichText("",167,126,TextFormatLib.format_0x00FF00_9px);
         this.intAreaTip = new ToolTipArea(152,20);
         this.intAreaTip.x = 16;
         this.intAreaTip.y = 124;
         this.addChild(this.intAreaTip);
         this.intAreaTip.showString = Globalization.getString("petSys.40");
         this.createLabel(Globalization.getString("petSys.16"),"left",70,16,149,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_body = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_body.x = 74;
         this.pro_body.y = 157;
         addChild(this.pro_body);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 96;
         _loc1_.x = 71;
         _loc1_.y = 154;
         addChild(_loc1_);
         this.txt_body = this.createLabel("","center",96,71,152,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_body_add = this.createRichText("",167,152,TextFormatLib.format_0x00FF00_9px);
         this.bodyAreaTip = new ToolTipArea(152,20);
         this.bodyAreaTip.x = 16;
         this.bodyAreaTip.y = 150;
         this.addChild(this.bodyAreaTip);
         this.bodyAreaTip.showString = Globalization.getString("petSys.41");
      }
      
      public function createLabel(param1:String, param2:String, param3:Number, param4:Number, param5:Number, param6:TextFormat) : Label
      {
         var _loc7_:Label = new Label(param1,param6,[FilterLib.glow_0x272727]);
         _loc7_.autoSize = param2;
         _loc7_.x = param4;
         _loc7_.y = param5;
         _loc7_.width = param3;
         addChild(_loc7_);
         return _loc7_;
      }
      
      public function createRichText(param1:String, param2:Number, param3:Number, param4:TextFormat) : RichTextArea
      {
         var _loc5_:RichTextArea = new RichTextArea(40,16);
         _loc5_.defaultTextFormat = param4;
         _loc5_.configXML = <root>
													<icon iconUrl='arrow_red' iconType="uiSkin" iconStr=":]"/>
													<icon iconUrl='arrow_green' iconType="uiSkin" iconStr=":)"/>
												  </root>;
         _loc5_.x = param2;
         _loc5_.y = param3;
         addChild(_loc5_);
         return _loc5_;
      }
   }
}

