package MVC.view
{
   import MVC.model.TeamWarDataProxy;
   import control.animation.SenceBattleControlerOfTW;
   import control.baseAction.WarActopmForPlayAnimationMiddlePreEnd;
   import display.TeamInfoUI;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import game.modules.battle.BattleConst;
   import game.mvc.AppFacade;
   import manager.RenderManagerTW;
   import manager.SourceManagerOfTW;
   import modelOfTW.TeamInWarIndex;
   import netADT.WarBattleDataADT;
   import netADT.WarSenceBattleListADT;
   import netRequestStruck.RequestOneBattleStruck;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.DisplayHelper;
   
   public class WarMediator extends Mediator
   {
      
      public static const NAME:String = "WarMediator";
      
      private var _battleList:WarSenceBattleListADT;
      
      private var _sence1LeftTeamInfo:TeamInfoUI;
      
      private var _sence1RightTeamInfo:TeamInfoUI;
      
      private var _sence2LeftTeamInfo:TeamInfoUI;
      
      private var _sence2RightTeamInfo:TeamInfoUI;
      
      private var _sence3LeftTeamInfo:TeamInfoUI;
      
      private var _sence3RightTeamInfo:TeamInfoUI;
      
      private var _sence1Battle:SenceBattleControlerOfTW;
      
      private var _sence2Battle:SenceBattleControlerOfTW;
      
      private var _sence3Battle:SenceBattleControlerOfTW;
      
      private var _sence1Wait:Boolean;
      
      private var _sence2Wait:Boolean;
      
      private var _sence3Wait:Boolean;
      
      private var _stoped:Boolean;
      
      private var _teamInWarIndexer:TeamInWarIndex;
      
      private var endType:int;
      
      private var sence1BattleData:WarBattleDataADT;
      
      private var sence2BattleData:WarBattleDataADT;
      
      private var sence3BattleData:WarBattleDataADT;
      
      private var sence1Complete:Boolean;
      
      private var sence2Complete:Boolean;
      
      private var sence3Complete:Boolean;
      
      private var _endAnimation:MovieClip;
      
      public function WarMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NOTIFACATION_NAMES.RESULT_LOAD_SOURCE_TW,NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION,NOTIFACATION_NAMES.TEAM_WAR_START];
      }
      
      override public function onRemove() : void
      {
         this._stoped = true;
         this._battleList = null;
         this._sence1Battle = null;
         this._sence2Battle = null;
         this._sence3Battle = null;
         if(this._teamInWarIndexer)
         {
            this._teamInWarIndexer.dispose();
            this._teamInWarIndexer = null;
         }
         this.dispose();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:TeamWarDataProxy = null;
         var _loc4_:WarBattleDataADT = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:TeamWarDataProxy = null;
         var _loc8_:TeamWarDataProxy = null;
         switch(param1.getName())
         {
            case NOTIFACATION_NAMES.REPLAY_TEAM_WAR_ANIMATION:
               RenderManagerTW.instance.stopRender();
               RenderManagerTW.instance.removeAll();
               this.sence1Complete = false;
               this.sence2Complete = false;
               this.sence3Complete = false;
               _loc8_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               if(_loc8_)
               {
                  _loc8_.requestBattleListData(1);
                  _loc8_.battleList.resetBase();
                  this._battleList = _loc8_.battleList;
               }
               if(this._sence1Battle)
               {
                  this._sence1Battle.stop();
                  this._sence1Battle.clearTeamLeft();
                  this._sence1Battle.clearTeamRight();
               }
               if(this._sence2Battle)
               {
                  this._sence2Battle.stop();
                  this._sence2Battle.clearTeamLeft();
                  this._sence2Battle.clearTeamRight();
               }
               if(this._sence3Battle)
               {
                  this._sence3Battle.stop();
                  this._sence3Battle.clearTeamLeft();
                  this._sence3Battle.clearTeamRight();
               }
               this._sence1Wait = false;
               this._sence2Wait = false;
               this._sence3Wait = false;
               RenderManagerTW.instance.removeAll();
               RenderManagerTW.instance.startRender();
               this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_REMOVE_OVER_UI);
               this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_START);
               break;
            case NOTIFACATION_NAMES.RESULT_LOAD_SOURCE_TW:
               if(this._stoped)
               {
                  return;
               }
               _loc2_ = uint(param1.getBody() as int);
               _loc3_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               _loc4_ = _loc3_.indexBattleByid(_loc2_);
               DisplayHelper.removeFromStage(BattleConst.mask);
               switch(_loc4_.public::battleSenceid)
               {
                  case 1:
                     this.sence1BattleData = _loc4_;
                     this._sence1Wait = this.checkSenceConflict(this.sence1BattleData);
                     if(!this._sence1Wait)
                     {
                        this._sence1Battle.refresh(this.sence1BattleData);
                        this.refreshSence1BattleInfo();
                     }
                     if(this._battleList.isStage1IsFinalBattle)
                     {
                        _loc5_ = this._teamInWarIndexer.getTeamBattleList(this.sence1BattleData.team1Uid);
                        _loc6_ = this._teamInWarIndexer.getTeamBattleList(this.sence1BattleData.team2Uid);
                        if(Boolean(_loc5_ && _loc6_) && Boolean(_loc5_.length == 1) && _loc6_.length == 1)
                        {
                        }
                     }
                     this.checkWait();
                     break;
                  case 2:
                     this.sence2BattleData = _loc4_;
                     this._sence2Wait = this.checkSenceConflict(this.sence2BattleData);
                     if(!this._sence2Wait)
                     {
                        this._sence2Battle.refresh(this.sence2BattleData);
                        this.refreshSence2BattleInfo();
                     }
                     this.checkWait();
                     break;
                  case 3:
                     this.sence3BattleData = _loc4_;
                     this._sence3Wait = this.checkSenceConflict(this.sence3BattleData);
                     if(!this._sence3Wait)
                     {
                        this._sence3Battle.refresh(this.sence3BattleData);
                        this.refreshSence3BattleInfo();
                     }
                     this.checkWait();
                     break;
                  default:
                     throw new Error("RESULT_ONE_BATTLE_DATA");
               }
               break;
            case NOTIFACATION_NAMES.TEAM_WAR_START:
               _loc7_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               this.endType = _loc7_.battleList.wartype;
               this._teamInWarIndexer = new TeamInWarIndex(_loc7_.battleList.getIndexData());
               if(!AppFacade.instance.hasMediator(WarInfoMediator.NAME))
               {
                  AppFacade.instance.registerMediator(new WarInfoMediator());
               }
               DisplayHelper.removeFromStage(this._sence1RightTeamInfo);
               DisplayHelper.removeFromStage(this._sence1LeftTeamInfo);
               DisplayHelper.removeFromStage(this._sence2RightTeamInfo);
               DisplayHelper.removeFromStage(this._sence2LeftTeamInfo);
               DisplayHelper.removeFromStage(this._sence3RightTeamInfo);
               DisplayHelper.removeFromStage(this._sence3LeftTeamInfo);
               this._sence1RightTeamInfo = null;
               this._sence1LeftTeamInfo = null;
               this._sence2RightTeamInfo = null;
               this._sence2LeftTeamInfo = null;
               this._sence3RightTeamInfo = null;
               this._sence3LeftTeamInfo = null;
               this.showStartAnimation();
         }
      }
      
      public function stopWar() : void
      {
         this._stoped = true;
         if(this._sence1Battle)
         {
            this._sence1Battle.stop();
            this._sence1Battle.removeEventListener(CONST_NAMES.SENCE_BATTLE_END,this.onSence1BattleEnd);
         }
         if(this._sence2Battle)
         {
            this._sence2Battle.stop();
            this._sence2Battle.removeEventListener(CONST_NAMES.SENCE_BATTLE_END,this.onSence2BattleEnd);
         }
         if(this._sence3Battle)
         {
            this._sence3Battle.stop();
            this._sence3Battle.removeEventListener(CONST_NAMES.SENCE_BATTLE_END,this.onSence3BattleEnd);
         }
      }
      
      override public function dispose() : void
      {
         if(this._sence1Battle)
         {
            this._sence1Battle.stop();
            this._sence1Battle.clearTeamLeft();
            this._sence1Battle.clearTeamRight();
            this._sence1Battle.dispose();
         }
         if(this._sence2Battle)
         {
            this._sence2Battle.stop();
            this._sence2Battle.clearTeamLeft();
            this._sence2Battle.clearTeamRight();
            this._sence2Battle.dispose();
         }
         if(this._sence3Battle)
         {
            this._sence3Battle.stop();
            this._sence3Battle.clearTeamLeft();
            this._sence3Battle.clearTeamRight();
            this._sence3Battle.dispose();
         }
         DisplayHelper.removeFromStage(this._sence1RightTeamInfo);
         DisplayHelper.removeFromStage(this._sence1LeftTeamInfo);
         DisplayHelper.removeFromStage(this._sence2RightTeamInfo);
         DisplayHelper.removeFromStage(this._sence2LeftTeamInfo);
         DisplayHelper.removeFromStage(this._sence3RightTeamInfo);
         DisplayHelper.removeFromStage(this._sence3LeftTeamInfo);
         this.removeEndAnimation();
      }
      
      private function refreshSence1BattleInfo() : void
      {
         if(this._sence1Battle.isExchnge)
         {
            this._sence1RightTeamInfo.refresh(this.sence1BattleData.teamLeftModel);
            this._sence1LeftTeamInfo.refresh(this.sence1BattleData.teamRightModel);
         }
         else
         {
            this._sence1RightTeamInfo.refresh(this.sence1BattleData.teamRightModel);
            this._sence1LeftTeamInfo.refresh(this.sence1BattleData.teamLeftModel);
         }
      }
      
      private function refreshSence2BattleInfo() : void
      {
         if(this._sence2Battle.isExchnge)
         {
            this._sence2RightTeamInfo.refresh(this.sence2BattleData.teamLeftModel);
            this._sence2LeftTeamInfo.refresh(this.sence2BattleData.teamRightModel);
         }
         else
         {
            this._sence2RightTeamInfo.refresh(this.sence2BattleData.teamRightModel);
            this._sence2LeftTeamInfo.refresh(this.sence2BattleData.teamLeftModel);
         }
      }
      
      private function refreshSence3BattleInfo() : void
      {
         if(this._sence3Battle.isExchnge)
         {
            this._sence3RightTeamInfo.refresh(this.sence3BattleData.teamLeftModel);
            this._sence3LeftTeamInfo.refresh(this.sence3BattleData.teamRightModel);
         }
         else
         {
            this._sence3RightTeamInfo.refresh(this.sence3BattleData.teamRightModel);
            this._sence3LeftTeamInfo.refresh(this.sence3BattleData.teamLeftModel);
         }
      }
      
      private function checkWait() : void
      {
         if(this._sence1Wait)
         {
            this._sence1Wait = this.checkSenceConflict(this.sence1BattleData);
            if(!this._sence1Wait)
            {
               this._sence1Battle.refresh(this.sence1BattleData);
               this.refreshSence1BattleInfo();
            }
         }
         if(this._sence2Wait)
         {
            this._sence2Wait = this.checkSenceConflict(this.sence2BattleData);
            if(!this._sence2Wait)
            {
               this._sence2Battle.refresh(this.sence2BattleData);
               this.refreshSence2BattleInfo();
            }
         }
         if(this._sence3Wait)
         {
            this._sence3Wait = this.checkSenceConflict(this.sence3BattleData);
            if(!this._sence3Wait)
            {
               this._sence3Battle.refresh(this.sence3BattleData);
               this.refreshSence3BattleInfo();
            }
         }
      }
      
      private function checkSenceConflict(param1:WarBattleDataADT) : Boolean
      {
         var _loc2_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         var _loc3_:int = _loc2_.battleList.indexDependsBrid(param1.battleid);
         if(_loc3_ > 0)
         {
            if(!this._teamInWarIndexer.isBattlePlayed(_loc3_))
            {
               return true;
            }
         }
         if(param1 != this.sence1BattleData)
         {
            if(this.sence1BattleData == null)
            {
               return false;
            }
            if((param1.team1Uid == this.sence1BattleData.team1Uid || param1.team1Uid == this.sence1BattleData.team2Uid) && this.sence1BattleData.hasPlayed)
            {
               return true;
            }
            if((param1.team2Uid == this.sence1BattleData.team2Uid || param1.team2Uid == this.sence1BattleData.team1Uid) && this.sence1BattleData.hasPlayed)
            {
               return true;
            }
         }
         if(param1 != this.sence2BattleData)
         {
            if(this.sence2BattleData == null)
            {
               return false;
            }
            if((param1.team1Uid == this.sence2BattleData.team1Uid || param1.team1Uid == this.sence2BattleData.team2Uid) && this.sence2BattleData.hasPlayed)
            {
               return true;
            }
            if((param1.team2Uid == this.sence2BattleData.team2Uid || param1.team2Uid == this.sence2BattleData.team1Uid) && this.sence2BattleData.hasPlayed)
            {
               return true;
            }
         }
         if(param1 != this.sence3BattleData)
         {
            if(this.sence3BattleData == null)
            {
               return false;
            }
            if((param1.team1Uid == this.sence3BattleData.team1Uid || param1.team1Uid == this.sence3BattleData.team2Uid) && this.sence3BattleData.hasPlayed)
            {
               return true;
            }
            if((param1.team2Uid == this.sence3BattleData.team2Uid || param1.team2Uid == this.sence3BattleData.team1Uid) && this.sence3BattleData.hasPlayed)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onSence1BattleEnd(param1:Event) : void
      {
         var _loc2_:RequestOneBattleStruck = null;
         this._teamInWarIndexer.addTeamBattleEnd(this.sence1BattleData.team1Uid,this.sence1BattleData.battleid);
         this._teamInWarIndexer.addTeamBattleEnd(this.sence1BattleData.team2Uid,this.sence1BattleData.battleid);
         this.sendNotification(NOTIFACATION_NAMES.BATTLE_REFRESH_UI,this.sence1BattleData.traceInfo);
         if(!this._teamInWarIndexer.isTeamHasBattle(this.sence1BattleData.winTeamid))
         {
            this._sence1Battle.stop();
            this._sence1Battle.clearTeamLeft();
            this._sence1Battle.clearTeamRight();
         }
         this.sence1BattleData = null;
         this._battleList.upStage1BattleIndex();
         if(!this._battleList.isStage1BattleEnd)
         {
            _loc2_ = new RequestOneBattleStruck();
            _loc2_.battleid = this._battleList.getStage1CurrentBattleid();
            _loc2_.stageid = this._sence1Battle.senceid;
            this.sendNotification(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA,_loc2_);
         }
         else
         {
            if(this._sence1Battle)
            {
               this._sence1Battle.stop();
               this._sence1Battle.clearTeamLeft();
               this._sence1Battle.clearTeamRight();
            }
            this.sence1Complete = true;
            this._sence1RightTeamInfo.visible = false;
            this._sence1LeftTeamInfo.visible = false;
            if(!this._sence3Wait && !this._sence2Wait && !this._sence1Wait)
            {
               this.checkComplete();
            }
            else
            {
               this.checkWait();
            }
         }
      }
      
      private function onSence2BattleEnd(param1:Event) : void
      {
         var _loc2_:RequestOneBattleStruck = null;
         this._teamInWarIndexer.addTeamBattleEnd(this.sence2BattleData.team1Uid,this.sence2BattleData.battleid);
         this._teamInWarIndexer.addTeamBattleEnd(this.sence2BattleData.team2Uid,this.sence2BattleData.battleid);
         this.sendNotification(NOTIFACATION_NAMES.BATTLE_REFRESH_UI,this.sence2BattleData.traceInfo);
         if(!this._teamInWarIndexer.isTeamHasBattle(this.sence2BattleData.winTeamid))
         {
            this._sence2Battle.stop();
            this._sence2Battle.clearTeamLeft();
            this._sence2Battle.clearTeamRight();
         }
         this.sence2BattleData = null;
         this._battleList.upStage2BattleIndex();
         if(!this._battleList.isStage2BattleEnd)
         {
            _loc2_ = new RequestOneBattleStruck();
            _loc2_.battleid = this._battleList.getStage2CurrentBattleid();
            _loc2_.stageid = this._sence2Battle.senceid;
            this.sendNotification(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA,_loc2_);
         }
         else
         {
            if(this._sence2Battle)
            {
               this._sence2Battle.stop();
               this._sence2Battle.clearTeamLeft();
               this._sence2Battle.clearTeamRight();
            }
            this.sence2Complete = true;
            this._sence2RightTeamInfo.visible = false;
            this._sence2LeftTeamInfo.visible = false;
            if(!this._sence3Wait && !this._sence2Wait && !this._sence1Wait)
            {
               this.checkComplete();
            }
            else
            {
               this.checkWait();
            }
         }
      }
      
      private function onSence3BattleEnd(param1:Event) : void
      {
         var _loc2_:RequestOneBattleStruck = null;
         this._teamInWarIndexer.addTeamBattleEnd(this.sence3BattleData.team1Uid,this.sence3BattleData.battleid);
         this._teamInWarIndexer.addTeamBattleEnd(this.sence3BattleData.team2Uid,this.sence3BattleData.battleid);
         this.sendNotification(NOTIFACATION_NAMES.BATTLE_REFRESH_UI,this.sence3BattleData.traceInfo);
         if(!this._teamInWarIndexer.isTeamHasBattle(this.sence3BattleData.winTeamid))
         {
            this._sence3Battle.stop();
            this._sence3Battle.clearTeamLeft();
            this._sence3Battle.clearTeamRight();
         }
         this.sence3BattleData = null;
         this._battleList.upStage3BattleIndex();
         if(!this._battleList.isStage3BattleEnd)
         {
            _loc2_ = new RequestOneBattleStruck();
            _loc2_.battleid = this._battleList.getStage3CurrentBattleid();
            _loc2_.stageid = this._sence3Battle.senceid;
            this.sendNotification(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA,_loc2_);
         }
         else
         {
            if(this._sence3Battle)
            {
               this._sence3Battle.stop();
               this._sence3Battle.clearTeamLeft();
               this._sence3Battle.clearTeamRight();
            }
            this.sence3Complete = true;
            this._sence3RightTeamInfo.visible = false;
            this._sence3LeftTeamInfo.visible = false;
            if(!this._sence3Wait && !this._sence2Wait && !this._sence1Wait)
            {
               this.checkComplete();
            }
            else
            {
               this.checkWait();
            }
         }
      }
      
      private function checkComplete() : void
      {
         if(this.sence1Complete && this.sence2Complete && this.sence3Complete)
         {
            this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_ANIMATION_END);
         }
      }
      
      private function sence1Start() : void
      {
         if(!this._stoped)
         {
            if(!this._sence1Battle.hasEventListener(CONST_NAMES.SENCE_BATTLE_END))
            {
               this._sence1Battle.addEventListener(CONST_NAMES.SENCE_BATTLE_END,this.onSence1BattleEnd);
            }
            this._sence1Battle.clearTeamLeft();
            this._sence1Battle.clearTeamRight();
            this._sence1Battle.start(this.sence1BattleData);
            if(this._sence1RightTeamInfo == null)
            {
               this._sence1RightTeamInfo = new TeamInfoUI(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL);
               this._sence1RightTeamInfo.x = 800;
               this._sence1RightTeamInfo.y = 114;
               SourceManagerOfTW.instance.toplayer.addChild(this._sence1RightTeamInfo);
            }
            if(this._sence1LeftTeamInfo == null)
            {
               this._sence1LeftTeamInfo = new TeamInfoUI(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL);
               this._sence1LeftTeamInfo.x = 150;
               this._sence1LeftTeamInfo.y = 114;
               this._sence1LeftTeamInfo.toLeftStyle();
               SourceManagerOfTW.instance.toplayer.addChild(this._sence1LeftTeamInfo);
            }
            this.refreshSence1BattleInfo();
         }
      }
      
      private function sence2Start() : void
      {
         if(!this._stoped)
         {
            if(!this._sence2Battle.hasEventListener(CONST_NAMES.SENCE_BATTLE_END))
            {
               this._sence2Battle.addEventListener(CONST_NAMES.SENCE_BATTLE_END,this.onSence2BattleEnd);
            }
            this._sence2Battle.clearTeamLeft();
            this._sence2Battle.clearTeamRight();
            this._sence2Battle.start(this.sence2BattleData);
            if(this._sence2RightTeamInfo == null)
            {
               this._sence2RightTeamInfo = new TeamInfoUI(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL);
               this._sence2RightTeamInfo.x = 800;
               this._sence2RightTeamInfo.y = 314;
               SourceManagerOfTW.instance.toplayer.addChild(this._sence2RightTeamInfo);
            }
            if(this._sence2LeftTeamInfo == null)
            {
               this._sence2LeftTeamInfo = new TeamInfoUI(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL);
               this._sence2LeftTeamInfo.x = 150;
               this._sence2LeftTeamInfo.y = 314;
               this._sence2LeftTeamInfo.toLeftStyle();
               SourceManagerOfTW.instance.toplayer.addChild(this._sence2LeftTeamInfo);
            }
            this.refreshSence2BattleInfo();
         }
      }
      
      private function sence3Start() : void
      {
         if(!this._stoped)
         {
            if(!this._sence3Battle.hasEventListener(CONST_NAMES.SENCE_BATTLE_END))
            {
               this._sence3Battle.addEventListener(CONST_NAMES.SENCE_BATTLE_END,this.onSence3BattleEnd);
            }
            this._sence3Battle.clearTeamLeft();
            this._sence3Battle.clearTeamRight();
            this._sence3Battle.start(this.sence3BattleData);
            if(this._sence3RightTeamInfo == null)
            {
               this._sence3RightTeamInfo = new TeamInfoUI(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL);
               this._sence3RightTeamInfo.x = 800;
               this._sence3RightTeamInfo.y = 514;
               SourceManagerOfTW.instance.toplayer.addChild(this._sence3RightTeamInfo);
            }
            if(this._sence3LeftTeamInfo == null)
            {
               this._sence3LeftTeamInfo = new TeamInfoUI(this.endType == WarSenceBattleListADT.TYPE_GUILD_TOTAL);
               this._sence3LeftTeamInfo.x = 150;
               this._sence3LeftTeamInfo.y = 514;
               this._sence3LeftTeamInfo.toLeftStyle();
               SourceManagerOfTW.instance.toplayer.addChild(this._sence3LeftTeamInfo);
            }
            this.refreshSence3BattleInfo();
         }
      }
      
      private function removeSenceBattle() : void
      {
      }
      
      private function showStartAnimation() : void
      {
         var _loc1_:WarActopmForPlayAnimationMiddlePreEnd = new WarActopmForPlayAnimationMiddlePreEnd();
         _loc1_.position = new Point(470 + 142,260 + 92);
         _loc1_.animationName = "TW_startAnimation";
         _loc1_.addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.onShowAnimationEnd);
         _loc1_.start();
      }
      
      private function onShowAnimationEnd(param1:Event) : void
      {
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.onShowAnimationEnd);
         this.startFight();
      }
      
      private function startFight() : void
      {
         var _loc2_:WarBattleDataADT = null;
         this._stoped = false;
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         if(_loc1_)
         {
            this._battleList = _loc1_.battleList;
            this._sence1Battle = new SenceBattleControlerOfTW(1);
            this._sence2Battle = new SenceBattleControlerOfTW(2);
            this._sence3Battle = new SenceBattleControlerOfTW(3);
            if(!_loc1_.battleList.isStage1BattleEnd)
            {
               this.sence1BattleData = _loc1_.indexBattleByid(this._battleList.getStage1CurrentBattleid());
               RenderManagerTW.frameAdv.delayedCall(10,this.sence1Start);
            }
            else
            {
               this.sence1Complete = true;
               this.checkComplete();
            }
            if(!_loc1_.battleList.isStage2BattleEnd)
            {
               this.sence2BattleData = _loc1_.indexBattleByid(this._battleList.getStage2CurrentBattleid());
               RenderManagerTW.frameAdv.delayedCall(50,this.sence2Start);
            }
            else
            {
               this.sence2Complete = true;
               this.checkComplete();
            }
            if(!_loc1_.battleList.isStage3BattleEnd)
            {
               this.sence3BattleData = _loc1_.indexBattleByid(this._battleList.getStage3CurrentBattleid());
               RenderManagerTW.frameAdv.delayedCall(90,this.sence3Start);
            }
            else
            {
               this.sence3Complete = true;
               this.checkComplete();
            }
         }
      }
      
      private function removeEndAnimation() : void
      {
         if(this._endAnimation)
         {
            DisplayHelper.removeFromStage(this._endAnimation);
            this._endAnimation.stop();
            this._endAnimation = null;
         }
      }
      
      private function onWarResultAnimationEndFrame() : void
      {
         this._endAnimation.addFrameScript(this._endAnimation.totalFrames - 1,null);
         this._endAnimation.stop();
      }
      
      private function onWarResultAnimationEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
      }
   }
}

