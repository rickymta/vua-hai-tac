package activity.proxy
{
   import activity.manager.ActivityXmlManager;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class ActivityStrideBattleProxy extends Proxy
   {
      
      public static const NAME:String = "activity.proxy.ActivityStrideBattleProxy";
      
      private var _boatIsApply:Boolean;
      
      private var _boatServerId:int;
      
      private var _pirateArenaIsApply:Boolean;
      
      private var _pirateArenaServerId:int;
      
      public function ActivityStrideBattleProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      private function addPrize(param1:int, param2:Object) : void
      {
         var prizeXml:XML = null;
         var lv:int = 0;
         var rewardStr:String = null;
         var getItemArr:Array = null;
         var itemStr:String = null;
         var key:* = undefined;
         var tempId:int = 0;
         var num:int = 0;
         var itemColorName:String = null;
         var item:Item = null;
         var prizeId:int = param1;
         var bagInfo:Object = param2;
         prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
         lv = int(MainData.getInstance().groupData.roleModle.level);
         rewardStr = Globalization.getString("equipment.11");
         if(int(prizeXml.@reward_belly) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.5"),lv * int(prizeXml.@reward_belly)) + "\n";
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + lv * int(prizeXml.@reward_belly);
         }
         if(int(prizeXml.@reward_experience) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.6"),lv * int(prizeXml.@reward_experience)) + "\n";
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + lv * int(prizeXml.@reward_experience);
         }
         if(int(prizeXml.@reward_gold) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.7"),int(prizeXml.@reward_gold)) + "\n";
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(prizeXml.@reward_gold);
         }
         if(int(prizeXml.@reward_prestige) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.11"),int(prizeXml.@reward_prestige)) + "\n";
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(prizeXml.@reward_prestige);
         }
         if(int(prizeXml.@reward_execution) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("sign.8"),int(prizeXml.@reward_execution)) + "\n";
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(prizeXml.@reward_execution);
         }
         if(int(prizeXml.@reward_soul) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("activity.64"),int(prizeXml.@reward_soul)) + "\n";
            MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul + int(prizeXml.@reward_soul);
         }
         if(int(prizeXml.@reward_honour) != 0)
         {
            rewardStr += StringUtil.substitute(Globalization.getString("activity.65"),int(prizeXml.@reward_honour)) + "\n";
         }
         if(prizeXml.@reward_items != "")
         {
            getItemArr = prizeXml.@reward_items.split(",");
            for each(itemStr in getItemArr)
            {
               tempId = int(itemStr.split("|")[0]);
               num = int(itemStr.split("|")[1]);
               itemColorName = MessageReceive.getItemColorName(tempId);
               rewardStr += StringUtil.substitute(Globalization.getString("ServiceChallenge.80"),itemColorName,num) + "\n";
            }
            ;
            for(key in bagInfo)
            {
               item = ItemFactory.creatItem(bagInfo[key]);
               MainData.getInstance().bagData.getBagByGridIndex(key).addGrid(key,item);
            }
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":rewardStr,
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      public function applyStride() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICECHALLENGE_APPLY,this.applyResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICECHALLENGE_APPLY,new SocketCallback(NetConst.RE_SERVICECHALLENGE_APPLY));
      }
      
      private function applyResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Number = NaN;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICECHALLENGE_APPLY,this.applyResult);
         if(param1.data == "ok")
         {
            _loc2_ = Number(TimeManager.getInstance().getTime());
            MainData.getInstance().serviceChallengeData.sign_time = _loc2_;
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_APPLY);
            sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,false);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.188"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.97"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getStridePrize(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICECHALLENGE_PRIZE,this.getStridePrizeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICECHALLENGE_PRIZE,new SocketCallback(NetConst.RE_SERVICECHALLENGE_PRIZE,[param1]),param1);
      }
      
      public function getGuildBattlePrize(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_GETPRIZE,this.getGuildPrizeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDCHALLENGE_GETPRIZE,new SocketCallback(NetConst.RE_GUILDCHALLENGE_GETPRIZE,[param1]),param1);
      }
      
      private function getStridePrizeResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICECHALLENGE_PRIZE,this.getStridePrizeResult);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc4_:Object = ActivityXmlManager.getGroupPrizeInfoById(_loc3_,_loc2_);
         if(param1.data != "err")
         {
            if(_loc4_.isHasPrize)
            {
               MainData.getInstance().serviceChallengeData.is_get_group_prize = true;
            }
            else
            {
               MainData.getInstance().serviceChallengeData.is_get_world_prize = true;
            }
            this.addPrize(_loc2_,param1.data);
            sendNotification(NoticeConst.SC_GET_SERVICECHALLENGE_PRIZE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function getGuildPrizeResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_GETPRIZE,this.getGuildPrizeResult);
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data != "err")
         {
            MainData.getInstance().guildChallengeData.is_get_world_prize = true;
            this.addPrize(_loc2_,param1.data);
            sendNotification(NoticeConst.SC_GUILDCHALLENGE_GETPRIZE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function applyGuildStride() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_APPLY,this.guildApplyResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDCHALLENGE_APPLY,new SocketCallback(NetConst.RE_GUILDCHALLENGE_APPLY));
      }
      
      private function guildApplyResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:ActivityGuildProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDCHALLENGE_APPLY,this.guildApplyResult);
         if(param1.data == "ok")
         {
            _loc2_ = Number(TimeManager.getInstance().getTime());
            MainData.getInstance().guildChallengeData.sign_time = _loc2_;
            _loc3_ = facade.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
            if(_loc3_.isPresent)
            {
               MainData.getInstance().guildChallengeData.is_player = 1;
            }
            sendNotification(NoticeConst.SC_GUILDCHALLENGE_APPLY);
            sendNotification(NoticeConst.SHOW_ACTIVITY_EFFECT,false);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.188"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.97"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function dismissTeam() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CHALLENGE_EXIT,this.dismissResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CHALLENGE_EXIT,new SocketCallback(NetConst.RE_TEAM_CHALLENGE_EXIT));
      }
      
      private function dismissResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_CHALLENGE_EXIT,this.dismissResult);
         if(param1.data == "ok")
         {
            MainData.getInstance().teamChallengeData.isJoin = false;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ActiTeamChallenge.10"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_TEAM_CHALLENGE_DISMISS);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ActiTeamChallenge.9"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getBoatApplyInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOAT_CHALLENGE_APPLYINFO,this.boatApplyInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOAT_CHALLENGE_APPLYINFO,new SocketCallback(NetConst.RE_BOAT_CHALLENGE_APPLYINFO));
      }
      
      private function boatApplyInfoResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOAT_CHALLENGE_APPLYINFO,this.boatApplyInfoResult);
         if(param1.data != "err")
         {
            this._boatIsApply = Boolean(param1.data.is_sign);
            this._boatServerId = int(param1.data.teamid);
            ModuleData.crossServerShipFightGold = int(param1.data.gold);
            sendNotification(NoticeConst.SC_BOAT_CHALLENGE_ISAPPLY);
         }
      }
      
      public function get boatIsApply() : Boolean
      {
         return this._boatIsApply;
      }
      
      public function get boatServerId() : int
      {
         return this._boatServerId;
      }
      
      public function boatChallengeApply() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOAT_CHALLENGE_APPLY,this.boatApplyResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOAT_CHALLENGE_APPLY,new SocketCallback(NetConst.RE_BOAT_CHALLENGE_APPLY));
      }
      
      private function boatApplyResult(param1:SocketDataEvent) : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOAT_CHALLENGE_APPLY,this.boatApplyResult);
         if(param1.data.success)
         {
            this._boatIsApply = true;
            _loc2_ = XmlManager.getXml("worldBoatWar").children()[0];
            _loc3_ = int(String(_loc2_.@signReward).split("|")[0]);
            _loc4_ = int(String(_loc2_.@signReward).split("|")[1]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("boatChallenge.3"),_loc3_,_loc4_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_BOAT_CHALLENGE_APPLY);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.97"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getPirateArenaApplyInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PIRATE_ARENA_APPLYINFO,this.pirateArenaApplyInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PIRATE_ARENA_APPLYINFO,new SocketCallback(NetConst.RE_PIRATE_ARENA_APPLYINFO));
      }
      
      private function pirateArenaApplyInfoResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Date = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PIRATE_ARENA_APPLYINFO,this.pirateArenaApplyInfoResult);
         if(param1.data != "err")
         {
            this._pirateArenaIsApply = Boolean(param1.data.is_sign);
            this._pirateArenaServerId = int(param1.data.teamid);
            _loc2_ = TimeManager.setTimezoneOffset(param1.data.cdTime * 1000);
            sendNotification(NoticeConst.SC_PIRATE_ARENA_ISAPPLY);
         }
      }
      
      public function pirateArenaApply() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PIRATE_ARENA_APPLY,this.pirateArenaApplyResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PIRATE_ARENA_APPLY,new SocketCallback(NetConst.RE_PIRATE_ARENA_APPLY));
      }
      
      private function pirateArenaApplyResult(param1:SocketDataEvent) : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PIRATE_ARENA_APPLY,this.pirateArenaApplyResult);
         if(param1.data.success)
         {
            this._pirateArenaIsApply = true;
            _loc2_ = XmlManager.getXml("arena").children()[0];
            _loc3_ = int(String(_loc2_.@signReward).split("|")[0]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("pirateArena.11"),_loc3_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_PIRATE_ARENA_APPLY);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.97"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function pirateArenaUpdateFightInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PIRATE_ARENA_UPDATE_FIGHT_INFO,this.pirateArenaUpdateResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PIRATE_ARENA_UPDATE_FIGHT_INFO,new SocketCallback(NetConst.RE_PIRATE_ARENA_UPDATE_FIGHT_INFO));
      }
      
      private function pirateArenaUpdateResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PIRATE_ARENA_UPDATE_FIGHT_INFO,this.pirateArenaUpdateResult);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.14"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function get pirateArenaIsApply() : Boolean
      {
         return this._pirateArenaIsApply;
      }
      
      public function get pirateArenaServerId() : int
      {
         return this._pirateArenaServerId;
      }
      
      public function getStrongWorld() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GETINFO,this.reStrongWorldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GETINFO,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GETINFO));
      }
      
      private function reStrongWorldHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GETINFO,this.reStrongWorldHandler);
         if(param1.data.success)
         {
            GameScene.enterScene(GameScene.EXPEDITIONWORD,param1.data);
         }
         else
         {
            openModule(ModuleName.EXPEDITIONWORDWINDOW,true,param1.data);
         }
      }
      
      public function hasSavedStrongWorld() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_STRONGWORLD_HASSAVED,this.reHasSavedHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_STRONGWORLD_HASSAVED,new SocketCallback(NetConst.RE_STRONGWORLD_HASSAVED));
      }
      
      private function reHasSavedHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_STRONGWORLD_HASSAVED,this.reHasSavedHandler);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_STRONG_HAS_SAVED,param1.data);
         }
      }
      
      public function saveStrongFormation() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_STRONGWORLD_SAVEFORMATION,this.reSaveStrongFormation);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_STRONGWORLD_SAVEFORMATION,new SocketCallback(NetConst.RE_STRONGWORLD_SAVEFORMATION));
      }
      
      private function reSaveStrongFormation(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_STRONGWORLD_SAVEFORMATION,this.reSaveStrongFormation);
         if(param1.data)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"阵型保存成功！",
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            this.hasSavedStrongWorld();
         }
      }
      
      public function getStrongWorldRank() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_STRONG_WORLD_RANK,this.regetStrongWorldRankHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_STRONG_WORLD_RANK,new SocketCallback(NetConst.RE_GET_STRONG_WORLD_RANK));
      }
      
      private function regetStrongWorldRankHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_STRONG_WORLD_RANK,this.regetStrongWorldRankHandler);
         if(param1.data)
         {
            MainData.getInstance().userData.strongWorldFightRank = int(param1.data.rank);
         }
      }
   }
}

