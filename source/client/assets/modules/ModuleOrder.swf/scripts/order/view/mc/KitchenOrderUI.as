package order.view.mc
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class KitchenOrderUI extends UISprite
   {
      
      private var _cookLevelBg:UISkin;
      
      private var _orderTimesBg:UISkin;
      
      private var _orderedTimesBg:UISkin;
      
      private var _cookLevelLabel:Label;
      
      private var _cookLevelValue:Label;
      
      private var _orderTimesLabel:Label;
      
      private var _orderTimesValue:Label;
      
      private var _orderedTimesLabel:Label;
      
      private var _orderedTimesValue:Label;
      
      private var _orderDescBg:UISkin;
      
      private var _descTitle:Label;
      
      private var _orderDesc1:Label;
      
      private var _orderDesc2:Label;
      
      private var _orderDesc3:Label;
      
      private var _orderDesc4:Label;
      
      public function KitchenOrderUI()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this._cookLevelBg = UIManager.getUISkin("level_bg");
         this._cookLevelBg.x = 7;
         this._cookLevelBg.y = 7;
         this._cookLevelBg.width = 121;
         this._cookLevelBg.height = 20;
         this.addChild(this._cookLevelBg);
         this._orderTimesBg = UIManager.getUISkin("level_bg");
         this._orderTimesBg.x = 132;
         this._orderTimesBg.y = 7;
         this._orderTimesBg.width = 121;
         this._orderTimesBg.height = 20;
         this.addChild(this._orderTimesBg);
         this._orderedTimesBg = UIManager.getUISkin("level_bg");
         this._orderedTimesBg.x = 257;
         this._orderedTimesBg.y = 7;
         this._orderedTimesBg.width = 145;
         this._orderedTimesBg.height = 20;
         this.addChild(this._orderedTimesBg);
         this._cookLevelLabel = new Label(Globalization.dingdanchufangdengji,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._cookLevelLabel.autoSize = "center";
         this._cookLevelLabel.x = 8;
         this._cookLevelLabel.y = 7;
         this._cookLevelLabel.width = 58;
         this.addChild(this._cookLevelLabel);
         this._cookLevelValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this._cookLevelValue.autoSize = "center";
         this._cookLevelValue.x = 68;
         this._cookLevelValue.y = 7;
         this._cookLevelValue.width = 58;
         this.addChild(this._cookLevelValue);
         this._orderTimesLabel = new Label(Globalization.chufangdingdancishu,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._orderTimesLabel.autoSize = "center";
         this._orderTimesLabel.x = 134;
         this._orderTimesLabel.y = 7;
         this._orderTimesLabel.width = 58;
         this.addChild(this._orderTimesLabel);
         this._orderTimesValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this._orderTimesValue.autoSize = "center";
         this._orderTimesValue.x = 193;
         this._orderTimesValue.y = 7;
         this._orderTimesValue.width = 58;
         this.addChild(this._orderTimesValue);
         this._orderedTimesLabel = new Label(Globalization.beidingdancishu,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
         this._orderedTimesLabel.autoSize = "center";
         this._orderedTimesLabel.x = 260;
         this._orderedTimesLabel.y = 7;
         this._orderedTimesLabel.width = 63;
         this.addChild(this._orderedTimesLabel);
         this._orderedTimesValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this._orderedTimesValue.autoSize = "center";
         this._orderedTimesValue.x = 325;
         this._orderedTimesValue.y = 7;
         this._orderedTimesValue.width = 76;
         this.addChild(this._orderedTimesValue);
         this._orderDescBg = UIManager.getUISkin("pane_bg");
         this._orderDescBg.x = 5;
         this._orderDescBg.y = 40;
         this._orderDescBg.width = 396;
         this._orderDescBg.height = 116;
         this.addChild(this._orderDescBg);
         this._descTitle = new Label(Globalization.dingdanshuoming,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727],false);
         this._descTitle.autoSize = "center";
         this._descTitle.x = 5;
         this._descTitle.y = 42;
         this._descTitle.width = 396;
         this.addChild(this._descTitle);
         this._orderDesc1 = new Label(Globalization.dingdanshuoming1,TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this._orderDesc1.x = 21;
         this._orderDesc1.y = 76;
         this.addChild(this._orderDesc1);
         this._orderDesc2 = new Label(Globalization.dingdanshuoming2,TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this._orderDesc2.x = 21;
         this._orderDesc2.y = 100;
         this.addChild(this._orderDesc2);
         this._orderDesc3 = new Label(Globalization.dingdanshuoming3,TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this._orderDesc3.x = 21;
         this._orderDesc3.y = 124;
         this.addChild(this._orderDesc3);
         this._orderDesc4 = new Label(Globalization.dingdanshuoming4,TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this._orderDesc4.x = 30;
         this._orderDesc4.y = 160;
         this.addChild(this._orderDesc4);
      }
      
      public function setOrderInfo(param1:Array) : void
      {
         this._cookLevelValue.text = param1[0].toString();
         this._orderTimesValue.text = param1[1].toString();
         this._orderedTimesValue.text = StringUtil.substitute(Globalization.dingdanshuliang,param1[2],param1[3]);
      }
   }
}

