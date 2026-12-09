package kitchen.view.mc
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class KitchenUI extends UISprite
   {
      
      public var checkBox:CheckBox;
      
      private var cookDegree:Label;
      
      private var makeNum:Label;
      
      private var coolTimeValue:Label;
      
      private var goldMake:Label;
      
      private var critical:Label;
      
      private var exp:ProgressBar;
      
      private var splitLabel:Label;
      
      public var btn_cd:ImgButton;
      
      private var _makeTimesMax:int;
      
      public function KitchenUI()
      {
         var topId:int = 0;
         var topXML:XML = null;
         var topXMLList:XMLList = null;
         super();
         topId = int(Config.TOPLIMIT_KITCHEN);
         topXML = XmlManager.getXml("top_limit");
         topXMLList = topXML.children().(@id == topId);
         this._makeTimesMax = int(topXMLList.@topLimit);
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("level_bg");
         _loc1_.x = 98;
         _loc1_.y = 5;
         _loc1_.width = 123;
         _loc1_.height = 20;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.chufangchuyidengji,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 102;
         _loc2_.y = 5;
         this.addChild(_loc2_);
         this.cookDegree = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this.cookDegree.autoSize = "center";
         this.cookDegree.x = 160;
         this.cookDegree.y = 5;
         this.cookDegree.width = 55;
         this.addChild(this.cookDegree);
         var _loc3_:UISkin = UIManager.getUISkin("level_bg");
         _loc3_.x = 98;
         _loc3_.y = 30;
         _loc3_.width = 123;
         _loc3_.height = 20;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.zhizuocishu,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 102;
         _loc4_.y = 30;
         this.addChild(_loc4_);
         this.makeNum = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this.makeNum.autoSize = "center";
         this.makeNum.x = 160;
         this.makeNum.y = 30;
         this.makeNum.width = 55;
         this.addChild(this.makeNum);
         var _loc5_:UISkin = UIManager.getUISkin("level_bg");
         _loc5_.x = 448;
         _loc5_.y = 30;
         _loc5_.width = 175;
         _loc5_.height = 20;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.chufangleiqushijian,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 452;
         _loc6_.y = 30;
         this.addChild(_loc6_);
         this.coolTimeValue = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],false);
         this.coolTimeValue.autoSize = "center";
         this.coolTimeValue.x = 510;
         this.coolTimeValue.y = 30;
         this.coolTimeValue.width = 115;
         this.addChild(this.coolTimeValue);
         var _loc7_:UISkin = UIManager.getUISkin("level_bg");
         _loc7_.x = 448;
         _loc7_.y = 30;
         _loc7_.width = 175;
         _loc7_.height = 20;
         var _loc8_:Label = new Label(Globalization.chufangjinbizhizuo,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 452;
         _loc8_.y = 30;
         this.goldMake = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727],false);
         this.goldMake.autoSize = "center";
         this.goldMake.x = 510;
         this.goldMake.y = 30;
         this.goldMake.width = 115;
         this.checkBox = new CheckBox("");
         this.checkBox.x = 235;
         this.checkBox.y = 33;
         addChild(this.checkBox);
         var _loc9_:UISkin = UIManager.getUISkin("level_bg");
         _loc9_.x = 252;
         _loc9_.y = 30;
         _loc9_.width = 166;
         _loc9_.height = 20;
         addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.chufangtigaobaoji,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 256;
         _loc10_.y = 30;
         this.addChild(_loc10_);
         this.critical = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727],false);
         this.critical.autoSize = "center";
         this.critical.x = 310;
         this.critical.y = 30;
         this.critical.width = 115;
         this.addChild(this.critical);
         var _loc11_:Label = new Label(Globalization.chufangshuniandu,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc11_.x = 310;
         _loc11_.y = -4;
         this.addChild(_loc11_);
         this.exp = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"),180);
         this.exp.x = 238;
         this.exp.y = 18;
         addChild(this.exp);
         var _loc12_:UISkin = UIManager.getUISkin("pro_bg_battle");
         _loc12_.x = 236;
         _loc12_.y = 15;
         _loc12_.width = 184;
         _loc12_.height = 12;
         this.addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.chufangtishi,TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         _loc13_.x = 32;
         _loc13_.y = 447;
         this.addChild(_loc13_);
         this.splitLabel = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727_3px],false);
         this.splitLabel.x = 280;
         this.splitLabel.y = 12;
         this.splitLabel.width = 100;
         this.splitLabel.autoSize = "center";
         this.addChild(this.splitLabel);
         this.btn_cd = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.y = 7;
         this.btn_cd.x = 625;
         this.btn_cd.setToolTip(Globalization.chufanglengquetishi);
         this.addChild(this.btn_cd);
         this.setExp(0,20);
      }
      
      public function setExp(param1:Number, param2:Number) : void
      {
         this.exp.updateProgressByVal(param1,param2);
         this.splitLabel.text = StringUtil.substitute(Globalization.chufangshulianduzhi,param1,param2);
      }
      
      public function setCoolTime(param1:String, param2:Boolean) : void
      {
         this.coolTimeValue.text = param1;
         this.btn_cd.visible = param2;
         this.coolTimeValue.textColor = param2 ? 43263 : 65280;
      }
      
      public function setKitchenInfo(param1:String, param2:String, param3:String, param4:String, param5:Boolean) : void
      {
         this.cookDegree.text = param1;
         this.makeNum.text = StringUtil.substitute("{0}/{1}",param2,this._makeTimesMax);
         this.critical.text = param3;
         this.goldMake.text = param4;
         this.checkBox.isCheck = param5;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(param1.target == this.btn_cd)
         {
            _loc2_ = "cook";
            AppFacade.instance.sendNotification(NoticeConst.CS_CDTIME_KITCHEN,_loc2_);
         }
      }
   }
}

