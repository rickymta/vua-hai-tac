package modules.activeStatistics.view
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import modules.activeStatistics.mediator.ActiveStatisticsMediator;
   import util.Globalization;
   
   public class ActiveStatisticsWindow extends UISprite
   {
      
      public var bg1:UISkin;
      
      public var lbl1:Label;
      
      public var bg2:Bitmap;
      
      public var scrollPane:ScrollPane;
      
      public var lblIValue:Label;
      
      public var itemPanel:UISprite;
      
      public var mc1:MovieClip;
      
      public var mc2:MovieClip;
      
      public var mc3:MovieClip;
      
      public var mc4:MovieClip;
      
      public var mc5:MovieClip;
      
      public var lock5:MovieClip;
      
      public var lblValue1:Label;
      
      public var lblValue2:Label;
      
      public var lblValue3:Label;
      
      public var lblValue4:Label;
      
      public var lblValue5:Label;
      
      public var arrow1:Bitmap;
      
      public var arrow2:Bitmap;
      
      public var arrow3:Bitmap;
      
      public var arrow4:Bitmap;
      
      public var astar:Bitmap;
      
      public var astar1:Bitmap;
      
      public var astar2:Bitmap;
      
      public var astar3:Bitmap;
      
      public var astar4:Bitmap;
      
      public var astar5:Bitmap;
      
      public function ActiveStatisticsWindow()
      {
         super();
         this.isLive = true;
         this.init();
         AppFacade.instance.registerMediator(new ActiveStatisticsMediator(ActiveStatisticsMediator.NAME,this));
      }
      
      private function init() : void
      {
         this.bg1 = UIManager.getUISkin("pane_bg_light");
         addChild(this.bg1);
         this.bg1.setSize(622,135);
         this.arrow1 = addChild(UIManager.getUISkin("arrow")) as UISkin;
         this.arrow2 = addChild(UIManager.getUISkin("arrow")) as UISkin;
         this.arrow3 = addChild(UIManager.getUISkin("arrow")) as UISkin;
         this.arrow4 = addChild(UIManager.getUISkin("arrow")) as UISkin;
         this.bg2 = addChild(UIManager.getUISkin("activeStatisticeGridBg")) as UISkin;
         this.scrollPane = new ScrollPane(598,273);
         addChild(this.scrollPane);
         this.itemPanel = new UISprite();
         this.scrollPane.addToPane(this.itemPanel);
         this.mc1 = AssetManager.getMc("BronzeBox");
         addChild(this.mc1);
         this.mc1.stop();
         this.mc1.gotoAndStop(1);
         this.mc1.buttonMode = true;
         this.mc2 = AssetManager.getMc("SilverBox");
         addChild(this.mc2);
         this.mc2.stop();
         this.mc2.buttonMode = true;
         this.mc3 = AssetManager.getMc("GoldBox");
         addChild(this.mc3);
         this.mc3.stop();
         this.mc3.buttonMode = true;
         this.mc4 = AssetManager.getMc("PlatinaBox");
         addChild(this.mc4);
         this.mc4.stop();
         this.mc4.buttonMode = true;
         this.mc5 = AssetManager.getMc("CrystalBox");
         addChild(this.mc5);
         this.mc5.stop();
         this.mc5.buttonMode = true;
         this.lock5 = AssetManager.getMc("CrystalLockBox");
         addChild(this.lock5);
         this.lock5.stop();
         this.lock5.buttonMode = true;
         this.lbl1 = new Label(Globalization.getString("Gl.183"),TextFormatLib.format_0x00a8ff_12px);
         addChild(this.lbl1);
         this.lblIValue = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblIValue);
         this.lblValue1 = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblValue1);
         this.lblValue2 = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblValue2);
         this.lblValue3 = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblValue3);
         this.lblValue4 = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblValue4);
         this.lblValue5 = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblValue5);
         this.astar = addChild(UIManager.getUISkin("star")) as UISkin;
         this.astar1 = addChild(UIManager.getUISkin("star")) as UISkin;
         this.astar2 = addChild(UIManager.getUISkin("star")) as UISkin;
         this.astar3 = addChild(UIManager.getUISkin("star")) as UISkin;
         this.astar4 = addChild(UIManager.getUISkin("star")) as UISkin;
         this.astar5 = addChild(UIManager.getUISkin("star")) as UISkin;
         this.bg1.x = 9;
         this.bg1.y = 33;
         this.itemPanel.x = 0;
         this.itemPanel.y = 0;
         this.lbl1.x = 30;
         this.lbl1.y = 48;
         this.lblIValue.x = 122;
         this.lblIValue.y = 48;
         this.astar.x = 145;
         this.astar.y = 46;
         this.mc1.x = 24;
         this.mc1.y = 51;
         this.arrow1.x = 129;
         this.arrow1.y = 77;
         this.lblValue1.x = 62;
         this.lblValue1.y = 133;
         this.astar1.x = 85;
         this.astar1.y = 130;
         this.mc2.x = 223;
         this.mc2.y = 120;
         this.arrow2.x = 243;
         this.arrow2.y = 77;
         this.lblValue2.x = 180;
         this.lblValue2.y = 133;
         this.astar2.x = 203;
         this.astar2.y = 130;
         this.mc3.x = 244;
         this.mc3.y = 30;
         this.arrow3.x = 361;
         this.arrow3.y = 77;
         this.lblValue3.x = 299;
         this.lblValue3.y = 133;
         this.astar3.x = 323;
         this.astar3.y = 130;
         this.mc4.x = 438;
         this.mc4.y = 97;
         this.arrow4.x = 479;
         this.arrow4.y = 77;
         this.lblValue4.x = 418;
         this.lblValue4.y = 133;
         this.astar4.x = 443;
         this.astar4.y = 130;
         this.mc5.x = 554;
         this.mc5.y = 105;
         this.lock5.x = 557;
         this.lock5.y = 147;
         this.lblValue5.x = 537;
         this.lblValue5.y = 133;
         this.astar5.x = 562;
         this.astar5.y = 130;
         this.bg2.x = 13;
         this.bg2.y = 169;
         this.scrollPane.x = 22;
         this.scrollPane.y = 200;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ActiveStatisticsMediator.NAME);
      }
      
      public function showPanel() : void
      {
         var _loc1_:ActiveStatisticsMediator = AppFacade.instance.retrieveMediator(ActiveStatisticsMediator.NAME) as ActiveStatisticsMediator;
         _loc1_.show();
      }
   }
}

