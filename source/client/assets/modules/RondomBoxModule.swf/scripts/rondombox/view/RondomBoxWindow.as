package rondombox.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import rondombox.mediator.RondomBoxMediator;
   import util.Globalization;
   
   public class RondomBoxWindow extends PopUpWindow
   {
      
      public var greenBox:ImgButton;
      
      public var purpleBox:ImgButton;
      
      public var orangeBox:ImgButton;
      
      public var radio1:RadioButton;
      
      public var radio2:RadioButton;
      
      public var countInputPurple:TextInput;
      
      public var countInputOrange:TextInput;
      
      public var keyBtn:Button;
      
      public var goldBtn:Button;
      
      public var greenList:TileList;
      
      public var purpleList:TileList;
      
      public var orangeList:TileList;
      
      public var greenLabel:Label;
      
      public var purpleLabel:Label;
      
      public var orangeLabel:Label;
      
      private var left:Sprite;
      
      private var leftArea:Sprite;
      
      private var rightArea:Sprite;
      
      private var rightListSc:ScrollPane;
      
      private var downArea:Sprite;
      
      public var activeTimeLabel:Label;
      
      private var downSc:ScrollPane;
      
      public var greenBoxOnce:ImgButton;
      
      public var purpleBoxOnce:ImgButton;
      
      public var orangeBoxOnce:ImgButton;
      
      public var orangeListArea:Sprite;
      
      public var purpleListArea:Sprite;
      
      public var greenListArea:Sprite;
      
      public var greenBoxMc:MovieClip;
      
      public var purpleBoxMc:MovieClip;
      
      public var orangeBoxMc:MovieClip;
      
      public function RondomBoxWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var temp1:DisplayObject = null;
         var config:XML = null;
         var w:int = param1;
         var h:int = param2;
         var bgSkin:UISkin = param3;
         var showClose:Boolean = param4;
         super(840,500);
         this.setTitleImageData(UIManager.getUISkin("RondomBoxIconTitle").bitmapData,-15);
         this.isLive = false;
         addChild(this.leftArea = new Sprite());
         addChild(this.rightArea = new Sprite());
         this.leftArea.addChild(temp1 = UIManager.getUISkin("group_bg"));
         temp1.x = 15;
         temp1.y = 40;
         (temp1 as UISkin).setSize(555,440);
         this.leftArea.addChild(temp1 = UIManager.getUISkin("RondomBoxBg"));
         temp1.x = 20;
         temp1.y = 45;
         this.leftArea.addChild(temp1 = new UISprite());
         (temp1 as UISprite).addChild(UIManager.getUISkin("RondomBoxIcon7"));
         temp1.x = 30;
         temp1.y = 60;
         (temp1 as UISprite).setToolTip(Globalization.getString("rondombox.14"));
         this.leftArea.addChild(this.greenLabel = new Label("",new TextFormat("Verdana",14,6087463)));
         this.greenLabel.x = 55;
         this.greenLabel.y = 85;
         this.leftArea.addChild(temp1 = new UISprite());
         (temp1 as UISprite).addChild(UIManager.getUISkin("RondomBoxIcon8"));
         temp1.x = 30;
         temp1.y = 115;
         (temp1 as UISprite).setToolTip(Globalization.getString("rondombox.15"));
         this.leftArea.addChild(this.purpleLabel = new Label("",new TextFormat("Verdana",14,6087463)));
         this.purpleLabel.x = 55;
         this.purpleLabel.y = 140;
         this.leftArea.addChild(temp1 = new UISprite());
         (temp1 as UISprite).addChild(UIManager.getUISkin("RondomBoxIcon9"));
         temp1.x = 30;
         temp1.y = 170;
         (temp1 as UISprite).setToolTip(Globalization.getString("rondombox.16"));
         this.leftArea.addChild(this.orangeLabel = new Label("",new TextFormat("Verdana",14,6087463)));
         this.orangeLabel.x = 55;
         this.orangeLabel.y = 195;
         this.leftArea.addChild(this.greenBoxOnce = new ImgButton(UIManager.getMultiUISkin("RondomBoxIcon10")));
         this.leftArea.addChild(this.greenBoxMc = AssetManager.getMc("BronzeBoxBig"));
         this.greenBoxMc.gotoAndStop(1);
         this.greenBoxOnce.x = this.greenBoxMc.x = 100;
         this.greenBoxOnce.y = this.greenBoxMc.y = 70;
         this.greenBoxMc.x += 75;
         this.greenBoxMc.y += 45;
         this.greenBoxMc.visible = false;
         this.leftArea.addChild(this.greenBox = new Button(Globalization.getString("rondombox.1"),null,60,UIManager.getMultiUISkin("button_big")));
         this.greenBox.x = 145;
         this.greenBox.y = 185;
         this.leftArea.addChild(this.purpleBoxOnce = new ImgButton(UIManager.getMultiUISkin("RondomBoxIcon11")));
         this.leftArea.addChild(this.purpleBoxMc = AssetManager.getMc("SilverBoxBig"));
         this.purpleBoxMc.gotoAndStop(1);
         this.purpleBoxOnce.x = this.purpleBoxMc.x = 240;
         this.purpleBoxOnce.y = this.purpleBoxMc.y = 65;
         this.purpleBoxMc.x += 77;
         this.purpleBoxMc.y += 60;
         this.purpleBoxMc.visible = false;
         this.leftArea.addChild(this.purpleBox = new Button(Globalization.getString("rondombox.1"),null,60,UIManager.getMultiUISkin("button_big")));
         this.purpleBox.x = 285;
         this.purpleBox.y = 185;
         this.leftArea.addChild(this.orangeBoxOnce = new ImgButton(UIManager.getMultiUISkin("RondomBoxIcon12")));
         this.leftArea.addChild(this.orangeBoxMc = AssetManager.getMc("GoldBoxBig"));
         this.orangeBoxMc.gotoAndStop(1);
         this.orangeBoxOnce.x = this.orangeBoxMc.x = 380;
         this.orangeBoxOnce.y = this.orangeBoxMc.y = 60;
         this.orangeBoxMc.x += 75;
         this.orangeBoxMc.y += 55;
         this.orangeBoxMc.visible = false;
         this.leftArea.addChild(this.orangeBox = new Button(Globalization.getString("rondombox.1"),null,60,UIManager.getMultiUISkin("button_big")));
         this.orangeBox.x = 425;
         this.orangeBox.y = 185;
         this.leftArea.addChild(temp1 = UIManager.getUISkin("RondomBoxIcon5"));
         temp1.x = 274;
         temp1.y = 225;
         this.leftArea.addChild(temp1 = UIManager.getUISkin("RondomBoxIcon8"));
         temp1.x = 60;
         temp1.y = 250;
         this.leftArea.addChild(this.countInputPurple = new TextInput("",80,TextFormatLib.format_0xffb932_12px_verdana));
         this.countInputPurple.x = 120;
         this.countInputPurple.y = 260;
         this.leftArea.addChild(this.keyBtn = new Button(Globalization.getString("rondombox.2"),null,84,UIManager.getMultiUISkin("btn_topMenu")));
         this.keyBtn.x = 210;
         this.keyBtn.y = this.countInputPurple.y;
         this.leftArea.addChild(temp1 = UIManager.getUISkin("RondomBoxIcon9"));
         temp1.x = 310;
         temp1.y = 250;
         this.leftArea.addChild(this.countInputOrange = new TextInput("",80,TextFormatLib.format_0xffb932_12px_verdana));
         this.countInputOrange.x = 360;
         this.countInputOrange.y = this.countInputPurple.y;
         this.leftArea.addChild(this.goldBtn = new Button(Globalization.getString("rondombox.3"),null,84,UIManager.getMultiUISkin("btn_topMenu")));
         this.goldBtn.x = 450;
         this.goldBtn.y = this.countInputPurple.y;
         this.leftArea.addChild(this.downArea = new Sprite());
         this.downArea.y = 345;
         this.downArea.addChild(this.downSc = new ScrollPane(560,115));
         this.downSc.y = 10;
         this.downSc.addToPane(temp1 = UIManager.getUISkin("RondomBoxIcon4"));
         temp1.x = 35;
         temp1.y = 0;
         this.downSc.addToPane(this.activeTimeLabel = new Label("",TextFormatLib.format_0xFFFFFF_12px));
         this.activeTimeLabel.x = 120;
         this.activeTimeLabel.y = 5;
         config = XmlManager.chrismasWelfare.chrismasWelfare.(@type == 4)[0];
         this.downSc.addToPane(temp1 = UIManager.getUISkin("RondomBoxIcon3"));
         temp1.x = 35;
         temp1.y = 25;
         this.downSc.addToPane(temp1 = new Label(config.@description.toString().replace(/\\n/gi,"\n"),new TextFormat("Verdana",14,15064181)));
         temp1.x = 120;
         temp1.y = 30;
         this.rightArea.x = 580;
         this.rightArea.addChild(temp1 = UIManager.getUISkin("pane_bg"));
         temp1.x = 0;
         temp1.y = 40;
         (temp1 as UISkin).setSize(244,440);
         this.rightArea.addChild(temp1 = new Label());
         temp1.x = 122;
         temp1.y = 40;
         (temp1 as Label).autoSize = TextFieldAutoSize.CENTER;
         (temp1 as Label).text = Globalization.getString("rondombox.5");
         this.rightArea.addChild(this.rightListSc = new ScrollPane(235,405));
         this.rightListSc.y = 65;
         this.rightListSc.addToPane(this.orangeListArea = new Sprite());
         this.rightListSc.addToPane(this.purpleListArea = new Sprite());
         this.rightListSc.addToPane(this.greenListArea = new Sprite());
         this.orangeListArea.y = 5;
         this.orangeListArea.visible = this.purpleListArea.visible = this.greenListArea.visible = false;
         this.orangeListArea.addChild(temp1 = UIManager.getUISkin("RondomBoxIcon6"));
         temp1.x = 8;
         temp1.y = 0;
         this.orangeListArea.addChild(temp1 = new Label(Globalization.getString("rondombox.8"),TextFormatLib.format_0xFFB932_12px));
         temp1.x = 12;
         temp1.y = 2;
         this.orangeListArea.addChild(this.orangeList = new TileList(50,50,new ClassFactory(RondomBoxPrizeItem),4));
         (this.orangeList as List).canFouces = false;
         (this.orangeList as List).canSelected = false;
         this.orangeList.x = 5;
         this.orangeList.y = 25;
         this.purpleListArea.addChild(temp1 = UIManager.getUISkin("RondomBoxIcon6"));
         temp1.x = 8;
         temp1.y = 0;
         this.purpleListArea.addChild(temp1 = new Label(Globalization.getString("rondombox.7"),TextFormatLib.format_0xFFB932_12px));
         temp1.x = 12;
         temp1.y = 2;
         this.purpleListArea.addChild(this.purpleList = new TileList(50,50,new ClassFactory(RondomBoxPrizeItem),4));
         (this.purpleList as List).canFouces = false;
         (this.purpleList as List).canSelected = false;
         this.purpleList.x = 5;
         this.purpleList.y = 25;
         this.greenListArea.addChild(temp1 = UIManager.getUISkin("RondomBoxIcon6"));
         temp1.x = 8;
         temp1.y = 0;
         this.greenListArea.addChild(temp1 = new Label(Globalization.getString("rondombox.6"),TextFormatLib.format_0xFFB932_12px));
         temp1.x = 12;
         this.greenListArea.y = 2;
         this.greenListArea.addChild(this.greenList = new TileList(50,50,new ClassFactory(RondomBoxPrizeItem),4));
         (this.greenList as List).canFouces = false;
         (this.greenList as List).canSelected = false;
         this.greenList.x = 5;
         this.greenList.y = 25;
         AppFacade.instance.registerMediator(new RondomBoxMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(RondomBoxMediator.NAME);
      }
      
      override public function reLocation() : void
      {
         super.reLocation();
         this.y = (Core.stgH - 515) * this.locationYScale >> 0;
      }
   }
}

