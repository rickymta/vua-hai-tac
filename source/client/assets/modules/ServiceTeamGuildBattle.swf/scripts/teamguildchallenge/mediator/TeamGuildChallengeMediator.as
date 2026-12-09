package teamguildchallenge.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.*;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.data.serviceChallenge.TeamChallengeState;
   import game.events.BaseEvent;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import teamguildchallenge.proxy.GuildFightInfo;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   import teamguildchallenge.view.CheerGuildsWin;
   import teamguildchallenge.view.GuildChallengeBattleInfo;
   import teamguildchallenge.view.GuildChallengeScene;
   import teamguildchallenge.view.GuildsFightVSInfoWin;
   import teamguildchallenge.view.ui.BattleProgress;
   import teamguildchallenge.view.ui.ButtonLine;
   import util.Globalization;
   import util.addZero;
   import util.openModule;
   
   public class TeamGuildChallengeMediator extends PirateMediator
   {
      
      public static const NAME:String = "teamguildchallenge.mediator.TeamGuildChallengeMediator";
      
      private var openModuleName:String = "";
      
      private var cout:CountTimer;
      
      private var fightInfo_guild1:GuildFightInfo;
      
      private var fightInfo_guild2:GuildFightInfo;
      
      public function TeamGuildChallengeMediator(param1:Object = null)
      {
         super(NAME,param1);
         GuildChallengeScene(param1).showHandler = this.showHandler;
         GuildChallengeScene(param1).btn_back.addEventListener(MouseEvent.CLICK,this.leaveSceneHandler);
         GuildChallengeScene(param1).box.addEventListener(MouseEvent.CLICK,this.openModuleHandler);
         GuildChallengeBattleInfo(param1.challengeBattle).txt_state.addEventListener(MouseEvent.CLICK,this.seeFinalBattleHandler);
         GuildChallengeScene(param1).pro_battle.addEventListener(BattleProgress.STARTPK,this.startPKHandler);
         GuildChallengeScene(param1).pro_battle.addEventListener(BattleProgress.OVERPK,this.overPKHandler);
         GuildChallengeBattleInfo(param1.challengeBattle).addEventListener(ButtonLine.CHEER_Guild,this.cheerUserHandler);
         GuildChallengeBattleInfo(param1.challengeBattle).addEventListener(ButtonLine.LOOK_Guild_FIGHTINFO,this.seeFightInfoHandler);
         GuildChallengeScene(param1).btn_rule.addEventListener(MouseEvent.CLICK,this.openBattleRuleHandler);
         GuildChallengeScene(param1).btn_support.addEventListener(MouseEvent.CLICK,this.showSupportInfoHandler);
         GuildChallengeScene(param1).btn_score.addEventListener(MouseEvent.CLICK,this.showMyFightInfoHandler);
         GuildChallengeScene(param1).updateBtn.addEventListener(MouseEvent.CLICK,this.updateFightHandler);
         GuildChallengeScene(param1).changeBtn.addEventListener(MouseEvent.CLICK,this.onChange);
         GuildChallengeScene(param1).updateCdBtn.addEventListener(MouseEvent.CLICK,this.onClearCd);
      }
      
      protected function onClearCd(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_CLEARCD);
      }
      
      protected function onChange(param1:MouseEvent) : void
      {
         openModule(ModuleName.TEAM_CHALLENGE_CHANGE_ORDER_WINDOW);
      }
      
      private function leaveSceneHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_LEAVE);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().teamChallengeData,MainData.getInstance().userData];
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_ENTER);
      }
      
      private function updateFightHandler(param1:MouseEvent) : void
      {
         if(!this.proxy.isUser)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.10"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_TEAM_GUILDWAR_UPDATE);
      }
      
      private function showMyFightInfoHandler(param1:MouseEvent) : void
      {
         var _loc2_:TeamGuildChallengeProxy = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         if(!_loc2_.isUser)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.11"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc3_:Object = {
            "type":"team",
            "datas":_loc2_.findUserFight()
         };
         openModule(ModuleName.MODULE_CHALLENGERANKGAINS,true,_loc3_,false,true);
      }
      
      private function showSupportInfoHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETHISTORYCHEERINFO);
      }
      
      private function openBattleRuleHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.TEAM_CHALLENGE_RULE_WINDOW,true,null,false,true);
      }
      
      private function startPKHandler(param1:Event) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc2_:String = TeamChallengeState.getPromoteProcessState(MainData.getInstance().teamChallengeData.id);
         var _loc3_:TeamGuildChallengeProxy = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         if(int(_loc2_) == 1)
         {
            _loc4_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            _loc5_ = int(MainData.getInstance().teamChallengeData.id);
            GuildChallengeScene(viewComponent).challengeBattle.txt_state.htmlText = "<b>" + _loc4_ + "</b>";
            GuildChallengeScene(viewComponent).challengeBattle.txt_state.visible = true;
            GuildChallengeScene(viewComponent).setData(MainData.getInstance().teamChallengeData.id.toString(),_loc4_,_loc5_.toString());
         }
         else
         {
            GuildChallengeScene(viewComponent).challengeBattle.txt_state.visible = false;
         }
         GuildChallengeBattleInfo(viewComponent.challengeBattle).updateBoxStateByRank(int(_loc2_),false,true);
      }
      
      private function overPKHandler(param1:Event) : void
      {
         var _loc2_:TeamGuildChallengeProxy = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         var _loc3_:Object = _loc2_.getFightResult();
         var _loc4_:String = TeamChallengeState.getPromoteProcessState(MainData.getInstance().teamChallengeData.id);
         var _loc5_:Boolean = !_loc2_.checkTimeInStartPK();
         (_loc5_) && GuildChallengeBattleInfo(viewComponent.challengeBattle).updateBoxStateByRank(int(_loc4_),_loc5_,true);
         this.updateSenceState();
      }
      
      private function openModuleHandler(param1:MouseEvent) : void
      {
         if(param1.target.name == ModuleName.module_PetSceneSprite)
         {
            this.openModuleName = param1.target.name;
            sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_LEAVE);
         }
         else
         {
            openModule(param1.target.name);
         }
      }
      
      private function seeFinalBattleHandler(param1:MouseEvent) : void
      {
         var _loc3_:GuildFightInfo = null;
         var _loc2_:TeamGuildChallengeProxy = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         if(_loc2_.getCurRank() == 1 || _loc2_.getCurRank() == 2 && _loc2_.checkTimeInCurRankStartPK(2))
         {
            this.fightInfo_guild1 = this.fightInfo_guild2 = null;
            for each(_loc3_ in _loc2_.fightResult["info_2"])
            {
               if(_loc3_.order == 1)
               {
                  this.fightInfo_guild1 = _loc3_;
               }
               else if(_loc3_.order == 2)
               {
                  this.fightInfo_guild2 = _loc3_;
               }
            }
            if(this.fightInfo_guild1 == null || this.fightInfo_guild2 == null)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETREPLAYS,{
               "index":0,
               "key":1
            });
         }
      }
      
      private function seeFightInfoHandler(param1:Event) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc2_:Array = [16,8,4,2];
         var _loc3_:int = -1;
         var _loc4_:int = -1;
         var _loc5_:int = -1;
         for each(_loc6_ in _loc2_)
         {
            _loc7_ = GuildChallengeScene(viewComponent).challengeBattle["box_" + _loc6_];
            _loc5_ = _loc7_.indexOf(param1.target);
            if(_loc5_ != -1)
            {
               _loc3_ = _loc5_;
               _loc4_ = _loc6_;
               break;
            }
         }
         sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETREPLAYS,{
            "index":_loc3_,
            "key":_loc4_
         });
      }
      
      private function cheerUserHandler(param1:Event) : void
      {
         var keys:Array;
         var index:int;
         var xml:XML;
         var findIndex:int = 0;
         var findkey:int = 0;
         var cur:int = 0;
         var box:Array = null;
         var server_id:int = 0;
         var info:Array = null;
         var fighter1:GuildFightInfo = null;
         var fighter2:GuildFightInfo = null;
         var curGui:GuildFightInfo = null;
         var cheerWin:CheerGuildsWin = null;
         var cheerInfo:Object = null;
         var event:Event = param1;
         if(this.proxy.isUser)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.12"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         keys = [16,8,4,2];
         findIndex = -1;
         findkey = -1;
         index = -1;
         if(event is DataEvent && (event as DataEvent).data == ButtonLine.CHEER_Guild_Champion)
         {
            findIndex = 0;
            findkey = 1;
         }
         else
         {
            for each(cur in keys)
            {
               box = GuildChallengeScene(viewComponent).challengeBattle["box_" + cur];
               if((index = box.indexOf(event.target)) != -1)
               {
                  findIndex = index;
                  findkey = cur;
                  break;
               }
            }
         }
         server_id = int(MainData.getInstance().teamChallengeData.serverId);
         info = this.proxy.fightResult["info_" + findkey * 2];
         for each(curGui in info)
         {
            if(curGui.order - 1 == findIndex * 2)
            {
               fighter1 = curGui;
            }
            if(curGui.order - 1 == findIndex * 2 + 1)
            {
               fighter2 = curGui;
            }
         }
         if(fighter1 == null || fighter2 == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         xml = XmlManager.teamConquest.teamConquest.(@id == MainData.getInstance().teamChallengeData.id)[0];
         cheerWin = new CheerGuildsWin();
         cheerInfo = this.proxy.cheerInfo[this.proxy.round];
         cheerWin.setData(fighter1,fighter2,this.proxy.getCheerNeedBelly(),this.proxy.hadCheered,cheerInfo ? int(cheerInfo.team_leader) : -1,cheerInfo ? int(cheerInfo.serverid) : -1,findkey * 2,int(xml.@cheerPrize),cheerInfo == null);
         cheerWin.addEventListener(DataEvent.DATA,function confirmCheerHandler(param1:BaseEvent):void
         {
            if(MainData.getInstance().userData.belly_num < proxy.getCheerNeedBelly())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            cheerWin.btn_cheer.enabled = false;
            sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_CHEER,{
               "leaderId":int(param1.data.leaderId),
               "server_id":param1.data.server_id,
               "key":findkey,
               "index":findIndex
            });
         });
         PopUpCenter.addPopUp(CheerGuildsWin.NAME,cheerWin,true,true);
      }
      
      private function updateSenceState() : void
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc1_:String = TeamChallengeState.getPromoteProcessState(MainData.getInstance().teamChallengeData.id);
         var _loc2_:String = "";
         var _loc3_:String = "";
         var _loc4_:TeamGuildChallengeProxy = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         var _loc5_:Boolean = _loc4_.getFightResult().info_1.length > 0;
         if(_loc1_ == TeamChallengeState.STATE_PROMOTION_OVER || _loc5_)
         {
            _loc3_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            GuildChallengeScene(viewComponent).pro_battle.visible = false;
            GuildChallengeScene(viewComponent).btn_updateFightInfo.visible = false;
         }
         else
         {
            _loc7_ = _loc4_.getStartTimeByRank(_loc4_.round);
            if(_loc1_ == TeamChallengeState.STATE_1)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.8");
            }
            else if(_loc1_ == TeamChallengeState.STATE_2)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.9");
            }
            else
            {
               _loc2_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.10"),_loc1_);
            }
            _loc8_ = ServiceChallengeState.parseStringToTimeByType(_loc7_,ServiceChallengeState.TYPE_DAY_HOURS_MINITE);
            GuildChallengeScene(viewComponent).pro_battle.setData(_loc7_,_loc4_.getBattleGapTime());
            GuildChallengeScene(viewComponent).pro_battle.visible = true;
            if(!_loc4_.checkTimeInStartPK())
            {
               _loc3_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.11"),_loc8_,_loc2_);
            }
            GuildChallengeScene(viewComponent).btn_updateFightInfo.visible = _loc4_.canShowFightInfo(int(_loc1_));
         }
         var _loc6_:int = int(MainData.getInstance().teamChallengeData.getViewid());
         GuildChallengeScene(viewComponent).setData(MainData.getInstance().teamChallengeData.id.toString(),_loc3_,_loc6_.toString());
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TEAM_GUILDSERVICEWAR_ENTER,NoticeConst.SC_TEAM_GUILDSERVICEWAR_LEAVE,NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETFIGHTRSULT,NoticeConst.SC_TEAM_GUILDSERVICEWAR_CHEER,NoticeConst.SC_TEAM_GUILDSERVICEWAR_SENDFIGHTRSULT,NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETREPLAYS,NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETRECORD,NoticeConst.TEAM_GUILDWAR_REFRESH_USERS,NoticeConst.TEAM_GUILDSERVICEWAR_CLEARCD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:TeamGuildChallengeProxy = null;
         var _loc4_:Object = null;
         var _loc5_:Boolean = false;
         var _loc6_:CheerGuildsWin = null;
         var _loc7_:GuildsFightVSInfoWin = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         _loc2_ = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_ENTER:
               sendNotification(NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETFIGHTRSULT);
               break;
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_LEAVE:
               GameScene.closeScene(GameScene.TEAM_CHALLENGE_SCENCE_WINDOW);
               if(this.openModuleName != "")
               {
                  GameScene.enterScene(GameScene.PETFARM);
                  this.openModuleName = "";
               }
               break;
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETFIGHTRSULT:
               this.updateSenceState();
               _loc4_ = _loc2_.getFightResult();
               GuildChallengeScene(viewComponent).challengeBattle.setData(_loc4_,_loc2_.getCurRank());
               _loc5_ = _loc2_.ifShowUpdateBtn();
               GuildChallengeScene(viewComponent).updateBtn.visible = _loc5_;
               GuildChallengeScene(viewComponent).changeBtn.visible = _loc5_ && _loc2_.isLeader;
               if(GuildChallengeScene(viewComponent).changeBtn.visible)
               {
                  GuildChallengeScene(viewComponent).updateBtn.x = 650;
               }
               else
               {
                  GuildChallengeScene(viewComponent).updateBtn.x = 710;
               }
               break;
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_CHEER:
               _loc6_ = PopUpCenter.getWinByName(CheerGuildsWin.NAME) as CheerGuildsWin;
               _loc6_.updateCheerInfo(_loc3_);
               break;
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_SENDFIGHTRSULT:
               GuildChallengeScene(viewComponent).challengeBattle.setStateData(_loc3_ as GuildFightInfo);
               break;
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETREPLAYS:
               _loc7_ = new GuildsFightVSInfoWin();
               PopUpCenter.addPopUp(GuildsFightVSInfoWin.NAME,_loc7_,true,true,_loc3_[0]);
               _loc7_.setData(param1.getBody());
               break;
            case NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETRECORD:
               if(param1.getBody())
               {
                  return;
               }
               GuildsFightVSInfoWin(PopUpCenter.getWinByName(GuildsFightVSInfoWin.NAME)).updateInfo();
               break;
            case NoticeConst.TEAM_GUILDWAR_REFRESH_USERS:
               _loc8_ = [];
               for each(_loc10_ in _loc2_.users)
               {
                  if(_loc10_.uid != MainData.getInstance().userData.uid)
                  {
                     _loc8_.push(_loc10_);
                  }
               }
               GuildChallengeScene(viewComponent).userList.clearAll();
               GuildChallengeScene(viewComponent).userList.addItems(_loc8_);
               break;
            case NoticeConst.TEAM_GUILDSERVICEWAR_CLEARCD:
               _loc9_ = int(param1.getBody());
               if(_loc9_ <= 0)
               {
                  GuildChallengeScene(viewComponent).updateCdParent.visible = false;
               }
               else
               {
                  _loc11_ = Math.floor(_loc9_ / 60);
                  _loc12_ = _loc9_ % 60;
                  GuildChallengeScene(viewComponent).updateCdLabel.text = StringUtil.substitute(Globalization.getString("TeamChallengeModule.9"),addZero(String(_loc11_),2),addZero(String(_loc12_),2));
                  GuildChallengeScene(viewComponent).updateCdParent.x = GuildChallengeScene(viewComponent).updateBtn.x + 30;
                  GuildChallengeScene(viewComponent).updateCdParent.visible = true;
               }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.fightInfo_guild1 = null;
         this.fightInfo_guild2 = null;
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.TEAM_CHALLENGE_CHANGE_ORDER_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.TEAM_CHALLENGE_CHANGE_ORDER_WINDOW,ModuleParams.act_Close));
         }
      }
      
      public function get proxy() : TeamGuildChallengeProxy
      {
         return facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
      }
      
      override public function onRegister() : void
      {
      }
   }
}

