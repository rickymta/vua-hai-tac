package guildChallenge.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.GuildChallengeState;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.events.BaseEvent;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import guildChallenge.command.GuildChallengeCommand;
   import guildChallenge.proxy.GuildChallengeProxy;
   import guildChallenge.proxy.GuildFightInfo;
   import guildChallenge.view.CheerGuildsWin;
   import guildChallenge.view.GuildChallengeBattleInfo;
   import guildChallenge.view.GuildChallengeScene;
   import guildChallenge.view.GuildsFightVSInfoWin;
   import guildChallenge.view.ui.BattleProgress;
   import guildChallenge.view.ui.ButtonLine;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class GuildChallengeMediator extends PirateMediator
   {
      
      public static const NAME:String = "guildChallenge.mediator.GuildChallengeMediator";
      
      private var curID:int;
      
      private var openModuleName:String = "";
      
      private var cout:CountTimer;
      
      private var fightInfo_guild1:GuildFightInfo;
      
      private var fightInfo_guild2:GuildFightInfo;
      
      public function GuildChallengeMediator(param1:Object = null)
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
         GuildChallengeScene(param1).btn_updateFightInfo.addEventListener(MouseEvent.CLICK,this.updateFightHandler);
      }
      
      private function leaveSceneHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_GUILDSERVICEWAR_LEAVE);
      }
      
      private function showHandler(param1:Object) : void
      {
         this.curID = int(param1);
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_GUILDSERVICEWAR_ENTER);
      }
      
      private function updateFightHandler(param1:MouseEvent) : void
      {
         var _loc2_:ServiceWarUpdateFightInfoProxy = facade.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
         var _loc3_:int = int(_loc2_.guildWarDistanceFromStartTime()[1]);
         var _loc4_:Array = _loc2_.guildWarCurTimeCanUpdateFightInfo(_loc3_);
         if(_loc4_[0] == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("ServiceChallenge.27"),_loc3_ / 60),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc4_[0] == -1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("guildService.37"),_loc4_[1] / 60),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc5_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         openModule(ModuleName.MODULE_GUILD_BATTLE_MEMEBER,true,_loc5_.canBuyWinTimes(),true,true);
      }
      
      private function showMyFightInfoHandler(param1:MouseEvent) : void
      {
         if(!MainData.getInstance().guildChallengeData.isSigned)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildService.33"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         openModule(ModuleName.MODULE_CHALLENGERANKGAINS,true,_loc2_.getGuildsFightInfo(),false,true);
      }
      
      private function showSupportInfoHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETHISTORYCHEERINFO);
      }
      
      private function openBattleRuleHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_CHALLENGEGUILD,true,null,false,true);
      }
      
      private function startPKHandler(param1:Event) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc2_:String = GuildChallengeState.getPromoteProcessState(this.curID);
         var _loc3_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         if(int(_loc2_) == 1)
         {
            _loc4_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            _loc5_ = int(MainData.getInstance().guildChallengeData.showID);
            GuildChallengeScene(viewComponent).challengeBattle.txt_state.htmlText = "<b>" + _loc4_ + "</b>";
            GuildChallengeScene(viewComponent).challengeBattle.txt_state.visible = true;
            GuildChallengeScene(viewComponent).setData(this.curID.toString(),_loc4_,_loc5_.toString());
         }
         else
         {
            GuildChallengeScene(viewComponent).challengeBattle.txt_state.visible = false;
         }
         GuildChallengeBattleInfo(viewComponent.challengeBattle).updateBoxStateByRank(int(_loc2_),false,true);
      }
      
      private function overPKHandler(param1:Event) : void
      {
         var _loc2_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         var _loc3_:Object = _loc2_.getFightResult();
         var _loc4_:String = GuildChallengeState.getPromoteProcessState(this.curID);
         var _loc5_:Boolean = !_loc2_.checkTimeInStartPK();
         (_loc5_) && GuildChallengeBattleInfo(viewComponent.challengeBattle).updateBoxStateByRank(int(_loc4_),_loc5_,true);
         this.updateSenceState();
      }
      
      private function openModuleHandler(param1:MouseEvent) : void
      {
         if(param1.target.name == ModuleName.module_PetSceneSprite)
         {
            this.openModuleName = param1.target.name;
            sendNotification(NoticeConst.CS_GUILDSERVICEWAR_LEAVE);
         }
         else
         {
            openModule(param1.target.name);
         }
      }
      
      private function seeFinalBattleHandler(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         if(_loc2_.getCurRank() == 1 || _loc2_.getCurRank() == 2 && _loc2_.checkTimeInCurRankStartPK(2))
         {
            _loc3_ = _loc2_.getGuildFightInfoByIndex(0,2,16);
            this.fightInfo_guild1 = _loc3_[0];
            this.fightInfo_guild2 = _loc3_[1];
            if(!this.fightInfo_guild1 || this.fightInfo_guild1.guild_id == 0 || !this.fightInfo_guild2 || this.fightInfo_guild2.guild_id == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETREPLAYS,{
               "guild1":this.fightInfo_guild1.guild_id,
               "server1":this.fightInfo_guild1.guild_server_id,
               "show_server1":this.fightInfo_guild1.server_id,
               "guild2":this.fightInfo_guild2.guild_id,
               "server2":this.fightInfo_guild2.guild_server_id,
               "show_server2":this.fightInfo_guild2.server_id
            });
         }
      }
      
      private function seeFightInfoHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:int = int(param1.data.split("_")[1]);
         var _loc4_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         var _loc5_:Array = _loc4_.getGuildFightInfoByIndex(_loc2_,_loc3_ * 2,16 / _loc3_);
         this.fightInfo_guild1 = _loc5_[0];
         this.fightInfo_guild2 = _loc5_[1];
         if(!this.fightInfo_guild1 || this.fightInfo_guild1.guild_id == 0 || !this.fightInfo_guild2 || this.fightInfo_guild2.guild_id == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETREPLAYS,{
            "guild1":this.fightInfo_guild1.guild_id,
            "server1":this.fightInfo_guild1.guild_server_id,
            "show_server1":this.fightInfo_guild1.server_id,
            "guild2":this.fightInfo_guild2.guild_id,
            "server2":this.fightInfo_guild2.guild_server_id,
            "show_server2":this.fightInfo_guild2.server_id
         });
      }
      
      private function cheerUserHandler(param1:DataEvent) : void
      {
         var index:int;
         var guilds:Array;
         var guild1:GuildFightInfo;
         var guild2:GuildFightInfo;
         var cheerInfo:Array;
         var proxy:GuildChallengeProxy = null;
         var rank:int = 0;
         var cheerWin:CheerGuildsWin = null;
         var event:DataEvent = param1;
         event.stopImmediatePropagation();
         proxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         if(!proxy.checkTimeBeforeAtStopCheerTime())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         rank = int(event.data.split("_")[1]);
         index = int(event.data.split("_")[0]);
         guilds = proxy.getGuildFightInfoByIndex(index,rank * 2,16 / rank);
         guild1 = guilds[0];
         guild2 = guilds[1];
         if(!guild1 || guild1.guild_id == 0 || !guild2 || guild2.guild_id == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         cheerWin = new CheerGuildsWin();
         cheerInfo = proxy.getCheerID(rank);
         cheerWin.setData(guild1,guild2,proxy.getCheerNeedBelly(),cheerInfo[0],cheerInfo[1],rank * 2,proxy.getCheerPrizeID(),proxy.getSelfGuildFightInfo() == null);
         cheerWin.addEventListener(DataEvent.DATA,function confirmCheerHandler(param1:BaseEvent):void
         {
            if(!proxy.checkState(rank))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(!proxy.checkTimeBeforeAtStopCheerTime())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().userData.belly_num < proxy.getCheerNeedBelly())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            cheerWin.btn_cheer.enabled = false;
            sendNotification(NoticeConst.CS_GUILDSERVICEWAR_CHEER,{
               "guildID":int(param1.data.guildID),
               "server_id":param1.data.server_id
            });
         });
         PopUpCenter.addPopUp(CheerGuildsWin.NAME,cheerWin,true,true);
      }
      
      private function updateSenceState() : void
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc1_:String = GuildChallengeState.getPromoteProcessState(this.curID);
         var _loc2_:String = "";
         var _loc3_:String = "";
         var _loc4_:GuildChallengeProxy = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         var _loc5_:Boolean = _loc4_.getFightResult().info_1.length > 0;
         if(_loc1_ == GuildChallengeState.STATE_PROMOTION_OVER || _loc5_)
         {
            _loc3_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            GuildChallengeScene(viewComponent).pro_battle.visible = false;
            GuildChallengeScene(viewComponent).btn_updateFightInfo.visible = false;
         }
         else
         {
            _loc7_ = _loc4_.getStartTimeByRank(int(_loc1_));
            if(_loc1_ == GuildChallengeState.STATE_1)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.8");
            }
            else if(_loc1_ == GuildChallengeState.STATE_2)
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
         var _loc6_:int = int(MainData.getInstance().guildChallengeData.showID);
         GuildChallengeScene(viewComponent).setData(this.curID.toString(),_loc3_,_loc6_.toString());
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILDSERVICEWAR_ENTER,NoticeConst.SC_GUILDSERVICEWAR_LEAVE,NoticeConst.SC_GUILDSERVICEWAR_GETFIGHTRSULT,NoticeConst.SC_GUILDSERVICEWAR_CHEER,NoticeConst.SC_GUILDSERVICEWAR_SENDFIGHTRSULT,NoticeConst.SC_GUILDSERVICEWAR_GETREPLAYS,NoticeConst.SC_GUILDSERVICEWAR_GETRECORD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:GuildChallengeProxy = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:CheerGuildsWin = null;
         var _loc7_:GuildsFightVSInfoWin = null;
         _loc2_ = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILDSERVICEWAR_ENTER:
               sendNotification(NoticeConst.CS_GUILDSERVICEWAR_GETFIGHTRSULT);
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_LEAVE:
               GameScene.closeScene(GameScene.SERVICE_GUILDWAR);
               if(this.openModuleName != "")
               {
                  GameScene.enterScene(GameScene.PETFARM);
                  this.openModuleName = "";
               }
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_GETFIGHTRSULT:
               this.updateSenceState();
               _loc4_ = int(MainData.getInstance().userData.guild_id);
               _loc2_ = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
               _loc5_ = _loc2_.getFightResult();
               GuildChallengeScene(viewComponent).challengeBattle.setData(_loc5_,_loc2_.getCurRank());
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_CHEER:
               _loc6_ = PopUpCenter.getWinByName(CheerGuildsWin.NAME) as CheerGuildsWin;
               _loc6_.updateCheerInfo(_loc3_);
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_SENDFIGHTRSULT:
               GuildChallengeScene(viewComponent).challengeBattle.setStateData(_loc3_ as GuildFightInfo);
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_GETREPLAYS:
               _loc7_ = new GuildsFightVSInfoWin();
               PopUpCenter.addPopUp(GuildsFightVSInfoWin.NAME,_loc7_,true,true,_loc3_[0]);
               _loc7_.setBaseInfo(_loc3_[1].guild1,_loc3_[1].guild2);
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_GETRECORD:
               if(param1.getBody())
               {
                  return;
               }
               GuildsFightVSInfoWin(PopUpCenter.getWinByName(GuildsFightVSInfoWin.NAME)).updateInfo();
         }
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_GUILDSERVICEWAR_CHEER,NoticeConst.CS_GUILDSERVICEWAR_LEAVE,NoticeConst.CS_GUILDSERVICEWAR_ENTER,NoticeConst.CS_GUILDSERVICEWAR_GETFIGHTRSULT,NoticeConst.CS_GUILDSERVICEWAR_GETHISTORYCHEERINFO,NoticeConst.CS_GUILDSERVICEWAR_GETREPLAYS,NoticeConst.CS_GUILDSERVICEWAR_GETRECORD);
         GuildChallengeProxy(facade.retrieveProxy(GuildChallengeProxy.NAME)).dispose();
         facade.removeProxy(GuildChallengeProxy.NAME);
         this.fightInfo_guild1 = null;
         this.fightInfo_guild2 = null;
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(GuildChallengeCommand,NoticeConst.CS_GUILDSERVICEWAR_CHEER,NoticeConst.CS_GUILDSERVICEWAR_LEAVE,NoticeConst.CS_GUILDSERVICEWAR_ENTER,NoticeConst.CS_GUILDSERVICEWAR_GETFIGHTRSULT,NoticeConst.CS_GUILDSERVICEWAR_GETHISTORYCHEERINFO,NoticeConst.CS_GUILDSERVICEWAR_GETREPLAYS,NoticeConst.CS_GUILDSERVICEWAR_GETRECORD);
         facade.registerProxy(new GuildChallengeProxy());
      }
   }
}

