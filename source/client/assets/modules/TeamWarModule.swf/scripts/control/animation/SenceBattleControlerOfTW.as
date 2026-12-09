package control.animation
{
   import MVC.model.TeamWarDataProxy;
   import MVC.view.WarInfoMediator;
   import control.WarActionFactory;
   import control.animationControler.AbWarBattleActionRunner;
   import control.baseAction.WarActopmForPlayAnimationMiddlePreEnd;
   import display.RoleModelOfTW;
   import display.grid.BattleGridOfTW;
   import display.grid.ParallelogramOfTW;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import game.mvc.AppFacade;
   import manager.RenderManagerTW;
   import manager.SourceManagerOfTW;
   import mmo.ui.control.UISprite;
   import modelOfTW.ADT.ShowWordsPara;
   import modelOfTW.BattleAnimationModel;
   import modelOfTW.RoleIndexer;
   import modelOfTW.TeamModelOfTW;
   import modelOfTW.TeamWinScoreModel;
   import netADT.WarBattleDataADT;
   
   public class SenceBattleControlerOfTW extends EventDispatcher
   {
      
      private var _container:UISprite;
      
      private var _grid:BattleGridOfTW;
      
      private var _isPlaying:Boolean;
      
      private var _currentAnimation:AbWarBattleActionRunner;
      
      private var _senceId:uint;
      
      private var _teamLeftModel:TeamModelOfTW;
      
      private var _teamRightModel:TeamModelOfTW;
      
      private var _playList:RoleIndexer;
      
      private var _isStop:Boolean;
      
      private var _battleAnimationData:BattleAnimationModel;
      
      private var _sourceData:WarBattleDataADT;
      
      private var _showCount:uint;
      
      private var _showMax:uint;
      
      private var _leftRefreshPosition:Point;
      
      private var _rightRefreshPosition:Point;
      
      private var _exchangeTeamModel:Boolean;
      
      private var _showEffect:WarActopmForPlayAnimationMiddlePreEnd;
      
      private var showEffect1:WarActopmForPlayAnimationMiddlePreEnd;
      
      public var isExchnge:Boolean;
      
      public function SenceBattleControlerOfTW(param1:uint)
      {
         super();
         this._senceId = param1;
      }
      
      public function dispose() : void
      {
         this.stop();
         this._container = null;
         this._grid = null;
         this._sourceData = null;
         this._battleAnimationData = null;
         this.clearTeamLeft();
         this.clearTeamRight();
         this._playList = null;
      }
      
      public function start(param1:WarBattleDataADT) : void
      {
         param1.hasPlayed = true;
         this._sourceData = param1;
         this._container = SourceManagerOfTW.instance.warlayer;
         this.addGrid();
         this.startFight();
      }
      
      public function stop() : void
      {
         this.removeShowEffect();
         if(this._currentAnimation)
         {
            this._isStop = true;
            this._currentAnimation.clearAllEvent();
            this._currentAnimation.dispose();
         }
      }
      
      public function refresh(param1:WarBattleDataADT) : void
      {
         this._isStop = false;
         this._sourceData = param1;
         param1.hasPlayed = true;
         this._teamLeftModel && this._teamLeftModel.clearDeadRole();
         this._teamRightModel && this._teamRightModel.clearDeadRole();
         this.startFight();
      }
      
      public function clearTeamLeft() : void
      {
         if(this._teamLeftModel)
         {
            this._teamLeftModel.dispose();
            this._teamLeftModel = null;
         }
      }
      
      public function clearTeamRight() : void
      {
         if(this._teamRightModel)
         {
            this._teamRightModel.dispose();
            this._teamRightModel = null;
         }
      }
      
      private function removeShowEffect() : void
      {
         if(this._showEffect)
         {
            this._showEffect.removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.onShowEffectEnd);
            this._showEffect.dispose();
            this._showEffect = null;
         }
         if(this.showEffect1)
         {
            this.showEffect1.removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.onShowEffectEnd);
            this.showEffect1.dispose();
            this.showEffect1 = null;
         }
      }
      
      private function addShowEffect(param1:Point) : void
      {
         if(this._showEffect == null)
         {
            this._showEffect = new WarActopmForPlayAnimationMiddlePreEnd();
            this._showEffect.position = param1;
            this._showEffect.animationName = "TW_armyShow";
            this._showEffect.addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.onShowEffectEnd);
            this._showEffect.start();
         }
         else if(this._showEffect != null && this.showEffect1 == null)
         {
            this.showEffect1 = new WarActopmForPlayAnimationMiddlePreEnd();
            this.showEffect1.position = param1;
            this.showEffect1.animationName = "TW_armyShow";
            this.showEffect1.addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.onShowEffectEnd);
            this.showEffect1.start();
         }
      }
      
      private function onShowEffectEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         if(param1.target == this._showEffect && this._showEffect != null)
         {
            if(this._showEffect != null)
            {
               this._showEffect.reset();
               this._showEffect = null;
            }
         }
         else if(param1.target == this.showEffect1 && this.showEffect1 != null)
         {
            if(this.showEffect1 != null)
            {
               this.showEffect1.reset();
               this.showEffect1 = null;
            }
         }
         ++this._showCount;
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.onShowEffectEnd);
         if(this._showCount >= this._showMax)
         {
            this.addAllRoleUI();
            this._currentAnimation = WarActionFactory.instance.getAnimationRunner(this._battleAnimationData.attADT,this._battleAnimationData.defenseADTList,this._playList) as AbWarBattleActionRunner;
            this._currentAnimation.addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneAnimationEnd);
            this._currentAnimation.start();
         }
      }
      
      private function handleShowEffectEnd(param1:Event) : void
      {
         ++this._showCount;
         param1.stopImmediatePropagation();
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.handleShowEffectEnd);
         if(this._showCount >= this._showMax)
         {
            this.startFight();
         }
      }
      
      private function startFight() : void
      {
         var _loc2_:String = null;
         var _loc3_:ShowWordsPara = null;
         var _loc4_:ShowWordsPara = null;
         var _loc5_:Point = null;
         this.addBattleModeles();
         this._showMax = 0;
         var _loc1_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         if(this._leftRefreshPosition != null && this._rightRefreshPosition != null)
         {
            this._showMax += 2;
            this.addShowEffect(this._leftRefreshPosition);
            this.addShowEffect(this._rightRefreshPosition);
            _loc3_ = new ShowWordsPara();
            _loc4_ = new ShowWordsPara();
            _loc3_.txt = _loc1_.talk.getRandomShangChang();
            _loc4_.txt = _loc1_.talk.getRandomShangChang();
            _loc3_.position = this._leftRefreshPosition;
            _loc4_.position = this._rightRefreshPosition;
            if(!this._exchangeTeamModel)
            {
               _loc3_.speaker = this._teamLeftModel.leaderName;
               _loc4_.speaker = this._teamRightModel.leaderName;
            }
            else
            {
               _loc3_.speaker = this._teamRightModel.leaderName;
               _loc4_.speaker = this._teamLeftModel.leaderName;
            }
            AppFacade.instance.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS,_loc3_);
            AppFacade.instance.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS,_loc4_);
         }
         else
         {
            if(this._leftRefreshPosition != null)
            {
               _loc5_ = this._leftRefreshPosition;
            }
            else
            {
               _loc5_ = this._rightRefreshPosition;
            }
            ++this._showMax;
            this.addShowEffect(_loc5_);
            _loc3_ = new ShowWordsPara();
            _loc2_ = _loc1_.talk.getRandomShangChang();
            _loc3_.txt = _loc2_;
            _loc3_.position = _loc5_;
            if(!this._exchangeTeamModel)
            {
               _loc3_.speaker = this._teamLeftModel.leaderName;
            }
            else
            {
               _loc3_.speaker = this._teamRightModel.leaderName;
            }
            AppFacade.instance.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS,_loc3_);
         }
      }
      
      private function addBattleModeles() : void
      {
         this._battleAnimationData = new BattleAnimationModel();
         this._battleAnimationData.battleData = this._sourceData.battleAnimationData;
         this._battleAnimationData.startParse();
         var _loc1_:TeamModelOfTW = new TeamModelOfTW();
         _loc1_.setData(this._sourceData.teamFirstData,1);
         var _loc2_:Boolean = _loc1_.isSameRole(this._teamLeftModel);
         var _loc3_:Boolean = _loc1_.isSameRole(this._teamRightModel);
         var _loc4_:TeamModelOfTW = new TeamModelOfTW();
         _loc4_.setData(this._sourceData.teamSecondData,2);
         var _loc5_:Boolean = _loc4_.isSameRole(this._teamLeftModel);
         var _loc6_:Boolean = _loc4_.isSameRole(this._teamRightModel);
         if(_loc2_ || _loc5_)
         {
            this.clearTeamRight();
            this._leftRefreshPosition = this._grid.rightCenterPoint;
            this._rightRefreshPosition = null;
            this._teamRightModel = new TeamModelOfTW();
            this._teamRightModel.isAttacker = true;
            this._teamLeftModel.isAttacker = false;
            if(_loc2_)
            {
               this._sourceData.teamidOfAttackerTeamSide = this._sourceData.teamFirstData.uid;
               this._exchangeTeamModel = false;
               this._teamLeftModel.refresh(this._sourceData.teamFirstData);
               this._teamRightModel.setData(this._sourceData.teamSecondData,2);
               this._teamLeftModel.sideid = 1;
               this._teamRightModel.sideid = 2;
               this._sourceData.teamLeftModel.sideid = 1;
               this._sourceData.teamRightModel.sideid = 2;
               this.isExchnge = false;
            }
            else
            {
               this._sourceData.teamidOfAttackerTeamSide = this._sourceData.teamSecondData.uid;
               this._teamLeftModel.refresh(this._sourceData.teamSecondData);
               this._teamRightModel.setData(this._sourceData.teamFirstData,2);
               this._exchangeTeamModel = true;
               this._sourceData.teamLeftModel.sideid = 2;
               this._sourceData.teamRightModel.sideid = 1;
               this._teamLeftModel.sideid = 2;
               this._teamRightModel.sideid = 1;
               this.isExchnge = true;
            }
         }
         else if(_loc3_ || _loc6_)
         {
            this.clearTeamLeft();
            this._leftRefreshPosition = null;
            this._rightRefreshPosition = this._grid.leftCenterPoint;
            this._teamLeftModel = new TeamModelOfTW();
            this._teamLeftModel.isAttacker = true;
            this._teamRightModel.isAttacker = false;
            if(_loc3_)
            {
               this._exchangeTeamModel = true;
               this._sourceData.teamidOfAttackerTeamSide = this._sourceData.teamSecondData.uid;
               this._teamLeftModel.setData(this._sourceData.teamSecondData,1);
               this._teamRightModel.refresh(this._sourceData.teamFirstData);
               this._sourceData.teamLeftModel.sideid = 2;
               this._sourceData.teamRightModel.sideid = 1;
               this._teamLeftModel.sideid = 2;
               this._teamRightModel.sideid = 1;
               this.isExchnge = true;
            }
            else
            {
               this._exchangeTeamModel = false;
               this._sourceData.teamidOfAttackerTeamSide = this._sourceData.teamFirstData.uid;
               this._teamLeftModel.setData(this._sourceData.teamFirstData,1);
               this._teamRightModel.refresh(this._sourceData.teamSecondData);
               this._sourceData.teamLeftModel.sideid = 1;
               this._sourceData.teamRightModel.sideid = 2;
               this._teamLeftModel.sideid = 1;
               this._teamRightModel.sideid = 2;
               this.isExchnge = false;
            }
         }
         else
         {
            this.clearTeamRight();
            this.clearTeamLeft();
            this._teamLeftModel = new TeamModelOfTW();
            this._teamRightModel = new TeamModelOfTW();
            if(this._sourceData.isTeam1IsAttacker)
            {
               this._sourceData.teamLeftModel.sideid = 1;
               this._sourceData.teamRightModel.sideid = 2;
               this._teamLeftModel.sideid = 1;
               this._teamRightModel.sideid = 2;
               this._leftRefreshPosition = this._grid.leftCenterPoint;
               this._rightRefreshPosition = this._grid.rightCenterPoint;
               this.isExchnge = false;
               this._exchangeTeamModel = false;
               this._teamLeftModel.isAttacker = true;
               this._teamRightModel.isAttacker = false;
               this._sourceData.teamidOfAttackerTeamSide = this._sourceData.teamFirstData.uid;
               this._teamLeftModel.setData(this._sourceData.teamFirstData,1);
               this._teamRightModel.setData(this._sourceData.teamSecondData,2);
            }
            else
            {
               this._sourceData.teamLeftModel.sideid = 2;
               this._sourceData.teamRightModel.sideid = 1;
               this._teamLeftModel.sideid = 2;
               this._teamRightModel.sideid = 1;
               this._leftRefreshPosition = this._grid.rightCenterPoint;
               this._rightRefreshPosition = this._grid.leftCenterPoint;
               this._sourceData.teamidOfAttackerTeamSide = this._sourceData.teamSecondData.uid;
               this._teamLeftModel.setData(this._sourceData.teamSecondData,1);
               this._teamRightModel.setData(this._sourceData.teamFirstData,2);
               this.isExchnge = true;
               this._exchangeTeamModel = true;
               this._teamLeftModel.isAttacker = false;
               this._teamRightModel.isAttacker = true;
            }
         }
         this._playList = new RoleIndexer();
         this._playList.ini(this._teamLeftModel,this._teamRightModel);
      }
      
      private function addAllRoleUI() : void
      {
         var _loc1_:ParallelogramOfTW = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._teamRightModel.list.length)
         {
            _loc1_ = this._grid.indexTeamBInfo(this._teamRightModel.list[_loc2_].index);
            this._teamRightModel.list[_loc2_].postion = _loc1_;
            this._teamRightModel.list[_loc2_].ui.x = _loc1_.centerPoint.x;
            this._teamRightModel.list[_loc2_].ui.y = _loc1_.centerPoint.y;
            _loc2_++;
         }
         this._teamRightModel.list.sort(this.sortFunction);
         _loc2_ = 0;
         while(_loc2_ < this._teamRightModel.list.length)
         {
            if(!this._teamRightModel.list[_loc2_].ui.parent)
            {
               this._container.addChild(this._teamRightModel.list[_loc2_].ui);
            }
            _loc2_++;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this._teamLeftModel.list.length)
         {
            _loc1_ = this._grid.indexTeamAInfo(this._teamLeftModel.list[_loc3_].index);
            this._teamLeftModel.list[_loc3_].postion = _loc1_;
            this._teamLeftModel.list[_loc3_].ui.x = _loc1_.centerPoint.x;
            this._teamLeftModel.list[_loc3_].ui.y = _loc1_.centerPoint.y;
            _loc3_++;
         }
         this._teamLeftModel.list.sort(this.sortFunction);
         _loc3_ = 0;
         while(_loc3_ < this._teamLeftModel.list.length)
         {
            if(!this._teamLeftModel.list[_loc3_].ui.parent)
            {
               this._container.addChild(this._teamLeftModel.list[_loc3_].ui);
            }
            _loc3_++;
         }
      }
      
      private function sortFunction(param1:RoleModelOfTW, param2:RoleModelOfTW) : int
      {
         if(param1.postion.deep >= param2.postion.deep)
         {
            return -1;
         }
         return 1;
      }
      
      private function removeBattleModeles() : void
      {
         this._battleAnimationData = null;
         this._teamLeftModel = null;
         this._teamRightModel = null;
      }
      
      private function addGrid() : void
      {
         this.removeGrid();
         switch(this._senceId)
         {
            case 1:
               this._grid = SourceManagerOfTW.instance.grid1;
               break;
            case 2:
               this._grid = SourceManagerOfTW.instance.grid2;
               break;
            case 3:
               this._grid = SourceManagerOfTW.instance.grid3;
         }
         if(!this._grid)
         {
            throw new Error("Error at SenceBattleControlerOfTW ::line 98  grid is null");
         }
      }
      
      private function removeGrid() : void
      {
         if(this._grid)
         {
            this._grid = null;
         }
      }
      
      private function handleOneAnimationEnd(param1:Event = null) : void
      {
         var _loc2_:WarInfoMediator = null;
         var _loc3_:uint = 0;
         var _loc4_:ShowWordsPara = null;
         var _loc5_:TeamModelOfTW = null;
         var _loc6_:TeamWarDataProxy = null;
         var _loc7_:TeamWinScoreModel = null;
         var _loc8_:uint = 0;
         var _loc9_:String = null;
         var _loc10_:Boolean = false;
         var _loc11_:int = 0;
         param1 && param1.stopImmediatePropagation();
         if(this._currentAnimation)
         {
            this._currentAnimation.removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneAnimationEnd);
            this._currentAnimation.dispose();
         }
         if(!this._battleAnimationData.finished)
         {
            RenderManagerTW.frameAdv.delayedCall(10,this.handleRunNext);
         }
         else
         {
            if(this._sourceData)
            {
               _loc2_ = AppFacade.instance.retrieveMediator(WarInfoMediator.NAME) as WarInfoMediator;
               if(_loc2_ == null)
               {
                  return;
               }
               _loc4_ = new ShowWordsPara();
               if(this._sourceData.isAttackWin && !this._exchangeTeamModel)
               {
                  _loc4_.position = this._grid.leftCenterPoint;
                  _loc5_ = this._teamLeftModel;
                  this._sourceData.isAttackWin;
                  if(this._teamLeftModel.sideid == 1)
                  {
                     this._sourceData.isDefenserTeamDown = true;
                     this._sourceData.isAttackerTeamDown = false;
                  }
                  else
                  {
                     this._sourceData.isDefenserTeamDown = false;
                     this._sourceData.isAttackerTeamDown = true;
                  }
               }
               else if(this._sourceData.isAttackWin && this._exchangeTeamModel)
               {
                  _loc4_.position = this._grid.rightCenterPoint;
                  _loc5_ = this._teamRightModel;
                  this._sourceData.isAttackerTeamDown = true;
                  this._sourceData.isDefenserTeamDown = false;
                  if(this._teamRightModel.sideid == 1)
                  {
                     this._sourceData.isDefenserTeamDown = true;
                     this._sourceData.isAttackerTeamDown = false;
                  }
                  else
                  {
                     this._sourceData.isDefenserTeamDown = false;
                     this._sourceData.isAttackerTeamDown = true;
                  }
               }
               else if(!this._sourceData.isAttackWin && this._exchangeTeamModel)
               {
                  _loc4_.position = this._grid.leftCenterPoint;
                  _loc5_ = this._teamLeftModel;
                  this._sourceData.isDefenserTeamDown = true;
                  this._sourceData.isAttackerTeamDown = false;
                  if(this._teamLeftModel.sideid == 1)
                  {
                     this._sourceData.isDefenserTeamDown = true;
                     this._sourceData.isAttackerTeamDown = false;
                  }
                  else
                  {
                     this._sourceData.isDefenserTeamDown = false;
                     this._sourceData.isAttackerTeamDown = true;
                  }
               }
               else
               {
                  _loc4_.position = this._grid.rightCenterPoint;
                  _loc5_ = this._teamRightModel;
                  this._sourceData.isAttackerTeamDown = true;
                  this._sourceData.isDefenserTeamDown = false;
                  if(this._teamRightModel.sideid == 1)
                  {
                     this._sourceData.isDefenserTeamDown = true;
                     this._sourceData.isAttackerTeamDown = false;
                  }
                  else
                  {
                     this._sourceData.isDefenserTeamDown = false;
                     this._sourceData.isAttackerTeamDown = true;
                  }
               }
               this._sourceData.winTeamid = _loc5_.uid;
               _loc3_ = uint(_loc5_.uid);
               _loc4_.speaker = _loc5_.leaderName;
               _loc6_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               _loc7_ = _loc2_.teamScoreList.indexByid(_loc3_);
               _loc8_ = 1;
               if(_loc7_ != null)
               {
                  _loc8_ = _loc7_.winTimes + 1;
               }
               if(20205 == _loc3_)
               {
                  _loc11_ = 1 + 1;
               }
               _loc10_ = _loc6_.isMaxWinTimes(_loc3_,_loc8_);
               if(this._sourceData.isAllFailed)
               {
                  this._sourceData.isAttackerTeamDown = true;
                  this._sourceData.isDefenserTeamDown = true;
               }
               if(_loc10_ && _loc8_ >= 3)
               {
                  _loc9_ = _loc6_.talk.getRandomXiaChang(_loc8_);
                  this._sourceData.isAttackerTeamDown = true;
                  this._sourceData.isDefenserTeamDown = true;
               }
               else
               {
                  _loc9_ = _loc6_.talk.getRandomLianSheng(_loc8_);
               }
               _loc4_.txt = _loc9_;
               AppFacade.instance.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS,_loc4_);
            }
            this.handleEndDelay();
         }
      }
      
      private function handleRunNext() : void
      {
         if(!this._isStop)
         {
            this._battleAnimationData.startParse();
            this._currentAnimation = WarActionFactory.instance.getAnimationRunner(this._battleAnimationData.attADT,this._battleAnimationData.defenseADTList,this._playList) as AbWarBattleActionRunner;
            this._currentAnimation.addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneAnimationEnd);
            this._currentAnimation.start();
         }
      }
      
      private function handleEndDelay() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.SENCE_BATTLE_END));
      }
      
      public function get senceid() : uint
      {
         return this._senceId;
      }
      
      public function get teamTraceInfo() : Array
      {
         var _loc1_:Array = [];
         if(Boolean(this._teamLeftModel) && Boolean(this._teamRightModel))
         {
            if(this._teamLeftModel.isAttacker)
            {
               _loc1_ = [this._teamLeftModel.uid,this._teamRightModel.uid];
            }
            else
            {
               _loc1_ = [this._teamRightModel.uid,this._teamLeftModel.uid];
            }
         }
         return _loc1_;
      }
      
      public function get teamLeftLeaderid() : uint
      {
         if(this._teamLeftModel)
         {
            return this._teamLeftModel.leaderid;
         }
         return 0;
      }
      
      public function get teamRightLeaderid() : uint
      {
         if(this._teamRightModel)
         {
            return this._teamRightModel.leaderid;
         }
         return 0;
      }
   }
}

