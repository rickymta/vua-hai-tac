package application.view
{
   import application.model.BattleDataProxy;
   import application.view.battleInfo.BattleInfoUI;
   import application.view.battleInfo.boss.BossBattleInfoUI;
   import application.view.battleInfo.formation.BattleFormationGrid;
   import battleConfig.BattleNotificationsNames;
   import flash.display.DisplayObject;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISprite;
   import model.PlayerListModel;
   import model.PlayerModel;
   import mx.binding.utils.ChangeWatcher;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BattleInfoMediator extends Mediator implements IMediator
   {
      
      public static const NAME:String = "application.view.BattleInfoMediator";
      
      private var _watcherOfHp:ChangeWatcher;
      
      private var _watcherOfRage:ChangeWatcher;
      
      private var _roundWatcher:ChangeWatcher;
      
      private var _bossId:uint;
      
      private var _mode:int = 1;
      
      public var curRoundNum:int;
      
      public function BattleInfoMediator()
      {
         super(NAME);
      }
      
      override public function getViewComponent() : Object
      {
         if(this._mode == 0)
         {
            if(!this.viewComponent)
            {
               this.viewComponent = new BattleInfoUI();
            }
         }
         else if(!this.viewComponent)
         {
            this.viewComponent = new BossBattleInfoUI();
         }
         return this.viewComponent;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [BattleNotificationsNames.BATTLE_SHOW_INFO_UI,BattleNotificationsNames.BATTLE_REMOVE_INFO_UI,BattleNotificationsNames.BATTLE_ROUND_CHANGE,NoticeConst.STAGE_RESIZE,BattleNotificationsNames.ADD_BENCH_TO_FORMATION];
      }
      
      private function getRoundString(param1:int) : String
      {
         var _loc2_:String = null;
         if(param1 < 10)
         {
            _loc2_ = "0" + param1.toString();
         }
         else
         {
            _loc2_ = param1.toString();
         }
         return _loc2_;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var ui:BattleInfoUI = null;
         var bossUI:BossBattleInfoUI = null;
         var boosModel:PlayerModel = null;
         var pro:BattleDataProxy = null;
         var prox:BattleDataProxy = null;
         var URLfunction:Function = null;
         var playerdata:PlayerModel = null;
         var currentUI:DisplayObject = null;
         var playerModel:PlayerModel = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case BattleNotificationsNames.BATTLE_ROUND_CHANGE:
               this.curRoundNum = int(notification.getBody());
               if(this._mode == 0)
               {
                  ui = this.getViewComponent() as BattleInfoUI;
                  ui.roundLabel.text = this.getRoundString(int(notification.getBody()));
               }
               else
               {
                  bossUI = this.getViewComponent() as BossBattleInfoUI;
                  boosModel = PlayerListModel.instance.indexPlayer(this._bossId);
                  if(Boolean(boosModel) && Boolean(bossUI))
                  {
                     if(boosModel.currentHP > 0)
                     {
                        (this.getViewComponent() as BossBattleInfoUI).bloodProcessToPercent = boosModel.currentHP / boosModel.maxHP;
                        (this.getViewComponent() as BossBattleInfoUI).hpLabel.text = boosModel.currentHP + "/" + boosModel.maxHP;
                     }
                     else
                     {
                        (this.getViewComponent() as BossBattleInfoUI).bloodProcessToPercent = 0;
                        (this.getViewComponent() as BossBattleInfoUI).hpLabel.text = "0/" + boosModel.maxHP;
                     }
                     bossUI.rageLabel.text = boosModel.currentAngryPoint.toString();
                  }
                  bossUI.roundLabel.text = this.getRoundString(int(notification.getBody()));
               }
               break;
            case BattleNotificationsNames.BATTLE_SHOW_INFO_UI:
               pro = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
               this._bossId = pro.bossid;
               if(pro)
               {
                  if(pro.bossid > 0)
                  {
                     this._mode = 1;
                  }
                  else
                  {
                     this._mode = 0;
                  }
               }
               if(this._mode == 0)
               {
                  ui = this.getViewComponent() as BattleInfoUI;
                  if(!ui.parent)
                  {
                     SourceManager.instance.userInfoLayer.addChild(ui);
                     ui.show();
                     ui.roundLabel.text = "00";
                  }
                  this.updateHeroesData();
               }
               else
               {
                  bossUI = this.getViewComponent() as BossBattleInfoUI;
                  if(!bossUI.parent)
                  {
                     SourceManager.instance.userInfoLayer.addChild(bossUI);
                     bossUI.show();
                     bossUI.roundLabel.text = "00";
                     prox = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
                     bossUI.bossInfoLabel.text = "Lv." + prox.armyTeamModel.leaderLevel + prox.armyTeamModel.teamName;
                     bossUI.roleInfoLabel.text = "Lv." + prox.playerTeamModel.leaderLevel + prox.playerTeamModel.teamName;
                     URLfunction = function getURL(param1:uint):String
                     {
                        var _loc2_:String = HeroDataUtil.indexHeroCircleImageNameBytid(param1);
                        if(_loc2_ != "" && _loc2_ != null)
                        {
                           if(HeroDataUtil.isRoleHero(param1))
                           {
                              return UrlManager.getUserHeadUrl(_loc2_);
                           }
                           return UrlManager.getHeroUrl(_loc2_);
                        }
                        return null;
                     };
                     bossUI.bossImage.imageURLgetter = URLfunction;
                     playerdata = PlayerListModel.instance.indexPlayer(this._bossId);
                     if(playerdata)
                     {
                        bossUI.bossImage.tid = playerdata.modelid;
                     }
                     else
                     {
                        bossUI.bossImage.reset();
                     }
                     bossUI.roleImage.imageURLgetter = URLfunction;
                     playerdata = PlayerListModel.instance.teamALeaderModel;
                     if(playerdata)
                     {
                        bossUI.roleImage.tid = playerdata.modelid;
                        if(playerdata.modelid == 11006)
                        {
                           bossUI.roleImage.x = bossUI.roleSkin.x + 21;
                           bossUI.roleImage.y = bossUI.roleSkin.y - 5;
                        }
                        else if(playerdata.modelid == 11002)
                        {
                           bossUI.roleImage.x = bossUI.roleSkin.x + 24;
                           bossUI.roleImage.y = bossUI.roleSkin.y - 10;
                        }
                        else if(playerdata.modelid == 11005)
                        {
                           bossUI.roleImage.x = bossUI.roleSkin.x + 24;
                           bossUI.roleImage.y = bossUI.roleSkin.y - 4;
                        }
                        else if(playerdata.modelid == 11003)
                        {
                           bossUI.roleImage.x = bossUI.roleSkin.x + 24;
                           bossUI.roleImage.y = bossUI.roleSkin.y - 8;
                        }
                        else if(playerdata.modelid == 11004)
                        {
                           bossUI.roleImage.x = bossUI.roleSkin.x + 24;
                           bossUI.roleImage.y = bossUI.roleSkin.y - 5;
                        }
                        else
                        {
                           bossUI.roleImage.x = bossUI.roleSkin.x + 17;
                           bossUI.roleImage.y = bossUI.roleSkin.y - 4;
                        }
                     }
                     else
                     {
                        bossUI.bossImage.reset();
                     }
                  }
                  this.bind();
               }
               break;
            case BattleNotificationsNames.BATTLE_REMOVE_INFO_UI:
               currentUI = this.getViewComponent() as DisplayObject;
               DisplayHelper.removeFromStage(currentUI);
               if(currentUI is UISprite)
               {
                  (currentUI as UISprite).dispose();
               }
               this.setViewComponent(null);
               break;
            case NoticeConst.STAGE_RESIZE:
               if(this._mode == 0)
               {
                  ui = this.getViewComponent() as BattleInfoUI;
                  ui.refresh();
               }
               else
               {
                  bossUI = this.getViewComponent() as BossBattleInfoUI;
                  bossUI.refresh();
               }
               break;
            case BattleNotificationsNames.BATTLE_REQUEST_REPLAY:
               if(this._mode == 0)
               {
                  ui = this.getViewComponent() as BattleInfoUI;
                  if(ui)
                  {
                     DisplayHelper.removeFromStage(ui);
                     ui.dispose();
                  }
                  this.setViewComponent(new BattleInfoUI());
               }
               else
               {
                  bossUI = this.getViewComponent() as BossBattleInfoUI;
                  playerModel = PlayerListModel.instance.indexPlayer(this._bossId);
                  if(playerModel)
                  {
                     bossUI.hpLabel.text = Math.min(playerModel.maxHP,playerModel.currentHP) + "/" + playerModel.maxHP;
                     bossUI.rageLabel.text = playerModel.currentAngryPoint.toString();
                  }
                  bossUI = this.getViewComponent() as BossBattleInfoUI;
                  bossUI.bloodProcessToPercent = 1;
                  bossUI.rageProcessTo = 0;
                  bossUI.roundLabel.text = "00";
                  bossUI.removeHeroInfoWindow();
               }
               break;
            case BattleNotificationsNames.ADD_BENCH_TO_FORMATION:
               this.addBenchToFormation(int(notification.getBody()));
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         var _loc1_:BattleInfoUI = this.getViewComponent() as BattleInfoUI;
         if(_loc1_)
         {
            _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
            _loc1_.dispose();
            _loc1_ = null;
         }
         var _loc2_:BossBattleInfoUI = this.getViewComponent() as BossBattleInfoUI;
         if(_loc2_)
         {
            DisplayHelper.removeFromStage(_loc2_);
            _loc2_.dispose();
            _loc2_ = null;
         }
         this.setViewComponent(null);
         this.releaseBind();
      }
      
      private function bind() : void
      {
         var _loc1_:BattleDataProxy = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         this._bossId = _loc1_.bossid;
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._bossId);
         if(!_loc2_)
         {
            PlayerListModel.instance.teamBList[0];
            _loc2_ = PlayerListModel.instance.indexPlayer(this._bossId);
         }
         if(_loc2_)
         {
            if(Boolean(this._watcherOfHp) || Boolean(this._watcherOfRage) || Boolean(this._roundWatcher))
            {
               this.releaseBind();
            }
            _loc2_.hpChangeCallBack = this.onHpDataChage;
            _loc2_.rageChangeCallBack = this.onRageDataChage;
            return;
         }
         throw new Error("没有找到对应的boss");
      }
      
      private function onHpDataChage(param1:* = null) : void
      {
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._bossId);
         if(_loc2_.currentHP > 0)
         {
            (this.getViewComponent() as BossBattleInfoUI).bloodProcessToPercent = Math.min(_loc2_.maxHP,_loc2_.currentHP) / _loc2_.maxHP;
            (this.getViewComponent() as BossBattleInfoUI).hpLabel.text = Math.min(_loc2_.maxHP,_loc2_.currentHP) + "/" + _loc2_.maxHP;
         }
         else
         {
            (this.getViewComponent() as BossBattleInfoUI).bloodProcessToPercent = 0;
            (this.getViewComponent() as BossBattleInfoUI).hpLabel.text = "0/" + _loc2_.maxHP;
         }
      }
      
      private function onRageDataChage(param1:* = null) : void
      {
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._bossId);
         var _loc3_:BossBattleInfoUI = this.getViewComponent() as BossBattleInfoUI;
         _loc3_.rageProcessTo = _loc2_.currentAngryPoint;
         _loc3_.rageLabel.text = _loc2_.currentAngryPoint.toString();
      }
      
      private function updateHeroesData() : void
      {
         var _loc4_:uint = 0;
         var _loc6_:PlayerModel = null;
         var _loc7_:BattleFormationGrid = null;
         var _loc1_:Array = PlayerListModel.instance.teamAList;
         var _loc2_:Array = PlayerListModel.instance.teamBList;
         var _loc3_:BattleInfoUI = this.getViewComponent() as BattleInfoUI;
         var _loc5_:uint = 0;
         if(Boolean(_loc1_) && Boolean(_loc1_.length))
         {
            _loc4_ = _loc1_.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = PlayerListModel.instance.indexPlayer(_loc1_[_loc5_]);
               if(!_loc6_.isBench)
               {
                  _loc7_ = _loc3_.formationOfGamePlayer.indexGridByid(_loc6_.indexInTeam + 1);
                  if(_loc7_)
                  {
                     _loc7_.uid = _loc6_.id;
                     _loc7_.circleToHealthState();
                  }
               }
               _loc5_++;
            }
         }
         _loc5_ = 0;
         if(Boolean(_loc2_) && Boolean(_loc2_.length))
         {
            _loc4_ = _loc2_.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = PlayerListModel.instance.indexPlayer(_loc2_[_loc5_]);
               if(!_loc6_.isBench)
               {
                  _loc7_ = _loc3_.formationOfArmy.indexGridByid(_loc6_.indexInTeam + 1);
                  if(_loc7_)
                  {
                     _loc7_.uid = _loc6_.id;
                     _loc7_.circleToHealthState();
                  }
               }
               _loc5_++;
            }
         }
      }
      
      private function releaseBind() : void
      {
         if(this._watcherOfHp)
         {
            this._watcherOfHp.unwatch();
            this._watcherOfHp = null;
         }
         if(this._watcherOfRage)
         {
            this._watcherOfRage.unwatch();
            this._watcherOfRage = null;
         }
      }
      
      private function addBenchToFormation(param1:int) : void
      {
         var _loc4_:BattleFormationGrid = null;
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         var _loc3_:BattleInfoUI = this.getViewComponent() as BattleInfoUI;
         if(Boolean(_loc3_) && Boolean(_loc2_))
         {
            if(_loc2_.teamid == 1)
            {
               _loc4_ = _loc3_.formationOfGamePlayer.indexGridByid(_loc2_.indexInTeam + 1);
            }
            else
            {
               _loc4_ = _loc3_.formationOfArmy.indexGridByid(_loc2_.indexInTeam + 1);
            }
            if(_loc4_)
            {
               _loc4_.uid = _loc2_.id;
               _loc4_.circleToHealthState();
            }
         }
      }
   }
}

