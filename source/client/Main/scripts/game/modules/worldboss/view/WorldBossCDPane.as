package game.modules.worldboss.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.mediator.WorldBossCDPaneMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModulePart;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class WorldBossCDPane extends ModulePart implements IModulePart
   {
      
      public var lblCDtime:Label;
      
      public var lbl1:Label;
      
      public var btnExp:ImgButton;
      
      public var btnGold:ImgButton;
      
      public var btnrevive:ImgButton;
      
      public var btnClearCd:ImgButton;
      
      public var lblinc:Label;
      
      public var arrowUi:UISkin;
      
      public var uiinc:UISprite;
      
      public var btnUseLineUp:Button;
      
      public var isUseLineUp:int = 1;
      
      public function WorldBossCDPane()
      {
         super();
         this.init();
         this.isLive = true;
         AppFacade.instance.registerMediator(new WorldBossCDPaneMediator(null,this));
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("info_bg");
         addChild(_loc1_);
         _loc1_.setSize(320,57);
         this.btnExp = new ImgButton(UIManager.getMultiUISkin("btn_inspire_exp"));
         addChild(this.btnExp);
         this.btnExp.y = 7;
         this.btnExp.x = 5;
         this.btnGold = new ImgButton(UIManager.getMultiUISkin("btn_inspire_gold"));
         addChild(this.btnGold);
         this.btnGold.y = this.btnExp.y;
         this.btnGold.x = this.btnExp.x + 40;
         this.btnrevive = new ImgButton(UIManager.getMultiUISkin("btn_revive"));
         addChild(this.btnrevive);
         this.btnrevive.y = this.btnExp.y;
         this.btnrevive.x = this.btnGold.x + 40;
         this.lbl1 = new Label(Globalization.getString("Gl.144"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl1);
         this.lbl1.x = 138;
         this.lbl1.y = 30;
         this.btnUseLineUp = new Button(Globalization.getString("saveBossLineUp.3"),null,120,UIManager.getMultiUISkin("button_red"));
         addChild(this.btnUseLineUp);
         this.btnUseLineUp;
         this.btnUseLineUp.x = this.lbl1.x + 60;
         this.btnUseLineUp.y = 0;
         this.btnUseLineUp.text = Globalization.getString("saveBossLineUp.5");
         this.isUseLineUp = 0;
         if(BossInfo.ins().savedFormation)
         {
            this.btnUseLineUp.buttonMode = true;
            this.btnUseLineUp.mouseChildren = true;
            this.btnUseLineUp.filters = null;
            this.btnUseLineUp.enabled = true;
            this.btnUseLineUp.unSetToolTip();
            this.btnUseLineUp.addEventListener(MouseEvent.CLICK,this.useLineUpHandler);
         }
         else
         {
            this.btnUseLineUp.filters = [FilterLib.enbaleFilter];
            this.btnUseLineUp.setToolTip(Globalization.getString("saveBossLineUp.4"));
            this.btnUseLineUp.removeEventListener(MouseEvent.CLICK,this.useLineUpHandler);
         }
         this.lblCDtime = new Label("00:00:00",TextFormatLib.format_0x00a8ff_12px);
         addChild(this.lblCDtime);
         this.lblCDtime.x = this.lbl1.x + 70;
         this.lblCDtime.y = this.lbl1.y;
         this.btnClearCd = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         addChild(this.btnClearCd);
         this.btnClearCd.x = 270;
         this.btnClearCd.y = this.lblCDtime.y + 3;
         this.uiinc = new UISprite();
         addChild(this.uiinc);
         this.uiinc.x = 148;
         this.uiinc.y = 13;
         this.arrowUi = UIManager.getUISkin("arrowboss");
         this.uiinc.addChild(this.arrowUi);
         this.lblinc = new Label("+30%",TextFormatLib.format_0x00FF00_12px);
         this.uiinc.addChild(this.lblinc);
         this.lblinc.x = 170 - 148;
      }
      
      public function refreshBtn() : void
      {
         this.btnUseLineUp.mouseChildren = true;
         this.btnUseLineUp.buttonMode = true;
         this.btnUseLineUp.filters = null;
         this.btnUseLineUp.enabled = true;
         this.btnUseLineUp.unSetToolTip();
         this.btnUseLineUp.addEventListener(MouseEvent.CLICK,this.useLineUpHandler);
      }
      
      private function useLineUpHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CLICK_LINEUP_BTN);
      }
      
      public function changeBtnName() : void
      {
         this.btnUseLineUp.text = Globalization.getString("saveBossLineUp.5");
         this.isUseLineUp = 0;
      }
      
      override public function show(param1:Object) : void
      {
         this.visible = true;
         super.show(param1);
      }
   }
}

