package MVC.view
{
   import MVC.model.ArenaMainDataProxy;
   import MVC.model.GameArenaProxy;
   import MVC.view.component.ArenaMainView;
   import MVC.view.component.topListUI.ArenaLuckListWindow;
   import MVC.view.component.topListUI.ArenaTopListWindow;
   import arenaConst.ArenaConst;
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.battle.BattleConst;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.window.ConfirmWindow;
   import mmo.utils.AutoLoadBmp;
   import netVO.BattleRequestVOOfArena;
   import org.puremvc.as3.interfaces.INotification;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class GameArenaMainMediator extends PirateMediator
   {
      
      public static const NAME:String = "GameArenaMainMediator";
      
      private var userimg:AutoLoadBmp;
      
      public var callBack:Function;
      
      private var iniCompletete:Boolean;
      
      private var battleRequest:BattleRequestVOOfArena;
      
      private var linkEvent:TextEvent;
      
      private var bg:Bitmap;
      
      public function GameArenaMainMediator()
      {
         super(NAME);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:ArenaMainView = null;
         if(this.viewComponent)
         {
            _loc1_ = this.viewComponent as ArenaMainView;
            _loc1_.dispose();
         }
         this.removeAll();
         this.battleRequest = null;
         this.iniCompletete = false;
         this.callBack = null;
      }
      
      override public function getViewComponent() : Object
      {
         if(this.viewComponent == null)
         {
            this.viewComponent = new ArenaMainView();
         }
         return this.viewComponent;
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().ownFormationsData,MainData.getInstance().closeGoldNoticeData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ArenaConst.ARENA_PRELOAD_COMPLETE,ArenaConst.ARENA_PRELOAD_START,ArenaConst.ARENA_ENTER_SUCCESS,ArenaConst.REFRESH_BROADCAST,ArenaConst.ARENA_REQUEST_POSITION_LIST_SUC,ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC,ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC_REFRESH_UI,ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME_SUC,ArenaConst.SHOW_UI_BUY_ARENA_BATTLE_NUMBER,ArenaConst.SHOW_UI_IN_REWARD_TIME,ArenaConst.ARENA_REFRESH_ARENA_UI,ArenaConst.SHOW_UI_ARENA_CD_TIME_ASK_WINDOW,NoticeConst.BATTLE_PLAY_END,ArenaConst.QUIT_ARENA,ArenaConst.ARENA_BATTLE_ANIMATION_START,NoticeConst.CHANGE_NAME_BACK,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:GameArenaSourceManagerMediator = null;
         var _loc3_:GameArenaProxy = null;
         var _loc4_:ArenaMainDataProxy = null;
         var _loc5_:ArenaMainView = null;
         var _loc6_:GameArenaSourceManagerMediator = null;
         var _loc7_:GameArenaSourceManagerMediator = null;
         var _loc8_:ArenaMainView = null;
         switch(param1.getName())
         {
            case ArenaConst.ARENA_PRELOAD_START:
               this.sendNotification(ArenaConst.ARENA_PRELOAD_COMPLETE);
               break;
            case ArenaConst.ARENA_PRELOAD_COMPLETE:
               if(!AppFacade.instance.hasProxy(GameArenaProxy.NAME))
               {
                  _loc3_ = new GameArenaProxy();
                  AppFacade.instance.registerProxy(_loc3_);
               }
               if(!AppFacade.instance.hasProxy(ArenaMainDataProxy.NAME))
               {
                  AppFacade.instance.registerProxy(new ArenaMainDataProxy());
               }
               else
               {
                  _loc3_ = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
               }
               _loc3_.enter();
               if(this.bg)
               {
                  if(this.bg.bitmapData)
                  {
                     this.bg.bitmapData.dispose();
                     this.bg.bitmapData = null;
                  }
                  DisplayHelper.removeFromStage(this.bg);
                  this.bg = null;
               }
               this.bg = UIManager.getUISkin("arenaBackGroundIMG");
               _loc2_ = AppFacade.instance.retrieveMediator(GameArenaSourceManagerMediator.NAME) as GameArenaSourceManagerMediator;
               DisplayHelper.removeFromStage(BattleConst.mask);
               this.bg != null && _loc2_.mainLayer.addChildAt(this.bg,0);
               if(this.userimg == null)
               {
                  this.userimg = new AutoLoadBmp();
                  this.userimg.x = 50;
                  this.userimg.y = 93;
                  _loc2_.mainLayer.addChild(this.userimg);
               }
               this.addImg();
               _loc2_.mainLayer.addChild(this.getViewComponent() as UISprite);
               GuideManager.getInstance().getRunningGuide(Step.ARENA,this.getViewComponent());
               break;
            case ArenaConst.SHOW_UI_BUY_ARENA_BATTLE_NUMBER:
               this.battleRequest = param1.getBody() as BattleRequestVOOfArena;
               this.showBuyBattleNumberUI();
               break;
            case ArenaConst.SHOW_UI_IN_REWARD_TIME:
               this.showInBattleRewardUI();
               break;
            case ArenaConst.SHOW_UI_ARENA_CD_TIME_ASK_WINDOW:
               this.battleRequest = param1.getBody() as BattleRequestVOOfArena;
               _loc4_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
               if(_loc4_ != null)
               {
                  if(_loc4_.arenaModel.isBattleInCD)
                  {
                     this.showClearCDAskWindow();
                  }
                  else
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("arena.48"),
                        "textFormat":TextFormatLib.greenbig_14px
                     });
                  }
               }
               break;
            case ArenaConst.ARENA_ENTER_SUCCESS:
               this.lock();
               this.checkDataAvialable(this.onDataComplete);
               break;
            case ArenaConst.ARENA_REQUEST_POSITION_LIST_SUC:
               this.showPositinListUI();
               break;
            case ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC:
               this.showLuckListUI();
               break;
            case ArenaConst.ARENA_REQUEST_LUCKY_LIST_SUC_REFRESH_UI:
               _loc5_ = this.viewComponent as ArenaMainView;
               if(_loc5_)
               {
                  _loc5_.refresh();
               }
               break;
            case ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME_SUC:
            case ArenaConst.ARENA_REQUEST_REFRESH_CD_TIME_SUC:
               break;
            case ArenaConst.ARENA_REFRESH_ARENA_UI:
               (this.getViewComponent() as ArenaMainView).refresh();
               break;
            case ArenaConst.ARENA_BATTLE_ANIMATION_START:
               _loc6_ = AppFacade.instance.retrieveMediator(GameArenaSourceManagerMediator.NAME) as GameArenaSourceManagerMediator;
               _loc6_.mainLayer.visible = false;
               break;
            case NoticeConst.BATTLE_PLAY_END:
               _loc7_ = AppFacade.instance.retrieveMediator(GameArenaSourceManagerMediator.NAME) as GameArenaSourceManagerMediator;
               _loc7_.mainLayer.visible = true;
               this.sendNotification(ArenaConst.ARENA_REFRESH_ARENA_UI);
               break;
            case ArenaConst.QUIT_ARENA:
               AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.getViewComponent());
               if(this.callBack != null)
               {
                  this.callBack();
                  this.callBack = null;
               }
               if(this.bg)
               {
                  if(this.bg.bitmapData)
                  {
                     this.bg.bitmapData.dispose();
                     this.bg.bitmapData = null;
                  }
                  DisplayHelper.removeFromStage(this.bg);
                  this.bg = null;
               }
               this.removeAll();
               this.viewComponent = null;
               break;
            case NoticeConst.CHANGE_NAME_BACK:
               (this.getViewComponent() as ArenaMainView).refreshMyName();
               break;
            case ArenaConst.REFRESH_BROADCAST:
               break;
            case NoticeConst.STAGE_RESIZE:
               _loc8_ = this.getViewComponent() as ArenaMainView;
               if(_loc8_)
               {
                  _loc8_.stageResize();
               }
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      protected function onLinkClick(param1:TextEvent) : void
      {
         this.linkEvent = param1;
      }
      
      private function onDataComplete() : void
      {
         (this.getViewComponent() as ArenaMainView).refresh();
         this.unlock();
      }
      
      private function lock() : void
      {
         (this.getViewComponent() as ArenaMainView).mouseChildren = false;
         (this.getViewComponent() as ArenaMainView).mouseEnabled = false;
      }
      
      private function unlock() : void
      {
         (this.getViewComponent() as ArenaMainView).mouseChildren = true;
         (this.getViewComponent() as ArenaMainView).mouseEnabled = true;
      }
      
      private function removeAll() : void
      {
         AppFacade.instance.removeProxy(ArenaMainDataProxy.NAME);
         AppFacade.instance.removeProxy(GameArenaProxy.NAME);
         AppFacade.instance.removeMediator(GameArenaSourceManagerMediator.NAME);
         AppFacade.instance.removeMediator(GameArenaPreloadMediator.NAME);
      }
      
      private function showInBattleRewardUI() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            _loc2_ = _loc1_.arenaModel.rewarLeftTime;
            _loc3_ = _loc2_ / (1000 * 60);
            _loc4_ = (_loc2_ - 1000 * 60 * _loc3_) / 1000;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("arena.49") + ":" + _loc3_ + Globalization.getString("arena.50") + _loc4_ + Globalization.getString("arena.51") + Globalization.getString("arena.52"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
      }
      
      private function showBuyBattleNumberUI() : void
      {
         var _loc2_:VIPData = null;
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            if(_loc1_.arenaModel.canBugNum > 0)
            {
               _loc2_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
               PopUpCenter.confirmWin(Globalization.getString("arena.53") + "\n" + _loc2_.getArenaBuyPlayTimeCost() + Globalization.getString("arena.54") + "\n" + "※" + Globalization.getString("arena.55") + _loc1_.arenaModel.canBugNum + Globalization.getString("hero.41"),this.handleBuyBattleTime,null,0,true);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"※" + Globalization.getString("arena.56"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
         }
      }
      
      private function showPositinListUI() : void
      {
         if(PopUpCenter.containsWin(ArenaTopListWindow.NAME))
         {
            PopUpCenter.removePopUp(ArenaTopListWindow.NAME);
         }
         var _loc1_:ArenaTopListWindow = new ArenaTopListWindow();
         PopUpCenter.addPopUp(ArenaTopListWindow.NAME,_loc1_,true,true);
      }
      
      private function showLuckListUI() : void
      {
         if(PopUpCenter.containsWin(ArenaLuckListWindow.NAME))
         {
            PopUpCenter.removePopUp(ArenaLuckListWindow.NAME);
         }
         var _loc1_:ArenaLuckListWindow = new ArenaLuckListWindow();
         PopUpCenter.addPopUp(ArenaLuckListWindow.NAME,_loc1_,true,true);
      }
      
      private function showClearCDAskWindow() : void
      {
         var _loc2_:ConfirmWindow = null;
         if(PopUpCenter.containsWin("showClearCDAskWindow"))
         {
            PopUpCenter.removePopUp("showClearCDAskWindow");
         }
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_BattleArea))
         {
            this.handleClearCDTime();
         }
         else
         {
            _loc2_ = new ConfirmWindow(Globalization.getString("arena.57") + _loc1_.getClearCDCostGold + Globalization.getString("arena.58"),this.handleClearCDTime);
            PopUpCenter.addPopUp("showClearCDAskWindow",_loc2_,true,true);
         }
      }
      
      public function addImg() : void
      {
         var _loc1_:String = RolesManager.instance.getHalfBodyByID(MainData.getInstance().userData.utid);
         if(Core.dataLib.chkData(UrlManager.getRoleImgUrl(_loc1_)))
         {
            this.userimg.bitmapData = Core.dataLib.getImgData(UrlManager.getRoleImgUrl(_loc1_));
         }
         else
         {
            this.userimg.setUrl(UrlManager.getRoleImgUrl(_loc1_));
         }
      }
      
      private function complete_Handler() : void
      {
         var _loc1_:String = RolesManager.instance.getHalfBodyByID(MainData.getInstance().userData.utid);
         this.userimg.bitmapData = Core.dataLib.getImgData(UrlManager.getRoleImgUrl(_loc1_));
      }
      
      protected function handleBuyBattleTime() : void
      {
         AppFacade.instance.sendNotification(ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME,this.battleRequest);
      }
      
      protected function handleClearCDTime() : void
      {
         sendNotification(ArenaConst.ARENA_REQUEST_REFRESH_CD_TIME,this.battleRequest);
      }
   }
}

