package pushtowerfight.view
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import pushtowerfight.mediator.PushRankListMediator;
   import pushtowerfight.mediator.PushTowerMediator;
   import pushtowerfight.mediator.PushTowerSmallMediator;
   import pushtowerfight.model.DataProxy;
   import pushtowerfight.model.ServiceProxy;
   import util.Globalization;
   
   public class PushTowerScene extends ModulePart
   {
      
      public static const BTN_BUY_TIMES:String = "btnBuyTimes";
      
      public static const BTN_VIEW_REWORD:String = "btnViewReword";
      
      private var _facade:AppFacade;
      
      private var ripple:UISkin;
      
      public var headImg:UISkin;
      
      public var levelTxt:Label;
      
      public var hasExp:UISkin;
      
      public var maskUI:UISkin;
      
      public var expTxt:Label;
      
      public var loseNum:Label;
      
      public var buyNum:Button;
      
      public var btnLeave:Button;
      
      public var btnHelp:Button;
      
      public var btnBattlelog:Button;
      
      public var bigView:PushCopyBigView;
      
      public var smallView:PushCopySmallView;
      
      public var rankView:RankList;
      
      private var _buyTimes:BuyTimesComp;
      
      private var _viewReword:RewordComp;
      
      private var _btnViewReword:ImgButton;
      
      public var sp:UISprite;
      
      private var uiExp:UISkin;
      
      private var level:UISkin;
      
      private var title:UISkin;
      
      private var loserTitle:UISkin;
      
      public function PushTowerScene()
      {
         super();
         this.isLive = false;
         this.ripple = UIManager.getUISkin("pushCopyToweBg");
         addChild(this.ripple);
         this.title = UIManager.getUISkin("tuituTitle");
         addChild(this.title);
         this.sp = new UISprite();
         addChild(this.sp);
         this.headImg = UIManager.getUISkin("tuituFightLevel");
         this.sp.addChild(this.headImg);
         this.level = UIManager.getUISkin("heroLevel");
         this.sp.addChild(this.level);
         this.levelTxt = new Label("",TextFormatLib.format_0xfff832_24px,[FilterLib.glow_0x272727]);
         this.sp.addChild(this.levelTxt);
         this.uiExp = UIManager.getUISkin("expUiskin");
         this.uiExp.setSize(188,28);
         this.sp.addChild(this.uiExp);
         this.hasExp = UIManager.getUISkin("maskBg");
         this.sp.addChild(this.hasExp);
         this.maskUI = UIManager.getUISkin("expLevelUI");
         this.sp.addChild(this.maskUI);
         this.expTxt = new Label("",TextFormatLib.format_0xFFB932_11px,[FilterLib.glow_0x272727]);
         this.sp.addChild(this.expTxt);
         this.loserTitle = UIManager.getUISkin("loserTitle");
         addChild(this.loserTitle);
         this.loseNum = new Label("",TextFormatLib.format_0xfff832_30px,[FilterLib.glow_0x272727]);
         addChild(this.loseNum);
         this.buyNum = new Button(Globalization.getString("union.45"),null,80,UIManager.getMultiUISkin("button_big"));
         addChild(this.buyNum);
         this.buyNum.name = BTN_BUY_TIMES;
         this.btnLeave = new Button("",null,120,UIManager.getMultiUISkin("btn_back"));
         addChild(this.btnLeave);
         this.btnLeave.addEventListener(MouseEvent.CLICK,this.onLevel);
         this.btnHelp = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         addChild(this.btnHelp);
         this.btnHelp.addEventListener(MouseEvent.CLICK,this.helpClick);
         this.btnBattlelog = new Button("",null,120,UIManager.getMultiUISkin("myReplayBtn"));
         addChild(this.btnBattlelog);
         this.btnBattlelog.addEventListener(MouseEvent.CLICK,this.battlelogClick);
         this._btnViewReword = addChild(new ImgButton(UIManager.getMultiUISkin("PushCopyChangeViewReward"))) as ImgButton;
         this._btnViewReword.name = BTN_VIEW_REWORD;
         this.bigView = new PushCopyBigView();
         addChild(this.bigView);
         this.smallView = new PushCopySmallView();
         addChild(this.smallView);
         this.rankView = new RankList();
         addChild(this.rankView);
         this._buyTimes = new BuyTimesComp();
         this._viewReword = new RewordComp();
         this.layout();
         this._initMVC();
      }
      
      public function openBuyTimes(param1:int, param2:int, param3:int) : void
      {
         this._buyTimes.setData(param1,param2,param3);
         PopUpCenter.addPopUp(BuyTimesComp.NAME,this._buyTimes,true,true);
      }
      
      public function openViewReword(param1:int, param2:int) : void
      {
         this._viewReword.prizeUI.setRankHighBg(param1,param2);
         PopUpCenter.addPopUp(BuyTimesComp.NAME,this._viewReword,true,true);
      }
      
      private function battlelogClick(param1:MouseEvent) : void
      {
         var _loc2_:ReplayWindow = new ReplayWindow();
         PopUpCenter.addPopUp(ReplayWindow.NAME,_loc2_,false,true);
         _loc2_.x = 500;
         _loc2_.y = 100;
      }
      
      private function helpClick(param1:MouseEvent) : void
      {
         var _loc2_:HelpTowerWin = new HelpTowerWin();
         PopUpCenter.addPopUp(HelpTowerWin.NAME,_loc2_,true,true);
      }
      
      private function onLevel(param1:MouseEvent) : void
      {
         this.dispose();
         GameScene.closeScene(GameScene.MODULE_PUSHCOPY_MATCH);
      }
      
      public function layout() : void
      {
         this.title.x = 10 / 1260 * Core.stgW;
         this.title.y = 20 / 660 * Core.stgH;
         this.headImg.x = 150 / 1260 * Core.stgW;
         this.headImg.y = 25 / 660 * Core.stgH;
         this.level.x = 270 / 1260 * Core.stgW;
         this.level.y = 41 / 660 * Core.stgH;
         this.levelTxt.x = 315 / 1260 * Core.stgW;
         this.levelTxt.y = 41 / 660 * Core.stgH;
         this.uiExp.x = 213 / 1260 * Core.stgW;
         this.uiExp.y = 65 / 660 * Core.stgH;
         this.hasExp.x = 226 / 1260 * Core.stgW;
         this.hasExp.y = 73 / 660 * Core.stgH;
         this.maskUI.x = 225 / 1260 * Core.stgW;
         this.maskUI.y = 75 / 660 * Core.stgH;
         this.expTxt.x = 283 / 1260 * Core.stgW;
         this.expTxt.y = 72 / 660 * Core.stgH;
         this.loseNum.x = 644 / 1260 * Core.stgW;
         this.loseNum.y = 48 / 660 * Core.stgH;
         this.loserTitle.x = 480 / 1260 * Core.stgW;
         this.loserTitle.y = 50 / 660 * Core.stgH;
         this.buyNum.x = 700 / 1260 * Core.stgW;
         this.buyNum.y = 52 / 660 * Core.stgH;
         this.bigView.x = 210 / 1260 * Core.stgW;
         this.bigView.y = 325 / 660 * Core.stgH;
         this.smallView.x = 490 / 1260 * Core.stgW;
         this.smallView.y = 85 / 660 * Core.stgH;
         this.rankView.x = 980 / 1260 * Core.stgW;
         this.rankView.y = 120 / 660 * Core.stgH;
         this.btnLeave.x = Core.stgW - 15 - this.btnLeave.width;
         this.btnLeave.y = 7;
         this.btnHelp.x = this.btnLeave.x - 15 - this.btnHelp.width;
         this.btnHelp.y = this.btnLeave.y;
         this.btnBattlelog.x = this.btnHelp.x - 15 - this.btnBattlelog.width;
         this.btnBattlelog.y = this.btnHelp.y;
         this._btnViewReword.x = this.btnBattlelog.x - 15 - this._btnViewReword.width;
         this._btnViewReword.y = this.btnBattlelog.y;
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         this._disposeDisplayObject();
         this._removeMVC();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
         if(this._buyTimes)
         {
            if(this._buyTimes.isShow)
            {
               this._buyTimes.isLive = false;
               this._buyTimes.close();
            }
            else
            {
               this._buyTimes.dispose();
            }
            this._buyTimes = null;
         }
         if(this._viewReword)
         {
            if(this._viewReword.isShow)
            {
               this._viewReword.isLive = false;
               this._viewReword.close();
            }
            else
            {
               this._viewReword.dispose();
            }
            this._buyTimes = null;
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._facade.registerProxy(new DataProxy());
         this._facade.registerProxy(new ServiceProxy());
         this._facade.registerMediator(new PushTowerMediator(this));
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(PushTowerMediator.NAME);
         this._facade.removeMediator(PushTowerSmallMediator.Name);
         this._facade.removeMediator(PushRankListMediator.NAME);
      }
      
      public function get buyTimes() : BuyTimesComp
      {
         return this._buyTimes;
      }
      
      public function get viewReword() : RewordComp
      {
         return this._viewReword;
      }
   }
}

