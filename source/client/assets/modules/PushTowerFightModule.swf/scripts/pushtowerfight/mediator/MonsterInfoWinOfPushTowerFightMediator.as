package pushtowerfight.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pushtowerfight.model.DataProxy;
   import pushtowerfight.model.ServiceProxy;
   import pushtowerfight.model.vo.InfoVO;
   import pushtowerfight.view.formation.MonsterInfoWinOfPushTowerFight;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MonsterInfoWinOfPushTowerFightMediator extends PirateMediator
   {
      
      public static const NAME:String = "MonsterInfoWinOfPushTowerFightMediator";
      
      private var _ui:MonsterInfoWinOfPushTowerFight;
      
      public function MonsterInfoWinOfPushTowerFightMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as MonsterInfoWinOfPushTowerFight;
         this._ui.stopDrag();
         this._ui.showHander = this.showHander;
         this._ui.refreshBtn.addEventListener(MouseEvent.CLICK,this.onRefrenshBtn);
         this._ui.infoPane.monsterInfoMC.btn_startPK.addEventListener(MouseEvent.CLICK,this.onStartPk);
         this._ui.infoPane.monsterInfoMC.skipMovieCB.addEventListener(MouseEvent.CLICK,this.onSkip);
         this._ui.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.onChange);
      }
      
      protected function onSkip(param1:MouseEvent) : void
      {
         var _loc2_:DataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         _loc2_.dataVO.isSkipBattle = this._ui.infoPane.monsterInfoMC.skipMovieCB.isCheck;
      }
      
      protected function onChange(param1:Event) : void
      {
         if(this._ui.tabBar.selectedIndex != 1)
         {
            return;
         }
         var _loc2_:ServiceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         _loc2_.guide();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PUSH_TOWER_REFRESH_HEROS,NoticeConst.PUSH_TOWER_GUIDE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:DataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         switch(param1.getName())
         {
            case NoticeConst.PUSH_TOWER_REFRESH_HEROS:
               _loc2_.dataVO.saveFormation = [0,0,0,0,0,0,0,0,0];
               this.refreshMonsters();
               this.refreshCounts();
               break;
            case NoticeConst.PUSH_TOWER_GUIDE:
               this.refreshRaid();
         }
      }
      
      protected function onStartPk(param1:MouseEvent) : void
      {
         var xml:XML;
         var proxy:DataProxy = null;
         var sProxy:ServiceProxy = null;
         var xml1:XML = null;
         var arr:Array = null;
         var count:int = 0;
         var current:int = 0;
         var time1:Number = NaN;
         var time2:Number = NaN;
         var event:MouseEvent = param1;
         proxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         sProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         for each(xml1 in XmlManager.tuitu.elements())
         {
            time1 = Number(TimeManager.getInstance().getTime());
            time2 = proxy.dataVO.endTimeFight;
            if(time1 > time2)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("push.15"),
                  "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
               });
               return;
            }
         }
         if(proxy.dataVO.remainingFail == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.12"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         xml = XmlManager.tuitu_army.elements().(@armyId == proxy.dataVO.armyIDPlaying)[0];
         arr = this._ui.infoPane.createCurrentFormation();
         count = 0;
         for each(current in arr)
         {
            if(current != 0)
            {
               count++;
            }
         }
         if(count < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.07"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         if(count > int(xml.@joinNumber))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("push.08"),int(xml.@joinNumber)),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         proxy.dataVO.saveFormation = arr;
         sProxy.challenge();
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_PUSHCOPY_MONSTER_INFO,ModuleParams.act_Close));
      }
      
      protected function onRefrenshBtn(param1:MouseEvent) : void
      {
         var needGoldint:int;
         var sProxy:ServiceProxy = null;
         var proxy:DataProxy = null;
         var xml1:XML = null;
         var pop:ConfirmSwitchShowWindow = null;
         var _check:Function = null;
         var time1:Number = NaN;
         var time2:Number = NaN;
         var event:MouseEvent = param1;
         _check = function():void
         {
            var _loc1_:Array = null;
            proxy.dataVO.ifAutoRefresh = (pop.cbAlertAgain as SwitchButton).isCheck;
            _loc1_ = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_PUSHTOWER_TISHI,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc1_);
         };
         sProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         proxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         if(proxy.dataVO.remainingFail == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.12"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         for each(xml1 in XmlManager.tuitu.elements())
         {
            time1 = Number(TimeManager.getInstance().getTime());
            time2 = proxy.dataVO.endTimeFight;
            if(time1 > time2)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("push.15"),
                  "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
               });
               return;
            }
         }
         if(proxy.dataVO.freeRefreshTimes == 0 && proxy.dataVO.goldRefreshTimes == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.10"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         needGoldint = proxy.refreshTimesNeedGold();
         if(proxy.dataVO.freeRefreshTimes == 0 && MainData.getInstance().userData.gold_num < needGoldint)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("push.09"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         this._ui.clearRightHeroes();
         if(proxy.dataVO.freeRefreshTimes == 0)
         {
            if(proxy.dataVO.ifAutoRefresh)
            {
               sProxy.refreshHeros(1);
            }
            else if(!MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_PUSHTOWER_TISHI))
            {
               pop = PopUpCenter.confirmSwitchShowWin(this._ui,"PushTowerRefresh",StringUtil.substitute(Globalization.getString("push.16"),needGoldint),function():void
               {
                  sProxy.refreshHeros(1);
               },null,0,true);
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            }
            else
            {
               sProxy.refreshHeros(1);
            }
         }
         else
         {
            sProxy.refreshHeros(0);
         }
      }
      
      private function showHander(param1:Object = null) : void
      {
         var _loc4_:XML = null;
         var _loc2_:DataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         var _loc3_:int = 0;
         for each(_loc4_ in XmlManager.tuitu.elements())
         {
            _loc3_ = int(_loc4_.@fastId);
         }
         _loc2_.dataVO.isSkipBattle = false;
         this._ui.infoPane.monsterInfoMC.skipMovieCB.isCheck = _loc2_.dataVO.isSkipBattle;
         if(_loc2_.dataVO.armyIDPlaying < _loc3_)
         {
            this._ui.infoPane.monsterInfoMC.skipMovieCB.visible = false;
         }
         this.refreshMonsters();
         this.refreshCounts();
      }
      
      private function refreshMonsters() : void
      {
         var proxy:DataProxy = null;
         var current:* = undefined;
         var arr:Array = null;
         var armyId:int = 0;
         var xml:XML = null;
         var teamXml:XML = null;
         var arr1:Array = null;
         var para1:Object = null;
         proxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         arr = [];
         for each(current in proxy.dataVO.heros)
         {
            arr.push(current);
         }
         this._ui.setLeftHeroFormationInfo(arr);
         arr = [];
         for each(current in proxy.dataVO.saveFormation)
         {
            arr.push(current);
         }
         this._ui.setHeroFormationInfo(arr);
         armyId = proxy.dataVO.armyIDPlaying;
         xml = XmlManager.tuitu_army.elements().(@armyId == armyId)[0];
         teamXml = XmlManager.teamConf.elements().(@id == int(xml.@monstersquadID))[0];
         arr1 = String(teamXml.@monsterID).split(",");
         if(int(xml.@formationShow) == 1)
         {
            arr = [];
            for each(current in arr1)
            {
               arr.push(int(current));
            }
            this._ui.infoPane.setNpcBossFormationInfo(arr);
         }
         else
         {
            this._ui.infoPane.hiddenNpcBossFormationInfo();
         }
         para1 = {
            "level":int(xml.@level),
            "name":String(xml.@name),
            "icon":String(xml.@iconBig),
            "info":String(xml.@info),
            "itemDrop":String(xml.@itemDrop),
            "showIcon":int(xml.@formationShow) == 1,
            "reward1":int(xml.@exp),
            "reward2":int(xml.@renovateGifts),
            "reward3":int(xml.@lostGifts)
         };
         this._ui.infoPane.setBossData(para1);
      }
      
      private function refreshRaid() : void
      {
         var proxy:DataProxy = null;
         var armyId:int = 0;
         var xml:XML = null;
         var raidArr:Array = null;
         var raidBest:Array = null;
         var raidArmyName:String = null;
         var one:Object = null;
         var oneDate:InfoVO = null;
         var heroesId:int = 0;
         var position:* = undefined;
         proxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         armyId = proxy.dataVO.armyIDPlaying;
         xml = XmlManager.tuitu_army.elements().(@armyId == armyId)[0];
         raidArr = [];
         raidBest = [];
         raidArmyName = String(xml.@name);
         heroesId = 1;
         for(position in proxy.dataVO.campFiveUser)
         {
            for each(oneDate in proxy.dataVO.campFiveUser[position])
            {
               if(oneDate != null)
               {
                  one = {};
                  one.uid = oneDate.uid;
                  one.uname = oneDate.uname;
                  one.serverName = oneDate.severName;
                  one.group_id = position;
                  one.fight_replay_id = heroesId++;
                  one.heroes = oneDate.heros;
                  raidArr.push(one);
               }
            }
         }
         if(proxy.dataVO.allSeverThreeUser)
         {
            for each(oneDate in proxy.dataVO.allSeverThreeUser)
            {
               if(oneDate != null)
               {
                  one = {};
                  one.uid = oneDate.uid;
                  one.uname = oneDate.uname;
                  one.serverName = oneDate.severName;
                  one.group_id = position;
                  one.fight_replay_id = heroesId++;
                  one.heroes = oneDate.heros;
                  raidBest.push(one);
               }
            }
         }
         this._ui.raidersPane.setNoneGroupData(raidArr,raidBest,raidArmyName,1);
      }
      
      private function refreshCounts() : void
      {
         var _loc1_:DataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._ui.freeRefrensh.text = StringUtil.substitute(Globalization.getString("push.04"),_loc1_.dataVO.freeRefreshTimes);
         this._ui.goldRefrensh.text = StringUtil.substitute(Globalization.getString("push.05"),_loc1_.dataVO.goldRefreshTimes);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this._ui = null;
      }
   }
}

