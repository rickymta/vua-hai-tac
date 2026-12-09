package warena.MVC.view.component
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.user.RolesManager;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import mx.utils.StringUtil;
   import util.Globalization;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.MVC.model.GameArenaProxy;
   import warena.MVC.view.component.prize.ArenaPrizeItem;
   import warena.MVC.view.component.topListUI.ArenaTopListWindow;
   import warena.MVC.view.component.win.ArenaPrizeWin;
   import warena.arenaConst.ArenaConst;
   import warena.model.PrizeInfoOfArena;
   import warena.util.ArenaPrizeCaculator;
   
   public class ArenaMainView extends UISprite
   {
      
      private var baseInfo:ArenaPlayerInfo;
      
      private var topRankInfo:ArenaTopListWindow;
      
      public var window:ArenaChallengePannel;
      
      private var title:UISkin;
      
      private var mainTable:UISkin;
      
      private var userimg:AutoLoadBmp;
      
      private var exitButton:Button;
      
      private var broadSkin:UISkin;
      
      public var prizeInfo:GetPrizeComponent;
      
      public var jianglixinxiLabel:Label;
      
      public var jianglixinxiValue:Label;
      
      public var noticeEndSession:Label;
      
      public var myPrize:ArenaPrizeItem;
      
      private var _viewRewardBtn:SimpleButton;
      
      public function ArenaMainView()
      {
         super();
         this.addUI();
      }
      
      public function refresh() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:PrizeInfoOfArena = null;
         this.baseInfo.refresh();
         this.window.refresh();
         var _loc3_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc3_)
         {
            _loc1_ = _loc3_.arenaModel.currentPosition;
            _loc2_ = ArenaPrizeCaculator.getPrize(_loc1_);
            this.myPrize.setPrize(_loc2_);
            this.jianglixinxiValue.setText(StringUtil.substitute(Globalization.getString("warena.40"),_loc1_));
            this.jianglixinxiValue.x = this.jianglixinxiLabel.x + this.jianglixinxiLabel.width / 2 - this.jianglixinxiValue.width / 2;
            if(!_loc3_.arenaModel.isInReward && _loc3_.arenaModel.rewardTime > 0)
            {
               this.prizeInfo.setLeftTime(_loc3_.arenaModel.rewardTime);
               this.noticeEndSession.visible = false;
               this.window.rankingLabel.visible = true;
               this.window.rankingValue.visible = true;
            }
            else
            {
               this.prizeInfo.setLeftTime(0);
            }
         }
         this.requestRanking();
      }
      
      public function requestRanking() : void
      {
         var _loc1_:GameArenaProxy = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
         _loc1_.getPositionList();
      }
      
      public function refreshMyName() : void
      {
         this.baseInfo.nameValue.text = MainData.getInstance().userData.uname;
      }
      
      public function stageResize() : void
      {
         if(this.mainTable != null)
         {
            this.mainTable.x = (Core.stgW - this.mainTable.width) / 2;
            this.mainTable.y = (Core.stgH - this.mainTable.height) / 2 - 27;
         }
         if(this.title != null)
         {
            this.title.x = (Core.stgW - this.title.width) / 2;
            this.title.y = (Core.stgH - this.title.height) / 2 - 277;
         }
         if(this.topRankInfo != null)
         {
            this.topRankInfo.x = this.mainTable.x + this.mainTable.width + 20;
            this.topRankInfo.y = this.baseInfo.y;
         }
         if(this.window != null)
         {
            this.window.x = this.mainTable.x + 18;
            this.window.y = this.mainTable.y + 185;
         }
         if(this.exitButton != null)
         {
            this.exitButton.x = Core.stgW - this.exitButton.width - 20;
         }
         if(this._viewRewardBtn != null)
         {
            this._viewRewardBtn.x = this.exitButton.x - this._viewRewardBtn.width - 10;
            this._viewRewardBtn.y = this.exitButton.y + 36;
         }
         if(this.broadSkin != null)
         {
            this.broadSkin.x = Core.stgW - this.broadSkin.width - 70;
            this.broadSkin.y = Core.stgH * 0.117;
         }
         if(this.jianglixinxiLabel != null)
         {
            this.jianglixinxiLabel.x = this.broadSkin.x + 80;
            this.jianglixinxiLabel.y = Core.stgH * 0.121;
         }
         if(this.myPrize != null)
         {
            this.myPrize.x = this.mainTable.x - 29 + 20;
            this.myPrize.y = this.mainTable.y + 64;
         }
         if(this.jianglixinxiLabel != null)
         {
            this.jianglixinxiLabel.x = this.mainTable.x + 27;
            this.jianglixinxiLabel.y = this.mainTable.y + 65;
         }
         if(this.noticeEndSession != null)
         {
            this.noticeEndSession.x = this.mainTable.x + this.mainTable.width / 2 - this.noticeEndSession.width / 2;
            this.noticeEndSession.y = this.jianglixinxiLabel.y - 32;
         }
         if(this.jianglixinxiValue != null)
         {
            this.jianglixinxiValue.y = this.jianglixinxiLabel.y + 15;
         }
         if(this.prizeInfo != null)
         {
            this.prizeInfo.x = this.mainTable.x + 37;
            this.prizeInfo.y = this.mainTable.y + 107;
         }
      }
      
      private function addImg() : void
      {
         var _loc1_:String = RolesManager.instance.getHalfBodyByID(MainData.getInstance().userData.utid);
         _loc1_ = _loc1_.split(".").join("w.");
         if(Core.dataLib.chkData(UrlManager.getRoleImgUrl(_loc1_)))
         {
            this.userimg.bitmapData = Core.dataLib.getImgData(UrlManager.getRoleImgUrl(_loc1_));
         }
         else
         {
            this.userimg.setUrl(UrlManager.getRoleImgUrl(_loc1_));
         }
      }
      
      private function addUI() : void
      {
         if(!this.baseInfo)
         {
            this.baseInfo = new ArenaPlayerInfo();
         }
         if(!this.baseInfo.parent)
         {
            this.addChild(this.baseInfo);
            this.baseInfo.x = 11;
            this.baseInfo.y = 70;
         }
         if(this.userimg == null)
         {
            this.userimg = new AutoLoadBmp();
            this.userimg.x = 60;
            this.userimg.y = 198 + 7;
            this.addChild(this.userimg);
            this.addImg();
         }
         if(this.broadSkin == null)
         {
            this.broadSkin = UIManager.getUISkin("text_bg_2");
            this.broadSkin.x = 730;
            this.broadSkin.y = 77;
         }
         if(!this.broadSkin.parent)
         {
            this.addChild(this.broadSkin);
         }
         this.broadSkin.width = 465;
         this.broadSkin.height = 45;
         if(this.mainTable == null)
         {
            this.mainTable = UIManager.getUISkin("waMainTable");
            this.addChild(this.mainTable);
         }
         if(this.title == null)
         {
            this.title = UIManager.getUISkin("waTitle");
            this.addChild(this.title);
         }
         if(!this.topRankInfo)
         {
            this.topRankInfo = new ArenaTopListWindow();
         }
         if(!this.topRankInfo.parent)
         {
            this.addChild(this.topRankInfo);
         }
         if(!this.window)
         {
            this.window = new ArenaChallengePannel();
         }
         if(!this.window.parent)
         {
            this.addChild(this.window);
         }
         if(this.exitButton == null)
         {
            this.exitButton = new Button("",null,45,UIManager.getMultiUISkin("btn_return"));
            this.addChild(this.exitButton);
            this.exitButton.x = Core.stgW - this.exitButton.width - 20;
            this.exitButton.y = 5;
            this.exitButton.addEventListener(MouseEvent.CLICK,this.handleExitClick);
         }
         this.jianglixinxiLabel = new Label(Globalization.getString("arena.41") + ":",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.addChild(this.jianglixinxiLabel);
         this.jianglixinxiValue = new Label("",TextFormatLib.format_0xFFFFFF_14px);
         this.addChild(this.jianglixinxiValue);
         this.noticeEndSession = new Label(Globalization.getString("arena.46") + ":",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.addChild(this.noticeEndSession);
         this.noticeEndSession.visible = false;
         this.myPrize = new ArenaPrizeItem();
         this.addChild(this.myPrize);
         this._viewRewardBtn = AssetManager.getObject("ViewKingPrizeBtn") as SimpleButton;
         this._viewRewardBtn.addEventListener(MouseEvent.CLICK,this.viewPrizeHandler);
         this.addChild(this._viewRewardBtn);
         if(!this.prizeInfo)
         {
            this.prizeInfo = new GetPrizeComponent();
            this.prizeInfo.addEventListener(GetPrizeComponent.END_SESSION,this.noticeEndSessionHandler);
         }
         if(!this.prizeInfo.parent)
         {
            this.addChild(this.prizeInfo);
         }
         this.stageResize();
      }
      
      private function noticeEndSessionHandler(param1:Event) : void
      {
         this.noticeEndSession.visible = true;
         this.window.rankingLabel.visible = false;
         this.window.rankingValue.visible = false;
      }
      
      protected function handleExitClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(ArenaConst.ARENA_REQUEST_QUIT);
      }
      
      public function updateRanking() : void
      {
         this.topRankInfo.show();
      }
      
      private function viewPrizeHandler(param1:MouseEvent) : void
      {
         var _loc2_:ArenaPrizeWin = new ArenaPrizeWin();
         PopUpCenter.addPopUp(ArenaPrizeWin.NAME,_loc2_,true,true);
      }
   }
}

