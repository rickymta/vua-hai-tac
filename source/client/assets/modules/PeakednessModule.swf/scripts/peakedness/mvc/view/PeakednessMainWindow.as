package peakedness.mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.core.scene.GameScene;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import peakedness.mvc.mediator.PeakednessMainMediator;
   import peakedness.mvc.view.win.PeakednessBoxWin;
   import peakedness.mvc.view.win.PeakednessChooseWin;
   import util.Globalization;
   
   public class PeakednessMainWindow extends ModulePart
   {
      
      public var chooseUI:PeakednessChooseWin;
      
      public var helpBtn:ImgButton;
      
      public var formationBtn:ImgButton;
      
      public var tf_Star:Label;
      
      public var tf_Reset:Label;
      
      public var tf_Challenge:Label;
      
      public var tf_Score:Label;
      
      public var btn_reset:Button;
      
      public var btn_buy:Button;
      
      public var hireBtn:ImgButton;
      
      public var shopBtn:ImgButton;
      
      public var boxWin:PeakednessBoxWin;
      
      public var bagBtn:ImgButton;
      
      public var partnerBtn:ImgButton;
      
      public function PeakednessMainWindow()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("peakednessBg");
         this.addChild(_loc1_);
         this.initUI();
         AppFacade.instance.registerMediator(new PeakednessMainMediator(this));
      }
      
      private function initUI() : void
      {
         var uiskin:UISkin;
         var backBtn:ImgButton = new ImgButton(UIManager.getMultiUISkin("exitArenaBtn"));
         this.addChild(backBtn);
         backBtn.x = 1185;
         backBtn.y = -5;
         backBtn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            GameScene.closeScene(GameScene.PEAKEDNESS);
            var _loc2_:* = GlobalDataManager.instance.heroInfo;
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
         });
         this.boxWin = new PeakednessBoxWin();
         this.boxWin.x = -15;
         this.boxWin.y = 55;
         this.addChild(this.boxWin);
         this.shopBtn = new ImgButton(UIManager.getMultiUISkin("btn_shop"));
         this.addChild(this.shopBtn);
         this.shopBtn.x = 1055;
         this.shopBtn.y = 0;
         this.helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this.addChild(this.helpBtn);
         this.helpBtn.x = 900;
         this.helpBtn.y = 5;
         this.formationBtn = new ImgButton(UIManager.getMultiUISkin("formation"));
         this.addChild(this.formationBtn);
         this.formationBtn.x = 1010;
         this.formationBtn.y = -2;
         this.hireBtn = new ImgButton(UIManager.getMultiUISkin("btn_hire"));
         this.addChild(this.hireBtn);
         this.hireBtn.x = 830;
         this.hireBtn.y = 0;
         this.bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this.addChild(this.bagBtn);
         this.bagBtn.x = 1130;
         this.bagBtn.y = -2;
         this.partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner"));
         this.addChild(this.partnerBtn);
         this.partnerBtn.x = 960;
         this.partnerBtn.y = 5;
         this.chooseUI = new PeakednessChooseWin();
         this.chooseUI.x = 35;
         this.addChild(this.chooseUI);
         uiskin = UIManager.getUISkin("tf_changellaTimes");
         this.addChild(uiskin);
         uiskin.x = 975;
         uiskin.y = 578;
         this.tf_Challenge = new Label("8/8",new TextFormat("Verdana",16,16763904),[FilterLib.glow_0x272727]);
         this.addChild(this.tf_Challenge);
         this.tf_Challenge.x = 1105;
         this.tf_Challenge.y = 586;
         uiskin = UIManager.getUISkin("tf_resetTimes");
         this.addChild(uiskin);
         uiskin.x = 969;
         uiskin.y = 533;
         this.tf_Reset = new Label("8/8",new TextFormat("Verdana",16,16763904),[FilterLib.glow_0x272727]);
         this.addChild(this.tf_Reset);
         this.tf_Reset.x = 1105;
         this.tf_Reset.y = 542;
         this.btn_reset = new Button(Globalization.getString("peakedness.39"),null,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.addChild(this.btn_reset);
         this.btn_reset.x = 1145;
         this.btn_reset.y = 542;
         this.btn_reset.setTextOffset(0,-3);
         this.btn_reset.setToolTip(Globalization.getString("peakedness.63"));
         this.btn_buy = new Button(Globalization.getString("peakedness.40"),null,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.addChild(this.btn_buy);
         this.btn_buy.x = 1145;
         this.btn_buy.y = 584;
         this.btn_buy.setTextOffset(0,-3);
         uiskin = UIManager.getUISkin("tf_star");
         this.addChild(uiskin);
         uiskin.x = 970;
         uiskin.y = 490;
         this.tf_Star = new Label("24",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.addChild(this.tf_Star);
         this.tf_Star.x = uiskin.x + uiskin.width;
         this.tf_Star.y = uiskin.y;
         uiskin = UIManager.getUISkin("flag_star");
         this.addChild(uiskin);
         uiskin.x = this.tf_Star.x + this.tf_Star.textWidth + 9;
         uiskin.y = this.tf_Star.y;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PeakednessMainMediator.NAME);
         super.dispose();
      }
      
      override public function get width() : Number
      {
         return 1250;
      }
   }
}

