package game.modules.guildClub.view.guildDefend
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.guildClub.mediator.GuildDefendRankMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class GuildDefendRankPane extends ModulePart implements IModulePart
   {
      
      public var lbl1:Label;
      
      public var lbl2:Label;
      
      public var btnPersonal:MouseTabButton;
      
      public var showPic:Bitmap;
      
      public var lbl3:Label;
      
      public var lbl4:Label;
      
      public var lbl8:Label;
      
      public var lblName:Label;
      
      public var lblValue:Label;
      
      public var list:Array = [];
      
      private var bg:Bitmap;
      
      public var pane1:UISprite;
      
      private var pane:UISprite;
      
      public var btnOpen:ImgButton;
      
      public var btnHide:ImgButton;
      
      public var splitUI:UISkin;
      
      public var lbl5:Label;
      
      public function GuildDefendRankPane()
      {
         super();
         this.init();
         this.mouseEnabled = false;
         AppFacade.instance.registerMediator(new GuildDefendRankMediator(this));
      }
      
      private function init() : void
      {
         this.pane = new UISprite();
         this.addChild(this.pane);
         this.pane.mouseEnabled = false;
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,240,312,10,10);
         _loc1_.graphics.endFill();
         this.bg = new Bitmap(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         this.bg.bitmapData.draw(_loc1_);
         this.pane.addChild(this.bg);
         this.pane1 = new UISprite();
         this.pane.addChild(this.pane1);
         this.lbl1 = new Label(Globalization.getString("Gl.413"),TextFormatLib.format_0xFFB932_12px);
         this.pane.addChild(this.lbl1);
         this.lbl3 = new Label(Globalization.getString("Gl.146"),TextFormatLib.format_0xFFB932_12px);
         this.pane1.addChild(this.lbl3);
         this.lbl4 = new Label(Globalization.getString("Gl.147"),TextFormatLib.format_0xFFB932_12px);
         this.pane1.addChild(this.lbl4);
         this.lbl5 = new Label(Globalization.getString("Gl.148"),TextFormatLib.format_0xFFB932_12px);
         this.pane1.addChild(this.lbl5);
         this.lblName = new Label(MainData.getInstance().userData.uname,TextFormatLib.format_Verdana_0x00FF00_12px);
         this.pane.addChild(this.lblName);
         this.lbl8 = new Label("-",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.pane.addChild(this.lbl8);
         this.lblValue = new Label("value",TextFormatLib.format_Verdana_0x00FF00_12px);
         this.pane.addChild(this.lblValue);
         var _loc2_:String = Guid.getUID();
         this.btnPersonal = new MouseTabButton(Globalization.getString("Gl.149"),false,false,null,_loc2_);
         this.btnPersonal.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         this.btnPersonal.width = 63;
         this.pane.addChild(this.btnPersonal);
         this.btnOpen = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         addChild(this.btnOpen);
         this.btnHide = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         addChild(this.btnHide);
         this.splitUI = UIManager.getUISkin("split_line2");
         this.pane1.addChild(this.splitUI);
         this.splitUI.width = 233;
         this.btnHide.x = this.btnOpen.x = this.bg.width;
         this.lbl3.x = 7;
         this.lbl3.y = 42;
         this.btnPersonal.x = 88;
         this.btnPersonal.y = 19;
         this.lblValue.x = 133;
         this.lblValue.y = 289;
         this.lbl4.x = 58;
         this.lbl4.y = 42;
         this.btnOpen.x = 221;
         this.btnOpen.y = 0;
         this.btnHide.x = 221;
         this.btnHide.y = 0;
         this.lblName.x = 40;
         this.lblName.y = 288;
         this.lbl1.x = 74;
         this.lbl1.y = 0;
         this.splitUI.x = 2;
         this.splitUI.y = 64;
         this.lbl8.x = 25;
         this.lbl8.y = 289;
         this.lbl5.x = 155;
         this.lbl5.y = 42;
      }
      
      public function getPane1() : UISprite
      {
         return this.pane1;
      }
      
      public function get contentPane() : UISprite
      {
         return this.pane;
      }
   }
}

