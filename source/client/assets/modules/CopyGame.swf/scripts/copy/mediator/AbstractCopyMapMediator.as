package copy.mediator
{
   import copy.proxy.AbstractCopyInfoProxy;
   import copy.proxy.ArmyDataProxy;
   import copy.proxy.CopyInfoProxy;
   import copy.view.AbstractCopyMap;
   import copy.view.AbstractCopyMapModule;
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.effects.FloatBehavior;
   import game.behavior.effects.GlowBehavior;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.GlobalDataManager;
   import game.model.player.PlayerInfo;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AbstractCopyMapMediator extends PirateMediator
   {
      
      protected var _afterBattletalkID:int;
      
      protected var _firstPassCopy:AbstractCopy;
      
      protected var $ui:AbstractCopyMapModule;
      
      public function AbstractCopyMapMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this.$ui = param2 as AbstractCopyMapModule;
         this.$ui.onShow = this.onShow;
         this.$ui.onClose = this.onClose;
         this.$ui.addEventListener("onConfiremed",this.onOnConfiremed);
         this.$ui.addEventListener("onBackTown",this.onOnBackTown);
         this.initMap();
         this.initNavigator();
      }
      
      protected function onOnBackTown(param1:Event) : void
      {
      }
      
      protected function onOnConfiremed(param1:Event) : void
      {
         GameScene.loadSceneAndLeaveCheck(GameScene.TOWN,this.leaveFun);
      }
      
      private function initMap() : void
      {
         this.$ui.map.addEventListener(AbstractCopyMap.COMMON_ENEMY_DATA,this.onClickArmy);
         this.$ui.map.addEventListener(AbstractCopyMap.ELITE_ENEMY_DATA,this.onClickArmy);
         this.$ui.map.addEventListener(AbstractCopyMap.CORPS_ENEMY_DATA,this.onClickArmy);
         this.$ui.map.addEventListener(AbstractCopyMap.COPY_ENTRANCE_DATA,this.onClickArmy);
         this.$ui.map.addEventListener(AbstractCopyMap.BORN_EFFECTS_PLAY_OVER,this.onBornEffectsPlayOver);
      }
      
      protected function onBornEffectsPlayOver(param1:Event) : void
      {
         this.handleCopyTalk();
         this._afterBattletalkID && this.handleTalkAfterBattle(this._afterBattletalkID);
         this._firstPassCopy && this.handleCopyFirstPass(this._firstPassCopy);
         this.resetBattleInfo();
      }
      
      private function resetBattleInfo() : void
      {
         this._afterBattletalkID = 0;
         this._firstPassCopy = null;
      }
      
      private function handleCopyTalk() : void
      {
         var _loc1_:AbstractCopyInfoProxy = this.getProxy();
         var _loc2_:AbstractCopy = _loc1_.copy as AbstractCopy;
         if(!_loc2_.visited && _loc1_.getDefeatArmies().length == 0)
         {
            _loc2_.visited = true;
            if(_loc2_.talkID)
            {
               sendNotification(NoticeConst.START_TALK,_loc2_.talkID);
            }
         }
      }
      
      protected function initNavigator() : void
      {
         this.$ui.navigator.backTown_btn.addEventListener(MouseEvent.CLICK,this.onBackTownHandler);
         this.$ui.navigator.copyPrize_btn.addEventListener(MouseEvent.CLICK,this.onPrizeHandler);
         this.$ui.navigator.mail_btn.addEventListener(MouseEvent.CLICK,this.onMailHandler);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.BATTLE_PLAY_END,NoticeConst.COPY_FIRST_PASS,NoticeConst.NEW_COPY_PRIZE,NoticeConst.TASK_HEADSTATE_REFRESH,NoticeConst.BATTLE_PLAY_RESULT_END];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         if(!this.$ui.stage)
         {
            return;
         }
         switch(param1.getName())
         {
            case NoticeConst.BATTLE_PLAY_END:
            case NoticeConst.TASK_HEADSTATE_REFRESH:
               this.refreshMap();
               break;
            case NoticeConst.COPY_FIRST_PASS:
               this.showPassPanle(CopyManager.getAbstractCopy(int(param1.getBody())));
               break;
            case NoticeConst.NEW_COPY_PRIZE:
               this.addNewPrizeEffect(this.$ui.navigator.copyPrize_btn);
               break;
            case NoticeConst.BATTLE_PLAY_RESULT_END:
               if(this.getProxy().skipArmyId)
               {
                  sendNotification(NoticeConst.OPEN_MONSTER_WINDOW,this.getProxy().skipArmyId);
                  this.getProxy().skipArmyId = 0;
               }
         }
      }
      
      protected function onPrizeHandler(param1:MouseEvent) : void
      {
         this.removeNewPrizeEffect(this.$ui.navigator.copyPrize_btn);
      }
      
      private function onMailHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail,ModuleParams.act_Open));
      }
      
      private function addNewPrizeEffect(param1:DisplayObject) : void
      {
         BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,param1);
         BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,param1);
      }
      
      private function removeNewPrizeEffect(param1:DisplayObject) : void
      {
         BehaviorManager.getInstance().removeBehavior(FloatBehavior,param1);
         BehaviorManager.getInstance().removeBehavior(GlowBehavior,param1);
      }
      
      protected function onBackTownHandler(param1:MouseEvent) : void
      {
         GameScene.loadSceneAndLeaveCheck(GameScene.TOWN,this.leaveFun);
      }
      
      private function leaveFun() : void
      {
         var _loc1_:PlayerInfo = GlobalDataManager.instance.heroInfo;
         GameScene.switchToScene(GameScene.TOWN,{
            "townId":_loc1_.mapid,
            "tx":_loc1_.tx,
            "ty":_loc1_.ty
         });
      }
      
      protected function onShow() : void
      {
         checkDataAvialable(this.onChecked);
      }
      
      private function onChecked() : void
      {
         GuideManager.getInstance().getRunningGuide(Step.COPY,viewComponent);
         this.refreshMap();
      }
      
      protected function getProxy() : AbstractCopyInfoProxy
      {
         return facade.retrieveProxy(CopyInfoProxy.NAME) as AbstractCopyInfoProxy;
      }
      
      protected function refreshMap() : void
      {
         var _loc1_:Object = this.getProxy();
         this.$ui.setCopyModelStateByDefeatInfo(_loc1_.getDefeatArmies());
         var _loc2_:String = _loc1_.copy.name;
         var _loc3_:Number = Number(_loc1_.progress);
         this.playBGM(_loc1_.copy.bgm.toString());
         this.$ui.playEnterEffects(_loc2_,_loc3_);
         this.prevHandleAfterBattle();
      }
      
      protected function prevHandleAfterBattle() : void
      {
         var _loc2_:ArmyDataProxy = null;
         var _loc3_:Army = null;
         var _loc1_:AbstractCopyInfoProxy = this.getProxy() as AbstractCopyInfoProxy;
         if(!_loc1_.afterBattle)
         {
            return;
         }
         _loc1_.afterBattle = false;
         _loc2_ = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         _loc3_ = _loc2_.getArmy();
         if(_loc1_.lastBattleWin())
         {
            if(!_loc3_.defeated)
            {
               _loc3_.defeated = true;
               if(_loc3_.victoryTalkID)
               {
                  this._afterBattletalkID = _loc3_.victoryTalkID;
               }
               else if(_loc1_.pass && _loc1_.isCommonCopy())
               {
                  this._firstPassCopy = _loc1_.copy as Copy;
               }
            }
         }
         else if(_loc3_.loseTalkID)
         {
            this._afterBattletalkID = _loc3_.loseTalkID;
         }
      }
      
      protected function handleTalkAfterBattle(param1:int) : void
      {
         var _loc2_:AbstractCopyInfoProxy = this.getProxy();
         if(param1 != 0)
         {
            sendNotification(NoticeConst.START_TALK,param1);
         }
         else if(_loc2_.pass)
         {
            this.showPassPanle(_loc2_.copy);
         }
      }
      
      private function playBGM(param1:String) : void
      {
         sendNotification(NoticeConst.STOP_BGM);
         if(param1 != "")
         {
            sendNotification(NoticeConst.PLAY_BGM,{"name":param1});
         }
      }
      
      protected function handleCopyFirstPass(param1:Object) : void
      {
         this.showPassPanle(param1);
      }
      
      protected function showPassPanle(param1:Object) : void
      {
         this.$ui.showPassPanel(param1);
      }
      
      protected function onNameClickHandler(param1:MouseEvent) : void
      {
      }
      
      private function onClickArmy(param1:DataEvent) : void
      {
         var _loc2_:int = 0;
         switch(param1.type)
         {
            case AbstractCopyMap.COMMON_ENEMY_DATA:
               _loc2_ = int(param1.data);
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETENEMYDEFEATNUM,this.onGetArmyNum);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETENEMYDEFEATNUM,new SocketCallback(NetConst.RE_COPY_GETENEMYDEFEATNUM,[_loc2_]),_loc2_);
               break;
            case AbstractCopyMap.CORPS_ENEMY_DATA:
               sendNotification(NoticeConst.ENTER_TEAM_MODULE_FROM_COPYMAP,param1.data);
               break;
            case AbstractCopyMap.ELITE_ENEMY_DATA:
               break;
            case AbstractCopyMap.COPY_ENTRANCE_DATA:
               sendNotification(NoticeConst.CS_ENTER_COPY,int(param1.data));
         }
      }
      
      private function onGetArmyNum(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETENEMYDEFEATNUM,this.onGetArmyNum);
         var _loc2_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         var _loc3_:Object = param1.data;
         _loc2_.serverDefeat = _loc3_.serverDefeat;
         _loc2_.userDefeat = _loc3_.userDefeat;
         var _loc4_:Object = param1.callbackParames;
         this.handleClickCommonEnemy(_loc4_[0]);
      }
      
      protected function handleClickCommonEnemy(param1:int) : void
      {
         var _loc2_:Object = this.getProxy();
         var _loc3_:Army = CopyManager.getArmy(param1);
         var _loc4_:String = _loc2_.checkArmyCanAttackable(param1);
         if(_loc4_ == "ok")
         {
            if(!_loc3_.visited)
            {
               _loc3_.visited = true;
               if(Boolean(_loc3_.clickTalkID) && _loc2_.defeatAndppearArmies.indexOf(param1.toString()) == -1)
               {
                  sendNotification(NoticeConst.START_TALK,_loc3_.clickTalkID);
               }
               else
               {
                  sendNotification(NoticeConst.OPEN_MONSTER_WINDOW,param1);
               }
            }
            else
            {
               sendNotification(NoticeConst.OPEN_MONSTER_WINDOW,param1);
            }
         }
         else
         {
            sendNotification(NoticeConst.OPEN_MONSTER_WINDOW,param1);
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().taskData];
      }
      
      protected function onClose() : void
      {
         this.resetBattleInfo();
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this.$ui.map);
      }
   }
}

