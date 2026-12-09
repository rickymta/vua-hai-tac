package game.modules.research.view
{
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.MultiLabel;
   import mmo.ui.control.pane.TitlePane;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.CountTimer;
   import util.Globalization;
   
   public class ResearchWin extends PopUpWindow
   {
      
      private var lbl1:Label;
      
      private var lbl2:Label;
      
      private var lbl3:Label;
      
      private var lbl4:Label;
      
      private var lbl5:Label;
      
      private var lbl6:Label;
      
      private var lbl7:Label;
      
      private var lbl8:Label;
      
      private var lbl9:Label;
      
      private var lbl10:Label;
      
      private var lbl11:Label;
      
      public var upSprite:UISprite;
      
      public var btnupLevel:Button;
      
      public var btnclear:ImgButton;
      
      public var lblname:Label;
      
      public var lbllevel:Label;
      
      public var lblLimit:Label;
      
      public var lblConsumption:Label;
      
      public var lbldesc:MultiLabel;
      
      public var coolTime:CountTimer;
      
      public var listPane:UISprite;
      
      public var bmp:AutoLoadBmp;
      
      public var scro:ScrollPane;
      
      private var bgskin1:TitlePane;
      
      private var bgskin2:UISkin;
      
      private var split1:UISkin;
      
      private var split2:UISkin;
      
      private var split3:UISkin;
      
      private var split4:UISkin;
      
      public var lbluptime:ItemContent;
      
      public var lblcooltime:ItemContent;
      
      public var lblExperience:ItemContent;
      
      public var btnOpenVip:Button;
      
      private var headerBg:UISkin;
      
      public function ResearchWin()
      {
         super(640,370);
         this.setTitleImageData(AssetManager.getImgData("title_study"));
         this.bgskin1 = new TitlePane(Globalization.getString("Globalization.201"));
         addChildToPane(this.bgskin1);
         this.bgskin1.x = 10;
         this.bgskin1.setSize(616,296);
         this.bgskin2 = UIManager.getUISkin("pane_bg");
         this.bgskin2.setSize(150,276);
         this.bgskin2.x = 465;
         this.bgskin2.y = this.bgskin1.y;
         this.lbluptime = new ItemContent(125);
         this.lbluptime.title = Globalization.getString("Globalization.203");
         this.lbluptime.x = 13;
         this.lbluptime.y = 304;
         this.lblExperience = new ItemContent(155);
         addToPane(this.lblExperience);
         this.lblExperience.title = Globalization.getString("Globalization.205");
         this.lblExperience.x = 13;
         this.lblExperience.y = 304;
         this.lblcooltime = new ItemContent(130,null,TextFormatLib.format_0xFF0000_12px);
         addToPane(this.lblcooltime);
         this.lblcooltime.title = Globalization.getString("Globalization.204");
         this.lblcooltime.x = this.lblExperience.x + 167;
         this.lblcooltime.y = this.lblExperience.y;
         this.btnclear = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         addToPane(this.btnclear);
         this.btnclear.y = this.lblcooltime.y + 2;
         this.btnclear.x = this.lblcooltime.x + 129;
         this.btnclear.setToolTip(Globalization.getString("Gl.21"));
         this.lbl8 = new Label(Globalization.getString("Globalization.206"),TextFormatLib.format_0xFFED89_12px);
         this.lbl8.y = 114;
         this.lbl8.x = 476;
         this.split1 = UIManager.getUISkin("split_line");
         this.split1.x = this.lbl8.x;
         this.split1.y = this.lbl8.y + 21;
         this.lbl9 = new Label(Globalization.getString("Globalization.207"),TextFormatLib.format_0xFFED89_12px);
         this.lbl9.x = this.lbl8.x;
         this.lbl9.y = this.lbl8.y + 23;
         this.split2 = UIManager.getUISkin("split_line");
         this.split2.x = this.lbl9.x;
         this.split2.y = this.lbl9.y + 21;
         this.lbl10 = new Label(Globalization.getString("Globalization.208"),TextFormatLib.format_0xFFED89_12px);
         this.lbl10.x = this.lbl9.x;
         this.lbl10.y = this.lbl9.y + 23;
         this.split3 = UIManager.getUISkin("split_line");
         this.split3.x = this.lbl10.x;
         this.split3.y = this.lbl10.y + 21;
         this.lbl11 = new Label(Globalization.getString("Globalization.209"),TextFormatLib.format_0xFFED89_12px);
         this.lbl11.x = this.lbl10.x;
         this.lbl11.y = this.lbl10.y + 23;
         this.split4 = UIManager.getUISkin("split_line");
         this.split4.x = this.lbl11.x;
         this.split4.y = this.lbl11.y + 21;
         this.lblname = new Label("name",TextFormatLib.format_0xFFB932_12px);
         this.lblname.y = this.lbl8.y;
         this.lblname.x = this.lbl8.x + 37;
         this.lbllevel = new Label("level",TextFormatLib.format_0xFFB932_12px);
         this.lbllevel.x = this.lbl9.x + 37;
         this.lbllevel.y = this.lbl9.y;
         this.lblLimit = new Label(Globalization.getString("Globalization.208"),TextFormatLib.format_0xFFB932_12px);
         this.lblLimit.x = this.lbl10.x + 37;
         this.lblLimit.y = this.lbl10.y;
         this.lblConsumption = new Label(Globalization.getString("Globalization.209"),TextFormatLib.format_0xFFB932_12px);
         this.lblConsumption.x = this.lbl11.x + 37;
         this.lblConsumption.y = this.lbl11.y;
         this.lbldesc = new MultiLabel(126,0,TextFormatLib.format_0x00FF00_12px);
         this.lbldesc.x = this.lbl8.x;
         this.lbldesc.y = this.lbl11.y + 23;
         this.upSprite = new UISprite();
         addToPane(this.upSprite);
         this.upSprite.x = 505;
         this.upSprite.y = 246;
         this.btnupLevel = new Button(Globalization.getString("Globalization.210"),TextFormatLib.format_0xFFED89_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnupLevel.setTextOffset(0,-2);
         this.btnOpenVip = new Button(Globalization.getString("Gl.22"),null,90,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         addChild(this.btnOpenVip);
         this.btnOpenVip.x = 513;
         this.btnOpenVip.y = 335;
         this.headerBg = UIManager.getUISkin("icon_bg");
         this.headerBg.x = 505;
         this.headerBg.y = 35;
         this.bmp = new AutoLoadBmp();
         this.bmp.x = this.headerBg.x;
         this.bmp.y = this.headerBg.y;
         this.scro = new ScrollPane(595,255);
         addToPane(this.scro);
         this.scro.x = 20;
         this.scro.y = 30;
         this.listPane = new UISprite();
         this.scro.addToPane(this.listPane);
         this.coolTime = new CountTimer();
         AppFacade.instance.registerMediator(new ResearchWinMediator(null,this));
         this.isLive = false;
      }
      
      override public function close() : void
      {
         ResearchToolTips.ins.hide();
         this.hideGuide();
         this.coolTime.stop();
         super.close();
      }
      
      public function hideGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ResearchWinMediator.NAME);
         super.dispose();
      }
   }
}

