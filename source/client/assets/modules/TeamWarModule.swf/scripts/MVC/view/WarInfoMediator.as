package MVC.view
{
   import MVC.model.TeamWarDataProxy;
   import display.warInfo.BillBoardRenderItemOfTW;
   import display.warInfo.WarInfoUI;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import manager.SourceManagerOfTW;
   import mmo.Config;
   import modelOfTW.OneBattleHistoryOfTW;
   import modelOfTW.TeamWinScoreModel;
   import modelOfTW.TeamWinScoreTopList;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class WarInfoMediator extends Mediator
   {
      
      public static const NAME:String = "WarInfoMediator";
      
      private var _teamScoreList:TeamWinScoreTopList;
      
      public var teamACurrentNum:int = 99;
      
      public var teamBCurrentNum:int = 99;
      
      public function WarInfoMediator()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this.getViewComponent();
         this.addButtonListeners();
         this._teamScoreList = new TeamWinScoreTopList();
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         if(_loc1_)
         {
            this.teamACurrentNum = _loc1_.battleList.teamANumbers;
            this.teamBCurrentNum = _loc1_.battleList.teamBNumbers;
         }
         this.refreshTeamNum();
      }
      
      override public function onRemove() : void
      {
         this.removeButtonListeners();
         var _loc1_:WarInfoUI = this.viewComponent as WarInfoUI;
         if(_loc1_)
         {
            DisplayHelper.removeFromStage(_loc1_);
            _loc1_.dispose();
            _loc1_ = null;
         }
         this.viewComponent = null;
      }
      
      override public function getViewComponent() : Object
      {
         if(!this.viewComponent)
         {
            this.viewComponent = new WarInfoUI();
            SourceManagerOfTW.instance.toplayer.addChild(this.viewComponent as DisplayObject);
            (this.viewComponent as WarInfoUI).start();
         }
         return this.viewComponent;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NOTIFACATION_NAMES.BATTLE_REFRESH_UI,NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION,NOTIFACATION_NAMES.TEAM_WAR_START,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:TeamWarDataProxy = null;
         var _loc3_:WarInfoUI = null;
         var _loc4_:OneBattleHistoryOfTW = null;
         var _loc5_:TeamWarDataProxy = null;
         var _loc6_:Boolean = false;
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               (this.viewComponent as WarInfoUI).refreshPostion();
               break;
            case NOTIFACATION_NAMES.TEAM_WAR_START:
               _loc2_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               if(_loc2_)
               {
                  this.teamACurrentNum = _loc2_.battleList.teamANumbers;
                  this.teamBCurrentNum = _loc2_.battleList.teamBNumbers;
               }
               this.refreshTeamNum();
               break;
            case NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION:
               (this.viewComponent as WarInfoUI).reset();
               this._teamScoreList.dispose();
               break;
            case NOTIFACATION_NAMES.BATTLE_REFRESH_UI:
               _loc3_ = this.getViewComponent() as WarInfoUI;
               _loc4_ = param1.getBody() as OneBattleHistoryOfTW;
               _loc5_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               _loc6_ = _loc4_.appraisal.toLocaleLowerCase() != "e" && _loc4_.appraisal.toLocaleLowerCase() != "f";
               if(_loc4_.isAttackerTeamDown && _loc4_.isDefenserTeamDown)
               {
                  --this.teamACurrentNum;
                  --this.teamBCurrentNum;
               }
               else if(_loc5_.battleList.isTeam1IsAttakerSide(_loc4_.battleid))
               {
                  if(_loc6_)
                  {
                     --this.teamBCurrentNum;
                  }
                  else
                  {
                     --this.teamACurrentNum;
                  }
               }
               else if(_loc6_)
               {
                  --this.teamACurrentNum;
               }
               else
               {
                  --this.teamBCurrentNum;
               }
               this._teamScoreList.pushWinner(_loc4_.winTeamid,_loc4_.winTeamSide,_loc4_.winTeamName);
               _loc3_.addItemToBattleInfo(_loc4_);
               this.refreshTeamNum();
               this.refreshBillBorad();
         }
      }
      
      private function addButtonListeners() : void
      {
         var _loc1_:WarInfoUI = this.viewComponent as WarInfoUI;
         if(_loc1_)
         {
            _loc1_.endWar.addEventListener(MouseEvent.CLICK,this.handleEndWarClick);
         }
         if(_loc1_)
         {
            _loc1_.replay.addEventListener(MouseEvent.CLICK,this.handleReplayWarClick);
         }
         if(_loc1_)
         {
            _loc1_.quit.addEventListener(MouseEvent.CLICK,this.handleQuitWarClick);
         }
         if(Config.clientDebug == false)
         {
            if(_loc1_)
            {
               _loc1_.debugButton.alpha = 0;
               _loc1_.quit.visible = false;
               _loc1_.quit.mouseEnabled = false;
               _loc1_.quit.mouseChildren = false;
            }
         }
      }
      
      public function removeButtonListeners() : void
      {
         var _loc1_:WarInfoUI = this.viewComponent as WarInfoUI;
         if(_loc1_)
         {
            _loc1_.endWar.removeEventListener(MouseEvent.CLICK,this.handleEndWarClick);
         }
         if(_loc1_)
         {
            _loc1_.replay.removeEventListener(MouseEvent.CLICK,this.handleReplayWarClick);
         }
         if(_loc1_)
         {
            _loc1_.quit.removeEventListener(MouseEvent.CLICK,this.handleQuitWarClick);
         }
      }
      
      private function handleEndWarClick(param1:MouseEvent) : void
      {
         this.sendNotification(NOTIFACATION_NAMES.JUMP_TEAM_WAR_ANIMATION);
      }
      
      private function handleReplayWarClick(param1:MouseEvent) : void
      {
         this.sendNotification(NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION);
      }
      
      private function handleQuitWarClick(param1:MouseEvent) : void
      {
         this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_REQUEST_END);
      }
      
      private function refreshBillBorad() : void
      {
         var _loc4_:BillBoardRenderItemOfTW = null;
         var _loc5_:TeamWinScoreModel = null;
         var _loc1_:WarInfoUI = this.getViewComponent() as WarInfoUI;
         var _loc2_:uint = this._teamScoreList.length;
         var _loc3_:uint = _loc2_ >= 5 ? 5 : _loc2_;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = this._teamScoreList.getByIndex(_loc6_);
            _loc4_ = _loc1_.tapPan.billBoard["top" + (_loc6_ + 1)] as BillBoardRenderItemOfTW;
            _loc4_.mingCiValue.text = (_loc6_ + 1).toString();
            _loc4_.xingMing.text = _loc5_.teamName;
            _loc4_.lianSheng.text = _loc5_.winTimes.toString();
            if(_loc5_.teamSide == 1)
            {
               _loc4_.attackStyle();
               _loc4_.fangShouFang.text = Globalization.getString("teamwar.11");
            }
            else
            {
               _loc4_.defenseStyle();
               _loc4_.fangShouFang.text = Globalization.getString("teamwar.12");
            }
            _loc6_++;
         }
      }
      
      private function refreshTeamNum() : void
      {
         var _loc2_:WarInfoUI = null;
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         if(_loc1_)
         {
            _loc2_ = this.getViewComponent() as WarInfoUI;
            _loc2_.teamAName.text = "lv" + _loc1_.battleList.teamALevel + " " + _loc1_.battleList.teamAName + " [" + this.teamACurrentNum + "/" + _loc1_.battleList.teamANumbers + "]";
            _loc2_.teamBName.text = "lv" + _loc1_.battleList.teamBLevel + " " + _loc1_.battleList.teamBName + " [" + this.teamBCurrentNum + "/" + _loc1_.battleList.teamBNumbers + "] ";
            _loc2_.teamNum.refreshNum(this.teamACurrentNum,this.teamBCurrentNum);
         }
      }
      
      public function get teamScoreList() : TeamWinScoreTopList
      {
         return this._teamScoreList;
      }
   }
}

