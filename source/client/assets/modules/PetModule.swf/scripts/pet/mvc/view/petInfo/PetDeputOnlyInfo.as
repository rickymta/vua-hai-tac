package pet.mvc.view.petInfo
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.pet.PetData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.user.view.ToolTipArea;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.text.RichTextArea;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetDeputOnlyInfo extends UISprite
   {
      
      public var head:Icon;
      
      public var bg:UISkin;
      
      public var txt_lv:Label;
      
      public var txt_quality:Label;
      
      public var txt_name:Label;
      
      public var txt_exp:Label;
      
      public var bar:ProgressBar;
      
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
      
      public var arrowExp:UISkin;
      
      public var arrowExp1:UISkin;
      
      public var arrowPow:UISkin;
      
      public var arrowPow1:UISkin;
      
      public var arrowSen:UISkin;
      
      public var arrowSen1:UISkin;
      
      public var arrowInt:UISkin;
      
      public var arrowInt1:UISkin;
      
      public var arrowPhy:UISkin;
      
      public var arrowPhy1:UISkin;
      
      public function PetDeputOnlyInfo()
      {
         super();
         this.bg = UIManager.getUISkin("descBorder");
         this.bg.setSize(150,60);
         addChild(this.bg);
         this.bg = UIManager.getUISkin("formation_bg");
         this.bg.x = 6;
         this.bg.y = 6;
         addChild(this.bg);
         this.head = new Icon();
         this.head.x = 6;
         this.head.y = 6;
         addChild(this.head);
         this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_lv.y = 17;
         this.txt_lv.x = 57;
         addChild(this.txt_lv);
         this.arrowExp = UIManager.getUISkin("arrow_green");
         this.arrowExp.x = 97;
         this.arrowExp.y = 21;
         this.arrowExp.visible = false;
         addChild(this.arrowExp);
         this.arrowExp1 = UIManager.getUISkin("balance_arrow");
         this.arrowExp1.x = 93;
         this.arrowExp1.y = 24;
         this.arrowExp1.visible = false;
         addChild(this.arrowExp1);
         this.txt_quality = new Label("",TextFormatLib.format_0xFFB932_12px_center,[FilterLib.glow_0x272727]);
         this.txt_quality.x = 106;
         this.txt_quality.y = 17;
         addChild(this.txt_quality);
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.y = 32;
         this.txt_name.x = 57;
         addChild(this.txt_name);
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar.width = 132;
         this.bar.x = 11;
         this.bar.y = 64;
         addChild(this.bar);
         this.bg = UIManager.getUISkin("pro_bg_battle");
         this.bg.width = 136;
         this.bg.x = 8;
         this.bg.y = 61;
         addChild(this.bg);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 10;
         this.txt_exp.y = 59;
         this.txt_exp.width = 120;
         addChild(this.txt_exp);
         this.createLabel(Globalization.getString("petSys.13"),"left",70,0,71,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_stren = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_stren.x = 58;
         this.pro_stren.y = 79;
         addChild(this.pro_stren);
         this.bg = UIManager.getUISkin("pro_bg_battle");
         this.bg.width = 96;
         this.bg.x = 55;
         this.bg.y = 76;
         addChild(this.bg);
         this.txt_stren = this.createLabel("","center",96,55,74,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_str_add = this.createRichText("",167,74,TextFormatLib.format_0x00FF00_9px);
         this.strAreaTip = new ToolTipArea(152,20);
         this.strAreaTip.x = 0;
         this.strAreaTip.y = 72;
         this.addChild(this.strAreaTip);
         this.strAreaTip.showString = Globalization.getString("petSys.38");
         this.arrowPow = UIManager.getUISkin("arrow_green");
         this.arrowPow.x = 152;
         this.arrowPow.y = 78;
         this.arrowPow.visible = false;
         addChild(this.arrowPow);
         this.arrowPow1 = UIManager.getUISkin("balance_arrow");
         this.arrowPow1.x = 148;
         this.arrowPow1.y = 78;
         this.arrowPow1.visible = false;
         addChild(this.arrowPow1);
         this.createLabel(Globalization.getString("petSys.14"),"left",70,0,97,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_agi = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_agi.x = 58;
         this.pro_agi.y = 105;
         addChild(this.pro_agi);
         this.bg = UIManager.getUISkin("pro_bg_battle");
         this.bg.width = 96;
         this.bg.x = 55;
         this.bg.y = 102;
         addChild(this.bg);
         this.txt_agi = this.createLabel("","center",96,55,100,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_agi_add = this.createRichText("",167,100,TextFormatLib.format_0x00FF00_9px);
         this.agiAreaTip = new ToolTipArea(152,20);
         this.agiAreaTip.x = 0;
         this.agiAreaTip.y = 98;
         this.addChild(this.agiAreaTip);
         this.agiAreaTip.showString = Globalization.getString("petSys.39");
         this.arrowSen = UIManager.getUISkin("arrow_green");
         this.arrowSen.x = 152;
         this.arrowSen.y = 104;
         this.arrowSen.visible = false;
         addChild(this.arrowSen);
         this.arrowSen1 = UIManager.getUISkin("balance_arrow");
         this.arrowSen1.x = 148;
         this.arrowSen1.y = 104;
         this.arrowSen1.visible = false;
         addChild(this.arrowSen1);
         this.createLabel(Globalization.getString("petSys.15"),"left",70,0,123,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_int = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_int.x = 58;
         this.pro_int.y = 131;
         addChild(this.pro_int);
         this.bg = UIManager.getUISkin("pro_bg_battle");
         this.bg.width = 96;
         this.bg.x = 55;
         this.bg.y = 128;
         addChild(this.bg);
         this.txt_int = this.createLabel("","center",96,55,126,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_int_add = this.createRichText("",167,126,TextFormatLib.format_0x00FF00_9px);
         this.intAreaTip = new ToolTipArea(152,20);
         this.intAreaTip.x = 0;
         this.intAreaTip.y = 124;
         this.addChild(this.intAreaTip);
         this.intAreaTip.showString = Globalization.getString("petSys.40");
         this.arrowInt = UIManager.getUISkin("arrow_green");
         this.arrowInt.x = 152;
         this.arrowInt.y = 130;
         this.arrowInt.visible = false;
         addChild(this.arrowInt);
         this.arrowInt1 = UIManager.getUISkin("balance_arrow");
         this.arrowInt1.x = 148;
         this.arrowInt1.y = 130;
         this.arrowInt1.visible = false;
         addChild(this.arrowInt1);
         this.createLabel(Globalization.getString("petSys.16"),"left",70,0,149,TextFormatLib.format_0xEBCE82_12px_s);
         this.pro_body = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),90);
         this.pro_body.x = 58;
         this.pro_body.y = 157;
         addChild(this.pro_body);
         this.bg = UIManager.getUISkin("pro_bg_battle");
         this.bg.width = 96;
         this.bg.x = 55;
         this.bg.y = 154;
         addChild(this.bg);
         this.txt_body = this.createLabel("","center",96,55,152,TextFormatLib.format_0xFFFFFF_9px);
         this.txt_body_add = this.createRichText("",167,152,TextFormatLib.format_0x00FF00_9px);
         this.bodyAreaTip = new ToolTipArea(152,20);
         this.bodyAreaTip.x = 0;
         this.bodyAreaTip.y = 150;
         this.addChild(this.bodyAreaTip);
         this.bodyAreaTip.showString = Globalization.getString("petSys.41");
         this.arrowPhy = UIManager.getUISkin("arrow_green");
         this.arrowPhy.x = 152;
         this.arrowPhy.y = 156;
         this.arrowPhy.visible = false;
         addChild(this.arrowPhy);
         this.arrowPhy1 = UIManager.getUISkin("balance_arrow");
         this.arrowPhy1.x = 148;
         this.arrowPhy1.y = 156;
         this.arrowPhy1.visible = false;
         addChild(this.arrowPhy1);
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
      
      public function setData(param1:PetData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         if(param1)
         {
            _loc3_ = int(param1.expUpgradeID);
            _loc2_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc3_,param1.lv + 1));
            this.head.setData(UrlManager.getPetIconUrl(param1.icon));
            _loc4_ = uint(ItemQualityInfo.getQualityColor(param1.quality));
            this.txt_quality.text = String(param1.quality) + Globalization.getString("deputyPet.66");
            this.txt_quality.textColor = _loc4_;
            if(param1.lv < param1.levelMax)
            {
               this.txt_lv.text = "Lv." + String(param1.lv);
               this.txt_exp.text = "EXP " + this.localValue(param1.exp) + "/" + this.localValue(_loc2_);
            }
            else
            {
               this.txt_lv.text = "Lv." + String(param1.levelMax);
               this.txt_exp.text = "EXP " + "0" + "/" + this.localValue(_loc2_);
            }
            this.bar.updateProgressByVal(param1.exp,_loc2_);
            this.txt_name.text = param1.name;
            this.txt_stren.visible = true;
            this.txt_agi.visible = true;
            this.txt_body.visible = true;
            this.txt_int.visible = true;
            _loc5_ = Boolean(param1.isFreshing());
            _loc6_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.pro_stren,this.txt_stren,this.txt_str_add,param1.pow_cur,_loc6_,param1.pow_add,_loc5_);
            _loc7_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.pro_agi,this.txt_agi,this.txt_agi_add,param1.sen_cur,_loc7_,param1.sen_add,_loc5_);
            _loc8_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.pro_body,this.txt_body,this.txt_body_add,param1.phy_cur,_loc8_,param1.phy_add,_loc5_);
            _loc9_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.pro_int,this.txt_int,this.txt_int_add,param1.int_cur,_loc9_,param1.int_add,_loc5_);
         }
         else
         {
            this.head.clear();
            this.txt_quality.text = "";
            this.txt_lv.text = "";
            this.txt_exp.text = "";
            this.bar.updateProgress(0,0);
            this.txt_name.text = "";
            this.setBarValue(this.pro_stren,this.txt_stren,this.txt_str_add,0,0,0,_loc5_);
            this.setBarValue(this.pro_agi,this.txt_agi,this.txt_agi_add,0,0,0,_loc5_);
            this.setBarValue(this.pro_body,this.txt_body,this.txt_body_add,0,0,0,_loc5_);
            this.setBarValue(this.pro_int,this.txt_int,this.txt_body_add,0,0,0,_loc5_);
            this.txt_stren.visible = false;
            this.txt_agi.visible = false;
            this.txt_body.visible = false;
            this.txt_int.visible = false;
         }
      }
      
      private function setBarValue(param1:ProgressBar, param2:Label, param3:RichTextArea, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
         var _loc8_:String = "";
         param1.updateProgressByVal(param4,param5);
         param2.htmlText = StringUtil.substitute(Globalization.getString("petSys.10"),ChineseString.numFloorToString(param4,100000),ChineseString.numFloorToString(param5,100000));
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
   }
}

