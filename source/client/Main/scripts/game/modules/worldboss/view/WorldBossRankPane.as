package game.modules.worldboss.view
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import game.manager.UIManager;
   import game.modules.worldboss.mediator.WorldBossRankPaneMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.VProgressBar;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class WorldBossRankPane extends ModulePart implements IModulePart
   {
      
      public var lbl1:Label;
      
      public var lbl2:Label;
      
      public var btnPersonal:MouseTabButton;
      
      public var btnCamp:MouseTabButton;
      
      public var proWest:VProgressBar;
      
      public var showPic:Bitmap;
      
      public var proSouth:VProgressBar;
      
      public var proNorth:VProgressBar;
      
      public var titleSkin1:UISkin;
      
      public var titleSkin2:UISkin;
      
      public var titleSkin3:UISkin;
      
      public var lbl3:Label;
      
      public var lbl4:Label;
      
      public var lbl8:Label;
      
      public var lblName:Label;
      
      public var lblValue:Label;
      
      public var list:Array = [];
      
      private var bg:Bitmap;
      
      public var pane1:UISprite;
      
      public var pane2:UISprite;
      
      private var pane:UISprite;
      
      public var btnOpen:ImgButton;
      
      public var btnHide:ImgButton;
      
      public var splitUI:UISkin;
      
      public var valuelbl1:Label;
      
      public var valuelbl2:Label;
      
      public var valuelbl3:Label;
      
      public var lbl5:Label;
      
      public function WorldBossRankPane()
      {
         super();
         this.init();
         this.isLive = true;
         AppFacade.instance.registerMediator(new WorldBossRankPaneMediator(null,this));
      }
      
      private function init() : void
      {
         this.pane = new UISprite();
         addChild(this.pane);
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,241,312,10,10);
         _loc1_.graphics.endFill();
         this.bg = new Bitmap(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         this.bg.bitmapData.draw(_loc1_);
         this.pane.addChild(this.bg);
         this.pane1 = new UISprite();
         this.pane.addChild(this.pane1);
         this.pane2 = new UISprite();
         this.pane.addChild(this.pane2);
         this.lbl1 = new Label(Globalization.getString("Gl.145"),TextFormatLib.format_0xFFB932_12px);
         this.pane.addChild(this.lbl1);
         this.lbl3 = new Label(Globalization.getString("Gl.146"),TextFormatLib.format_0xFFB932_12px);
         this.pane1.addChild(this.lbl3);
         this.lbl4 = new Label(Globalization.getString("Gl.147"),TextFormatLib.format_0xFFB932_12px);
         this.pane1.addChild(this.lbl4);
         this.lbl5 = new Label(Globalization.getString("Gl.148"),TextFormatLib.format_0xFFB932_12px);
         this.pane1.addChild(this.lbl5);
         this.lblName = new Label("name",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.pane.addChild(this.lblName);
         this.lbl8 = new Label("-",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.pane.addChild(this.lbl8);
         this.lblValue = new Label("value",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.pane.addChild(this.lblValue);
         this.valuelbl1 = new Label("valuelbl1",TextFormatLib.format_0xFFFFFF_12px);
         this.pane2.addChild(this.valuelbl1);
         this.valuelbl2 = new Label("valuelbl2",TextFormatLib.format_0xFFFFFF_12px);
         this.pane2.addChild(this.valuelbl2);
         this.valuelbl3 = new Label("valuelbl3",TextFormatLib.format_0xFFFFFF_12px);
         this.pane2.addChild(this.valuelbl3);
         var _loc2_:String = Guid.getUID();
         this.btnPersonal = new MouseTabButton(Globalization.getString("Gl.149"),false,false,null,_loc2_);
         this.btnPersonal.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         this.btnPersonal.width = 63;
         this.pane.addChild(this.btnPersonal);
         this.btnCamp = new MouseTabButton(Globalization.getString("Gl.150"),false,false,null,_loc2_);
         this.btnCamp.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         this.btnCamp.width = 63;
         this.pane.addChild(this.btnCamp);
         this.proWest = new VProgressBar(UIManager.getUISkin("proV_purple"),null,147,190);
         this.pane2.addChild(this.proWest);
         this.proWest.updateProgress(1);
         this.proNorth = new VProgressBar(UIManager.getUISkin("proV_red"),null,147,190);
         this.pane2.addChild(this.proNorth);
         this.proNorth.updateProgress(1);
         this.proSouth = new VProgressBar(UIManager.getUISkin("proV_blue"),null,147,190);
         this.pane2.addChild(this.proSouth);
         this.proSouth.updateProgress(1);
         this.titleSkin1 = UIManager.getUISkin("small_north");
         this.pane2.addChild(this.titleSkin1);
         this.titleSkin2 = UIManager.getUISkin("small_south");
         this.pane2.addChild(this.titleSkin2);
         this.titleSkin3 = UIManager.getUISkin("small_west");
         this.pane2.addChild(this.titleSkin3);
         this.btnOpen = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         addChild(this.btnOpen);
         this.btnHide = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         addChild(this.btnHide);
         this.splitUI = UIManager.getUISkin("split_line2");
         this.pane1.addChild(this.splitUI);
         this.splitUI.width = 233;
         this.btnHide.x = this.btnOpen.x = this.bg.width;
         this.proWest.x = 21;
         this.proWest.y = 79;
         this.proNorth.x = 100;
         this.proNorth.y = 79;
         this.proSouth.x = 176;
         this.proSouth.y = 79;
         this.lbl3.x = 7;
         this.lbl3.y = 42;
         this.btnPersonal.x = 49;
         this.btnPersonal.y = 19;
         this.lblValue.x = 133;
         this.lblValue.y = 289;
         this.lbl4.x = 58;
         this.lbl4.y = 42;
         this.btnCamp.x = 130;
         this.btnCamp.y = 19;
         this.btnOpen.x = 221;
         this.btnOpen.y = 0;
         this.btnHide.x = 221;
         this.btnHide.y = 0;
         this.valuelbl1.x = 14;
         this.valuelbl1.y = 271;
         this.lblName.x = 40;
         this.lblName.y = 288;
         this.lbl1.x = 74;
         this.lbl1.y = 0;
         this.titleSkin1.x = 174;
         this.titleSkin1.y = 43;
         this.titleSkin2.x = 98;
         this.titleSkin2.y = 43;
         this.valuelbl2.x = 93;
         this.valuelbl2.y = 271;
         this.splitUI.x = 2;
         this.splitUI.y = 64;
         this.titleSkin3.x = 18;
         this.titleSkin3.y = 42;
         this.valuelbl3.x = 171;
         this.valuelbl3.y = 271;
         this.lbl8.x = 25;
         this.lbl8.y = 289;
         this.lbl5.x = 155;
         this.lbl5.y = 42;
         this.valuelbl1.x += 13;
         this.valuelbl2.x += 13;
         this.valuelbl3.x += 13;
      }
      
      public function getPane1() : UISprite
      {
         return this.pane1;
      }
      
      public function get contentPane() : UISprite
      {
         return this.pane;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

