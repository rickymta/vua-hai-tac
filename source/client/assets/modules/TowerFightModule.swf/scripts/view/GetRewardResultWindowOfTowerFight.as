package view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GetRewardResultWindowOfTowerFight extends PopUpWindow
   {
      
      public static const name:String = "GetRewardResultWindow";
      
      public var getBellyLabel:Label;
      
      public var getBellyValue:Label;
      
      public var getExpLabel:Label;
      
      public var getExpValue:Label;
      
      public var getEnergyStoneLabel:Label;
      
      public var getEnergyStoneValue:Label;
      
      public var getElementStoneLabel:Label;
      
      public var getElementStoneValue:Label;
      
      public var info:Label;
      
      public var itemLabel:Label;
      
      public var itemInfoLabel:Label;
      
      public var box:UIBox;
      
      public var hideLevelInfo:Label;
      
      public var backSkin:UISkin;
      
      public var scroll:ScrollPane;
      
      public var sp:UISprite;
      
      public var ok:Button;
      
      private var str:String;
      
      public function GetRewardResultWindowOfTowerFight()
      {
         super(256,340);
         var _loc1_:Label = new Label(Globalization.getString("towerfight.52"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 88;
         addChild(_loc1_);
         this.backSkin = UIManager.getUISkin("group_bg");
         this.backSkin.setSize(236,263);
         this.backSkin.x = 10;
         this.backSkin.y = 36;
         addChild(this.backSkin);
         this.scroll = new ScrollPane(232,250);
         this.addChild(this.scroll);
         this.scroll.x = 11;
         this.scroll.y = 39;
         this.sp = new UISprite();
         this.scroll.addToPane(this.sp);
         this.info = new Label(Globalization.getString("towerfight.15"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.info.x = 10;
         this.info.y = 4;
         this.sp.addChild(this.info);
         this.getBellyLabel = new Label(Globalization.getString("towerfight.16"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.getBellyLabel.x = 42 - 30 + 13;
         this.getBellyLabel.y = 65 - 40 + 5;
         this.sp.addChild(this.getBellyLabel);
         this.getBellyValue = new Label("1",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.getBellyValue.x = this.getBellyLabel.x + 70 - 15;
         this.getBellyValue.y = 65 - 40 + 5;
         this.sp.addChild(this.getBellyValue);
         this.getExpLabel = new Label(Globalization.getString("towerfight.17"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.getExpLabel.x = 42 - 30 + 13;
         this.getExpLabel.y = 85 - 40 + 10;
         this.sp.addChild(this.getExpLabel);
         this.getExpValue = new Label("2",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.getExpValue.x = this.getExpLabel.x + 70 - 15;
         this.getExpValue.y = 85 - 40 + 10;
         this.sp.addChild(this.getExpValue);
         this.getEnergyStoneLabel = new Label(Globalization.getString("towerfight.18"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.getEnergyStoneLabel.x = 42 - 30;
         this.getEnergyStoneLabel.y = 105 - 40 + 15;
         this.getEnergyStoneValue = new Label("3",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.getEnergyStoneValue.x = this.getEnergyStoneLabel.x + 80 - 11;
         this.getEnergyStoneValue.y = 105 - 40 + 15;
         this.sp.addChild(this.getEnergyStoneLabel);
         this.sp.addChild(this.getEnergyStoneValue);
         this.getElementStoneLabel = new Label(Globalization.getString("towerfight.19"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.getElementStoneLabel.x = 42 - 30;
         this.getElementStoneLabel.y = 125 - 40 + 20;
         this.getElementStoneValue = new Label("4",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.getElementStoneValue.x = this.getElementStoneLabel.x + 80 - 11;
         this.getElementStoneValue.y = 125 - 40 + 20;
         this.sp.addChild(this.getElementStoneLabel);
         this.sp.addChild(this.getElementStoneValue);
         this.itemLabel = new Label(Globalization.getString("towerfight.20"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.itemLabel.x = 42 - 30 + 11;
         this.itemLabel.y = 145 - 40 + 25;
         this.sp.addChild(this.itemLabel);
         this.itemInfoLabel = new Label(Globalization.getString("RankWindow.48"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.itemInfoLabel.x = 42 - 20 + 30;
         this.itemInfoLabel.y = 145 - 40 + 25;
         this.sp.addChild(this.itemInfoLabel);
         this.box = new UIBox();
         this.sp.addChild(this.box);
         this.box.styleToLine(2);
         this.box.rowSpace = 2;
         this.box.x = 92 - 20;
         this.box.y = 165 - 40 + 5;
         this.box.refresh();
         this.hideLevelInfo = new Label("",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.hideLevelInfo.multiline = true;
         this.hideLevelInfo.wordWrap = true;
         this.hideLevelInfo.width = 195;
         this.hideLevelInfo.x = 5;
         this.scroll.addToPane(this.hideLevelInfo);
         this.ok = new Button(Globalization.getString("ScoreTipsWin.9"),null,70);
         this.addChild(this.ok);
         this.ok.x = 94 - 8;
         this.ok.y = 300;
         this.ok.addEventListener(MouseEvent.CLICK,this.onClick);
         this.refreshInfo();
         this.isLive = false;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      public function addHideLevelHistory(param1:String, param2:String = "\n") : void
      {
         this.str = StringUtil.substitute(Globalization.getString("towerfight.21"),param1) + param2;
         this.hideLevelInfo.htmlText = this.str;
         this.refreshInfo();
      }
      
      public function refreshInfo() : void
      {
         if(this.box.numChildren > 0)
         {
            this.hideLevelInfo.y = this.box.y + this.box.height + 5;
            this.itemInfoLabel.visible = false;
         }
         else
         {
            this.itemInfoLabel.visible = true;
            this.hideLevelInfo.y = this.box.y + this.box.height + 25;
         }
      }
      
      override public function show(param1:Object) : void
      {
      }
   }
}

