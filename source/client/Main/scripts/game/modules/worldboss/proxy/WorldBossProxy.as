package game.modules.worldboss.proxy
{
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.modules.battle.BattleConst;
   import game.modules.town.MapId;
   import game.modules.worldboss.data.BossInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class WorldBossProxy extends Proxy
   {
      
      public static const NAME:String = "WorldBossProxy";
      
      public function WorldBossProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_ATTACK,this.return_RE_BOSS_ATTACK);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_INSPIRE,this.return_RE_BOSS_INSPIRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_INSPIREBYGOLD,this.return_RE_BOSS_INSPIREBYGOLD);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_REVIVE,this.return_RE_BOSS_REVIVE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_SUBCDTIME,this.return_RE_BOSS_SUBCDTIME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BOSS_UPDATE,this.bossUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BOSS_UPDATEUSERCOUNT,this.updateUserCount);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BOSS_OVERBOSS,this.bossOver);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_CANENTER + "check",this.bossCheck);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_CANENTER + "checkenter",this.bossCheckEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BOSS_KILL,this.bossKillHandler);
      }
      
      private function bossKillHandler(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_BOSS_KILL);
      }
      
      private function bossCheckEnter(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_BOSS_CANTERCHECK,[param1.data,param1.callbackParames[0]]);
      }
      
      private function bossCheck(param1:SocketDataEvent) : void
      {
         if(param1.data != true)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.136")});
            if(GameScene.layer1SceneId == -1)
            {
               sendNotification(NoticeConst.ENTER_TOWN);
            }
            return;
         }
         sendNotification(NoticeConst.ENTER_WORLDBOSS_NOW,param1.callbackParames[0]);
      }
      
      private function bossOver(param1:SocketDataEvent) : void
      {
         BossInfo.ins().hp = 0;
         if(Boolean(param1.data["is_expired"]))
         {
            sendNotification(NoticeConst.CS_BOSS_LEAVEBOSS);
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_WorldBossReward,0,param1.data,true,true));
         }
      }
      
      private function updateUserCount(param1:SocketDataEvent) : void
      {
         BossInfo.ins().user_count = int(param1.data[0]);
         sendNotification(NoticeConst.SC_BOSS_UPDATEUSERCOUNT);
      }
      
      public function checkCanBoss(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_CANENTER,new SocketCallback(NetConst.RE_BOSS_CANENTER + "check",[param1]),param1);
      }
      
      public function canEnterCheckBoss(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_CANENTER,new SocketCallback(NetConst.RE_BOSS_CANENTER + "checkenter",[param1]),param1);
      }
      
      public function callbossOver() : void
      {
         if(BattleConst.isBattle)
         {
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_OVER,new SocketCallback(NetConst.SC_BOSS_OVERBOSS));
      }
      
      public function backCallBossOver() : void
      {
         var _loc1_:Number = BossInfo.ins().hp;
         var _loc2_:Activity = ActivityManager.getActivityByID(BossInfo.getBossXml(BossInfo.ins().bossId).@activityId);
         var _loc3_:Number = _loc2_.surplusTime();
         if(_loc1_ > 0 && _loc3_ > 0)
         {
            return;
         }
         this.callbossOver();
      }
      
      private function checkBossDead() : void
      {
         if(BossInfo.ins().hp <= 0)
         {
            this.callbossOver();
         }
      }
      
      private function bossUpdate(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = param1.data;
         BossInfo.ins().attack_list = [];
         for each(_loc3_ in _loc2_["attack_list"])
         {
            BossInfo.ins().attack_list.push(_loc3_);
         }
         BossInfo.ins().attack_group = _loc2_["attack_group"];
         BossInfo.ins().hp = _loc2_["hp"];
         this.sendNotification(NoticeConst.SC_WORLDBOSS_UPDATE);
         this.sendNotification(NoticeConst.SC_BOSS_CHANGEHP);
         this.checkBossDead();
      }
      
      private function startAttack(param1:String) : void
      {
         var _loc2_:BattleModuleParams = null;
         if(!MapId.isAutoAttackBoss)
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1;
            if(MainData.getInstance().groupData.roleModle.level >= 50)
            {
               _loc2_.isChallenged = true;
            }
            sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
         }
         if(BossInfo.ins().hp > 0)
         {
            sendNotification(NoticeConst.BOSS_ATTACKSUCCESS);
         }
      }
      
      private function return_RE_BOSS_SUBCDTIME(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_ != true)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.137")});
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(BossInfo.getInspireXml().@clearCdGold);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("Gl.138"),BossInfo.getInspireXml().@clearCDTime)});
         BossInfo.ins().clearCd();
         sendNotification(NoticeConst.SC_BOSS_SUBCDTIME);
      }
      
      private function return_RE_BOSS_ATTACK(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         _loc2_ = param1.data;
         if(!Boolean(_loc2_["success"]))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.139")});
            return;
         }
         BossInfo.ins().attack_list.length = 0;
         for each(_loc3_ in _loc2_["attack_list"])
         {
            BossInfo.ins().attack_list.push(_loc3_);
         }
         BossInfo.ins().attack_group = _loc2_["attack_group"];
         BossInfo.ins().hp = _loc2_["hp"];
         BossInfo.ins().myAttackHp = _loc2_["attack_hp"];
         _loc4_ = int(_loc2_["belly"]) - MainData.getInstance().userData.belly_num;
         _loc5_ = int(_loc2_["prestige"]) - MainData.getInstance().userData.prestige_num;
         _loc6_ = int(_loc2_["experience"]) - MainData.getInstance().userData.experience_num;
         MainData.getInstance().userData.belly_num = Number(_loc2_["belly"]);
         MainData.getInstance().userData.prestige_num = int(_loc2_["prestige"]);
         MainData.getInstance().userData.experience_num = int(_loc2_["experience"]);
         BossInfo.ins().last_attack_time = _loc2_.last_attack_time;
         BossInfo.ins().flags = false;
         this.sendNotification(NoticeConst.SC_BOSS_CHANGEHP);
         this.sendNotification(NoticeConst.SC_WORLDBOSS_UPDATE);
         this.sendNotification(NoticeConst.SC_BOSS_SUBCDTIME);
         this.showMsg(_loc5_,_loc6_);
         this.startAttack(_loc2_["fight_ret"]);
         this.checkBossDead();
      }
      
      private function showMsg(param1:Number, param2:Number) : void
      {
         var _loc3_:String = StringUtil.substitute(Globalization.getString("Gl.140"),param1,param2);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc3_,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      private function return_RE_BOSS_INSPIRE(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(!_loc2_["inspire_success"])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.141"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.142"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            BossInfo.ins().inspire = BossInfo.ins().inspire + 1;
            sendNotification(NoticeConst.SC_BOSS_INSPIRE);
         }
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - MainData.getInstance().groupData.roleModle.level * BossInfo.getInspireXml().@inspireExp;
      }
      
      private function return_RE_BOSS_INSPIREBYGOLD(param1:SocketDataEvent) : void
      {
         if(param1.data != true)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.141"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.142"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            BossInfo.ins().inspire = BossInfo.ins().inspire + 1;
            sendNotification(NoticeConst.SC_BOSS_INSPIRE);
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(BossInfo.getInspireXml().@inspireGold);
      }
      
      private function return_RE_BOSS_REVIVE(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:Object = param1.data;
         if(_loc2_["success"] != true)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.143")});
            return;
         }
         BossInfo.ins().attack_list.length = 0;
         for each(_loc3_ in _loc2_["attack_list"])
         {
            BossInfo.ins().attack_list.push(_loc3_);
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - BossInfo.getReviveGold();
         BossInfo.ins().attack_group = _loc2_["attack_group"];
         BossInfo.ins().hp = _loc2_.hp;
         BossInfo.ins().myAttackHp = _loc2_.attack_hp;
         BossInfo.ins().revive = BossInfo.ins().revive + 1;
         _loc4_ = _loc2_.fight_ret;
         _loc5_ = int(_loc2_["belly"]) - MainData.getInstance().userData.belly_num;
         _loc6_ = int(_loc2_["prestige"]) - MainData.getInstance().userData.prestige_num;
         _loc7_ = int(_loc2_["experience"]) - MainData.getInstance().userData.experience_num;
         this.showMsg(_loc6_,_loc7_);
         MainData.getInstance().userData.belly_num = Number(_loc2_["belly"]);
         MainData.getInstance().userData.prestige_num = int(_loc2_["prestige"]);
         MainData.getInstance().userData.experience_num = int(_loc2_["experience"]);
         BossInfo.ins().last_attack_time = _loc2_.last_attack_time;
         BossInfo.ins().flags = false;
         this.sendNotification(NoticeConst.SC_BOSS_CHANGEHP);
         this.sendNotification(NoticeConst.SC_WORLDBOSS_UPDATE);
         this.sendNotification(NoticeConst.SC_BOSS_SUBCDTIME);
         this.startAttack(_loc2_["fight_ret"]);
         this.checkBossDead();
      }
      
      public function hitBoss() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_ATTACK,new SocketCallback(NetConst.RE_BOSS_ATTACK),BossInfo.ins().bossId);
      }
      
      public function enterBossCopy(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_ENTERBOSSCOPY,new SocketCallback(NetConst.RE_BOSS_ENTERBOSSCOPY),param1);
      }
      
      public function inspire() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_INSPIRE,new SocketCallback(NetConst.RE_BOSS_INSPIRE));
      }
      
      public function inspireByGold() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_INSPIREBYGOLD,new SocketCallback(NetConst.RE_BOSS_INSPIREBYGOLD));
      }
      
      public function revive() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_REVIVE,new SocketCallback(NetConst.RE_BOSS_REVIVE),BossInfo.ins().bossId);
      }
      
      public function subCdTime() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_SUBCDTIME,new SocketCallback(NetConst.RE_BOSS_SUBCDTIME),BossInfo.ins().bossId);
      }
      
      public function isUseFormation(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USE_LINEUP,this.useLineUpBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USE_LINEUP,new SocketCallback(NetConst.RE_USE_LINEUP,[param1]),BossInfo.ins().bossId,param1);
      }
      
      private function useLineUpBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.error != "ok")
         {
            throw new Error("change Boss LineUp Result error !");
         }
         sendNotification(NoticeConst.USE_LINEUP_SUC,_loc2_);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("saveBossLineUp.2"),
            "textFormat":TextFormatLib.format_0x00FF00_16px_bold,
            "runTime":2
         });
      }
   }
}

