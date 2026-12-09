package tavern.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.pretigeHero.PrestigeHerosManager;
   import game.xmlParsers.pretigeHero.RecruitHeroData;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.event.TabEvent;
   import org.puremvc.as3.interfaces.INotification;
   import tavern.mvc.command.TavernHerosCommand;
   import tavern.mvc.events.SelectedHeroEvent;
   import tavern.mvc.proxy.TavernProxy;
   import tavern.mvc.view.HerosGroupPanel;
   import tavern.mvc.view.TavernWindow;
   import util.Globalization;
   
   public class TavernMediator extends PirateMediator
   {
      
      public static const NAME:String = "TavernMediator";
      
      private var currentState:int;
      
      private var inviteGroupData:Array;
      
      private var activeGroupData:Array;
      
      private var showNum:int;
      
      public function TavernMediator(param1:Object = null)
      {
         super(NAME,param1);
         TavernWindow(param1).closeHander = this.closeHandler;
         TavernWindow(param1).showHander = this.showHandler;
         TavernWindow(param1).tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         TavernWindow(param1).addEventListener(SelectedHeroEvent.SELECTED_HERO_CHANGE,this.selectedHeroChange_Handler);
         TavernWindow(param1).addEventListener("EVENT_ACTIVE",this.activeHero_Handler);
         TavernWindow(param1).addEventListener("EVENT_INVITE",this.inviteHero_Handler);
         TavernWindow(param1).addEventListener("leaveTeam",this.leaveTeam_Handler);
      }
      
      private function leaveTeam_Handler(param1:DataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.data));
         if(int(param1.data) == MainData.getInstance().groupData.roleModle.hid)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.11"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(Boolean(_loc2_.hasEquipment) || Boolean(_loc2_.hasTreasure()) || Boolean(_loc2_.hasElement()))
         {
            _loc3_ = _loc2_.equipsList.length + _loc2_.treasureList.length + _loc2_.elementList.length;
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc3_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("tavern.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         if(MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(int(param1.data)))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         facade.sendNotification(NoticeConst.CS_FIREHERO,_loc2_.htid);
      }
      
      private function inviteHero_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().groupData.maxHeroNum);
         var _loc3_:int = int(MainData.getInstance().groupData.numHeros());
         var _loc4_:int = int(HeroDataUtil.indexHeroRecruitPriceById(int(param1.data)));
         if(MainData.getInstance().userData.belly_num < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.21"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc3_ < _loc2_)
         {
            sendNotification(NoticeConst.CS_RECRUITHERO,param1.data);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function activeHero_Handler(param1:DataEvent) : void
      {
         var _loc2_:RecruitHeroData = PrestigeHerosManager.getHerosByHeroTempID(int(param1.data));
         if(MainData.getInstance().userData.prestige_num < _loc2_.needPretige)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.18"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_ACTIVETHERO,param1.data);
      }
      
      private function selectedHeroChange_Handler(param1:SelectedHeroEvent) : void
      {
         TavernWindow(viewComponent).setHeroInfo(param1.hero);
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.currentState == TavernWindow(viewComponent).tab.selectedIndex)
         {
            return;
         }
         TavernWindow(viewComponent).setDefaultHeroInfo();
         this.currentState = TavernWindow(viewComponent).tab.selectedIndex;
         if(this.currentState == HerosGroupPanel.invitePane)
         {
            GuideManager.getInstance().nextStep(Step.PUB,6);
            TavernWindow(viewComponent).setHerosGroupData(this.inviteGroupData,this.currentState);
         }
         else
         {
            GuideManager.getInstance().nextStep(Step.PUB,3);
            TavernWindow(viewComponent).setHerosGroupData(this.activeGroupData,this.currentState);
         }
      }
      
      private function showHandler(param1:Object = null) : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step18))
         {
            TavernWindow(viewComponent).tab.setTabVisible(1,true);
         }
         checkDataAvialable(this.showWindowInfo);
      }
      
      private function closeHandler(param1:Object = null) : void
      {
         GuideManager.getInstance().nextStep(Step.PUB);
         this.inviteGroupData = [];
         this.activeGroupData = [];
         MainData.getInstance().tavernData.recuritedHero = 0;
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
      }
      
      private function showWindowInfo() : void
      {
         this.currentState = 0;
         ++this.showNum;
         this.inviteGroupData = TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).getRecruitHerosList();
         this.activeGroupData = this.getActiveHeros(MainData.getInstance().userData.prestige_num);
         TavernWindow(viewComponent).setHerosGroupData(this.inviteGroupData,this.currentState);
         TavernWindow(viewComponent).setHerosListData(MainData.getInstance().groupData.list,MainData.getInstance().groupData.maxHeroNum);
         MainData.getInstance().groupData.bindSetter("changedHero",this.changedHero_Handler);
         GuideManager.getInstance().getRunningGuide(Step.PUB,viewComponent);
      }
      
      private function changedHero_Handler(param1:Object = null) : void
      {
         TavernWindow(viewComponent).setHerosListData(MainData.getInstance().groupData.list,MainData.getInstance().groupData.maxHeroNum);
      }
      
      private function getInviteHerosData(param1:Array) : Array
      {
         var filterReLiveNum:Function = null;
         var filterLevel:Function = null;
         var filterID:Function = null;
         var data:Array = param1;
         filterReLiveNum = function(param1:*, param2:int, param3:Array):Boolean
         {
            return HeroDetailData(param1).rebirthNum > 0;
         };
         filterLevel = function(param1:*, param2:int, param3:Array):Boolean
         {
            return HeroDetailData(param1).rebirthNum == 0 && HeroDetailData(param1).level > 0;
         };
         filterID = function(param1:*, param2:int, param3:Array):Boolean
         {
            return HeroDetailData(param1).rebirthNum == 0 && HeroDetailData(param1).level == 0;
         };
         var cloneData:Array = data.slice();
         var reLiveData:Array = data.filter(filterReLiveNum).sortOn("rebirthNum",Array.DESCENDING | Array.NUMERIC);
         var lvData:Array = data.filter(filterLevel).sortOn("level",Array.DESCENDING | Array.NUMERIC);
         var idData:Array = data.filter(filterID).sortOn("hid",Array.DESCENDING | Array.NUMERIC);
         return reLiveData.concat(lvData).concat(idData);
      }
      
      private function getActiveHeros(param1:int) : Array
      {
         var sort1:Array;
         var sort2:Array;
         var j:int = 0;
         var activedHeros:Array = null;
         var unactivedHeros:Array = null;
         var filterActive:Function = null;
         var pretige:int = param1;
         filterActive = function(param1:*, param2:int, param3:Array):void
         {
            var _loc9_:RecruitHeroData = null;
            var _loc10_:Boolean = false;
            var _loc4_:Boolean = false;
            var _loc5_:Array = MainData.getInstance().groupData.list.slice();
            var _loc6_:Array = TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).getRecruitHerosList().slice();
            var _loc7_:Array = _loc5_.concat(_loc6_);
            var _loc8_:int = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc9_ = RecruitHeroData(param1);
               _loc9_.name = HeroDataUtil.indexHeroNameBytid(_loc9_.htid);
               _loc10_ = Boolean(MainData.getInstance().heroSoulTransferData.isHeroTransfered(_loc9_.htid));
               if(_loc9_.htid == HeroDetailData(_loc7_[_loc8_]).htid || _loc10_)
               {
                  _loc9_.actived = true;
                  activedHeros.push(param1);
                  break;
               }
               _loc8_++;
            }
            if(_loc9_.actived)
            {
               return;
            }
            if(j < 4)
            {
               var _loc12_:int = int(j + 1);
               j = _loc12_;
               _loc9_.canAvtive = Boolean(int(_loc9_.needPretige) <= pretige);
               unactivedHeros.push(param1);
            }
         };
         var heros:Array = PrestigeHerosManager.getHeros().slice();
         j = 0;
         activedHeros = [];
         unactivedHeros = [];
         heros.forEach(filterActive);
         sort1 = activedHeros.sortOn("needPretige",Array.NUMERIC);
         sort2 = unactivedHeros.sortOn("needPretige",Array.NUMERIC);
         return sort1.concat(sort2);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(TavernHerosCommand,NoticeConst.CS_RECRUITHERO,NoticeConst.CS_ACTIVETHERO,NoticeConst.CS_FIREHERO);
         AppFacade.instance.registerProxy(new TavernProxy(TavernProxy.NAME));
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_RECRUITHERO,NoticeConst.CS_ACTIVETHERO,NoticeConst.CS_FIREHERO);
         AppFacade.instance.removeProxy(TavernProxy.NAME);
         MainData.getInstance().groupData.unBindSetter("changedHero",this.changedHero_Handler);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().userData,MainData.getInstance().tavernData,MainData.getInstance().bagData,MainData.getInstance().heroSoulTransferData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ACTIVETHERO,NoticeConst.SC_FRESHRECRUITHERO,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step18)];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_ACTIVETHERO:
               this.inviteGroupData = TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).getRecruitHerosList();
               this.activeGroupData = this.getActiveHeros(MainData.getInstance().userData.prestige_num);
               TavernWindow(viewComponent).setHerosGroupData(this.activeGroupData,this.currentState,true);
               break;
            case NoticeConst.SC_FRESHRECRUITHERO:
               this.inviteGroupData = TavernProxy(facade.retrieveProxy(TavernProxy.NAME)).getRecruitHerosList();
               if(this.currentState == HerosGroupPanel.invitePane)
               {
                  TavernWindow(viewComponent).setHerosGroupData(this.inviteGroupData,this.currentState,true);
               }
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step18):
               TavernWindow(viewComponent).tab.setTabVisible(1,true);
               break;
            default:
               throw new Error("不存在" + param1.getName());
         }
      }
   }
}

