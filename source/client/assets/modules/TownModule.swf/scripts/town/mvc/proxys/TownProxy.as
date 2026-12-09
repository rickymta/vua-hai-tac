package town.mvc.proxys
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.GlobalDataManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.modules.battle.BattleConst;
   import game.modules.guildClub.FeastUtil;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.modules.task.enum.NpcConst;
   import game.modules.town.MapId;
   import game.modules.town.proxys.TownMapProxy;
   import game.modules.worldboss.data.BossInfo;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.utils.GeneralUtil;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import townManager.GuildDefendData;
   import townManager.TownMonsterManager;
   import train.com.extra.SceneTools;
   import train.map.astarHelp.Node;
   import train.map.npc.NpcRole;
   import util.Globalization;
   import util.NameTools;
   import util.time.TimeManager;
   
   public class TownProxy extends Proxy
   {
      
      public static var NAME:String = "Module_Proxy_TownProxy";
      
      public static var moveLock:Boolean = false;
      
      private const fightingImg:int = 200;
      
      private var _randomBossCoolingTime:Number = 0;
      
      private var randomBossCoolingTimerId:uint = 0;
      
      private var randomBossAutoClearTime:Boolean = false;
      
      private var beginFlowersInSenceTimer:uint;
      
      private var beginFlowerOneTimeTimer:uint;
      
      private var beginFlowerOneTimeIntervalTimer:uint;
      
      private var _myPet:PlayerInfo;
      
      public function TownProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_MOVE,this.userMoveHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_DELPLAYER,this.delPlayer);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_ADDPLAYER,this.addPlayer);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_ADD_TOWN_TEAM_FIGHT_TELEPORT,this.addTownTeamFightTeleport);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TRANSPORT,this.townTransport);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_LEAVE,this.reTownLeaveHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_MOVE,this.reTownMoveHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_ENTERTOWN,this.reUserEnterTownHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_PETMOVE,this.reTownPetMoveHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_LEAVE_ENTER,this.reTownLeaveForEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_ENTERCLUB,this.reEnterClub);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_UPDATE,this.townUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOSS_ENTERBOSSCOPY,this.returnEnterBoss);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_BOSS_ATTACK,this.reTownTeamBossAttack);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOX_OPEN,this.onTownTeamBoxOpen);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_ENTER_ROOM,this.onTownTeamEnterRoom);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOSS_MODIFYOBJ,this.onTownTeamModifyObj);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOSS_MODIFYUSER,this.onTownTeamModifyUser);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOSS_BATTLERESULT,this.onTownTeamBattleResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_LEAVE_ROOM,this.townTeamEnterRoomFromTeleportStep2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RANDOM_BOSS_INIT,this.onBossInit);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_RANDOM_BOSS_UPDATE,this.onBossUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_RANDOM_BOSS_NOTIFY_ADD,this.onBossNotifyAdd);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_RANDOM_BOSS_NOTIFY_DELETE,this.onBossNotifyDelete);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RANDOM_BOSS_ATTACK,this.onBossAttack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RANDOM_BOSS_CLEAR_CD,this.onBossClearCd);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_ENTER_PIRATE_ARENA,this.onEnterPirateArenaResult);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_PIRATE_ARENA_PLAYER_ATTACK,this.piratePlayerAttackBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_PIRATE_ARENA_CLEAR_CD,this.piratePlayerClearCdBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_PIRATE_ARENA_SEND_BATTLE,this.recivePirateBattleInfo);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.RE_PIRATE_ARENA_SEND_INSPIRE,this.pirateInspirekBack);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.SC_TOWN_MOVE,this.userMoveHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.SC_TOWN_DELPLAYER,this.delPlayer);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).regCallback(NetConst.SC_TOWN_ADDPLAYER,this.addPlayer);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_INIT,this.onGuildDefendInitBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_ATTACK,this.onGuildDefendAttackBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_ADD_BOSS,this.onGuildDefendBossAdd);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_UPDATE_BOSS,this.onGuildDefendBossUpdate);
      }
      
      private function onBossClearCd(param1:SocketDataEvent) : void
      {
         if(!param1.data)
         {
            return;
         }
         if(!param1.data.issuccess)
         {
            return;
         }
         var _loc2_:XML = XmlManager.randomboss.elements()[0];
         var _loc3_:int = int(_loc2_.@basicgoldcost);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data.costgold);
         this._randomBossCoolingTime = 0;
         this.endShowCooling();
         facade.sendNotification(NoticeConst.RANDOM_BOSS_UPDATE_COOLING,{
            "ifShow":false,
            "time":0
         });
      }
      
      private function onBossNotifyDelete(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.RANDOM_BOSS_DELETE_ALL);
      }
      
      private function onBossNotifyAdd(param1:SocketDataEvent) : void
      {
         this.requestInitRandomBoss(true);
      }
      
      private function onBossInit(param1:SocketDataEvent) : void
      {
         if(!param1.data.istownok)
         {
            return;
         }
         var _loc2_:int = Math.max(0,int(param1.data.coolcd));
         if(_loc2_ == 0)
         {
            this._randomBossCoolingTime = 0;
            this.endShowCooling();
         }
         else
         {
            this._randomBossCoolingTime = TimeManager.getInstance().getTime() + _loc2_ * 1000;
            this.startShowCooling();
         }
         this.onBossAdd(param1);
      }
      
      private function onBossAttack(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:Item = null;
         if(param1.data.isdead)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("randomBoss.3"),
               "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
            });
            return;
         }
         var _loc2_:Object = param1.data.baginfo;
         if(_loc2_)
         {
            for(_loc3_ in _loc2_)
            {
               _loc4_ = _loc2_[_loc3_];
               _loc5_ = ItemFactory.creatItem(_loc4_);
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(_loc3_,_loc5_);
               }
            }
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + (param1.data.hasOwnProperty("gold") ? int(param1.data.gold) : 0);
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + (param1.data.hasOwnProperty("belly") ? int(param1.data.belly) : 0);
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + (param1.data.hasOwnProperty("experience") ? int(param1.data.experience) : 0);
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + (param1.data.hasOwnProperty("prestige") ? int(param1.data.prestige) : 0);
         this._randomBossCoolingTime = TimeManager.getInstance().getTime() + param1.data.coolcd * 1000;
         this.startShowCooling();
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.data.brid));
      }
      
      private function requestInitRandomBoss(param1:Boolean = false) : void
      {
         var _loc2_:XML = XmlManager.randomboss.elements()[0];
         var _loc3_:Date = GeneralUtil.parseDate(_loc2_.@starttime.toString());
         var _loc4_:Date = GeneralUtil.parseDate(_loc2_.@endtime.toString());
         var _loc5_:Date = new Date();
         _loc5_.setTime(TimeManager.getInstance().getTime());
         GeneralUtil.parseTime(_loc5_,_loc2_.@daystarttime.toString());
         var _loc6_:Date = new Date();
         _loc6_.setTime(TimeManager.getInstance().getTime());
         GeneralUtil.parseTime(_loc6_,_loc2_.@dayendtime.toString());
         var _loc7_:Number = Number(TimeManager.getInstance().getTime());
         var _loc8_:Boolean = _loc7_ > _loc3_.getTime() && _loc7_ < _loc4_.getTime() && _loc7_ > _loc5_.getTime() && _loc7_ < _loc6_.getTime();
         if((param1 || _loc8_) && MainData.getInstance().groupData.roleModle.level >= 50)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.RANDOM_BOSS_INIT,new SocketCallback(NetConst.RE_RANDOM_BOSS_INIT));
         }
      }
      
      private function onBossUpdate(param1:SocketDataEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.data.teamid);
         var _loc3_:int = 0;
         for each(_loc4_ in param1.data.boss_hp)
         {
            _loc3_ += _loc4_;
         }
         if(_loc3_ == 0)
         {
            sendNotification(NoticeConst.RANDOM_BOSS_DELETE,{"bossId":_loc2_});
         }
         else
         {
            sendNotification(NoticeConst.RANDOM_BOSS_HP_CHANGE,{
               "bossId":_loc2_,
               "hp":_loc3_
            });
         }
      }
      
      private function onBossAdd(param1:SocketDataEvent) : void
      {
         var cur:Object = null;
         var hp:int = 0;
         var maxHp:int = 0;
         var curHp:int = 0;
         var teamId:int = 0;
         var xml:XML = null;
         var xx:int = 0;
         var yy:int = 0;
         var name:String = null;
         var typeId:int = 0;
         var level:int = 0;
         var awardId:Array = null;
         var info:PlayerInfo = null;
         var evt:SocketDataEvent = param1;
         var infos:Array = [];
         var bossArr:Array = evt.data.boss as Array;
         for each(cur in bossArr)
         {
            hp = 0;
            maxHp = 0;
            for each(curHp in cur.boss_hp)
            {
               hp += curHp;
            }
            for each(curHp in cur.boss_maxhp)
            {
               maxHp += curHp;
            }
            teamId = int(cur.boss_teamid);
            xml = XmlManager.randombossteam.elements().(@monstersquadID == teamId)[0];
            xx = int(cur.boss_pos[0]);
            yy = int(cur.boss_pos[1]);
            name = xml.@name;
            typeId = int(xml.@modleName);
            level = int(cur.level);
            awardId = cur.rewardid;
            info = new PlayerInfo();
            info.name = name;
            info.type = PlayerType.randomBoss;
            info.randomBossId = teamId;
            info.uid = teamId;
            info.typeid = typeId;
            info.townTeamBossHp = hp;
            info.townTeamBossMaxHp = maxHp;
            info.tx = xx;
            info.ty = yy;
            info.bornPlayEffect = false;
            info.level = level;
            info.randomBossAwardId = awardId;
            info.uniqueId = "randomBoss" + "_" + teamId;
            infos.push(info);
         }
         sendNotification(NoticeConst.SC_TOWN_ADDPLAYER,infos);
      }
      
      private function onTownTeamBattleResult(param1:SocketDataEvent) : void
      {
         if(param1.data.brid == 0)
         {
            return;
         }
         var _loc2_:int = 0;
         if(!(param1.data.hasOwnProperty("anchor") && param1.data.anchor != ""))
         {
            return;
         }
         _loc2_ = int(XmlManager.abyss_enemyanchorHash[int(param1.data.anchor)].@id);
         if(param1.data.uid == MainData.getInstance().userData.uid)
         {
            return;
         }
         var _loc3_:Object = {};
         _loc3_.elementType = PlayerType.teamTownFighting;
         _loc3_.tid = _loc2_;
         _loc3_.state = 0;
         _loc3_.townTeamBossFighter = param1.data.uid;
         _loc3_.roomId = int(XmlManager.abyss_enemyanchorHash[int(param1.data.anchor)].@roomId);
         this.addElements([_loc3_]);
      }
      
      private function onTownTeamModifyUser(param1:SocketDataEvent) : void
      {
         param1.data;
      }
      
      private function onTownTeamModifyObj(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         var _loc7_:Dictionary = new Dictionary();
         var _loc8_:Dictionary = new Dictionary();
         var _loc9_:Dictionary = new Dictionary();
         for each(_loc6_ in param1.data.data)
         {
            switch(_loc6_.op)
            {
               case 1:
                  _loc7_[_loc6_.type + "_" + _loc6_.id] = _loc6_;
                  break;
               case 2:
                  _loc8_[_loc6_.type + "_" + _loc6_.id] = _loc6_;
                  break;
               case 3:
                  _loc9_[_loc6_.type + "_" + _loc6_.id] = _loc6_;
            }
         }
         for each(_loc10_ in _loc9_)
         {
            _loc11_ = _loc10_.type + "_" + _loc10_.id;
            _loc6_ = _loc7_[_loc11_];
            if(_loc6_)
            {
               if(Boolean(_loc10_.data) && Boolean(_loc10_.data.state))
               {
                  _loc6_.data.state = _loc10_.data.state;
               }
               delete _loc9_[_loc11_];
            }
         }
         for each(_loc6_ in param1.data.data)
         {
            _loc12_ = "townTeamElement_" + _loc6_.type + "_" + _loc6_.id;
            _loc13_ = _loc6_.type + "_" + _loc6_.id;
            switch(_loc6_.op)
            {
               case 1:
                  if(!_loc8_[_loc13_])
                  {
                     _loc2_ = {};
                     _loc2_.elementType = _loc6_.type;
                     _loc2_.tid = int(_loc6_.id);
                     _loc2_.roomId = _loc6_.roomId;
                     if(Boolean(_loc6_.data) && Boolean(_loc6_.data.state))
                     {
                        _loc2_.state = _loc6_.data.state;
                     }
                     _loc6_.data && _loc6_.data.hasOwnProperty("curHp") && (_loc2_.curHp = _loc6_.data.curHp);
                     _loc6_.data && _loc6_.data.hasOwnProperty("curHp") && (_loc2_.maxHp = _loc6_.data.curHp);
                     _loc2_.bornPlayEffect = true;
                     _loc3_.push(_loc2_);
                  }
                  break;
               case 2:
                  _loc4_.push({
                     "uid":_loc12_,
                     "pid":-1
                  });
                  break;
               case 3:
                  if(!_loc8_[_loc13_])
                  {
                     if(_loc9_[_loc13_])
                     {
                        if(_loc6_.type == PlayerType.box)
                        {
                           if(Boolean(_loc6_.data) && Boolean(_loc6_.data.state))
                           {
                              sendNotification(NoticeConst.TOWN_TEAM_BOX_STATE,{
                                 "id":_loc12_,
                                 "state":_loc6_.data.state
                              });
                           }
                           if(Boolean(_loc6_.data) && _loc6_.data.state == 3)
                           {
                              sendNotification(NoticeConst.TOWN_TEAM_BOX_VIEW,{
                                 "id":_loc12_,
                                 "opening":true
                              });
                           }
                        }
                        else if(_loc6_.type == PlayerType.teamTownBoss)
                        {
                           if(Boolean(_loc6_.data) && Boolean(_loc6_.data.hasOwnProperty("curHp")))
                           {
                              sendNotification(NoticeConst.TOWN_TEAM_BOSS_STATE,{
                                 "id":_loc12_,
                                 "hp":_loc6_.data.curHp
                              });
                           }
                        }
                     }
                  }
            }
         }
         if(_loc3_.length)
         {
            this.addElements(_loc3_);
         }
         if(_loc4_.length)
         {
            this.facade.sendNotification(NoticeConst.SC_TOWN_DELPLAYER,_loc4_);
         }
         if(param1.data.cause)
         {
            1 + 1;
         }
      }
      
      private function onQuestion(param1:*) : void
      {
         var _loc2_:BattleModuleParams = null;
         if(param1.btStr)
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1.btStr;
            _loc2_.brid = null;
            _loc2_.endTalkid = 0;
            _loc2_.isChallenged = true;
            _loc2_.isFirstFight = false;
            _loc2_.isRecord = false;
            _loc2_.roundList = [];
            _loc2_.talkidList = [];
            sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
         }
      }
      
      private function onTownTeamEnterRoom(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:Point = null;
         if(param1.error != "ok")
         {
            return;
         }
         this.facade.sendNotification(NoticeConst.SC_USER_ENTERTOWN,param1.callbackParames);
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         for(_loc6_ in param1.data.vials)
         {
            _loc5_ = {};
            _loc5_.elementType = PlayerType.bottle;
            _loc5_.tid = _loc6_;
            _loc5_.roomId = GlobalDataManager.instance.heroInfo.townTeamRoomId;
            _loc4_.push(_loc5_);
            _loc3_.push({
               "type":0,
               "text":"<font size=\'12\'>" + "增加一只血瓶" + _loc6_ + "</font>"
            });
         }
         for(_loc6_ in param1.data.boxes)
         {
            _loc5_ = param1.data.boxes[_loc6_];
            _loc5_.elementType = PlayerType.box;
            _loc5_.tid = _loc6_;
            _loc5_.roomId = GlobalDataManager.instance.heroInfo.townTeamRoomId;
            _loc4_.push(_loc5_);
            _loc3_.push({
               "type":0,
               "text":"<font size=\'12\'>" + "增加一只箱子" + _loc6_ + "</font>"
            });
         }
         for(_loc6_ in param1.data.enemyAnchors)
         {
            _loc5_ = param1.data.enemyAnchors[_loc6_];
            _loc5_.elementType = PlayerType.teamTownBoss;
            _loc5_.tid = _loc6_;
            _loc5_.roomId = GlobalDataManager.instance.heroInfo.townTeamRoomId;
            _loc4_.push(_loc5_);
            _loc3_.push({
               "type":0,
               "text":"<font size=\'12\'>" + "增加一只怪" + _loc6_ + "</font>"
            });
         }
         for(_loc6_ in param1.data.teleports)
         {
            _loc5_ = {};
            _loc5_.elementType = PlayerType.teamTownTeleport;
            _loc5_.tid = _loc6_;
            _loc5_.roomId = GlobalDataManager.instance.heroInfo.townTeamRoomId;
            _loc4_.push(_loc5_);
            _loc3_.push({
               "type":0,
               "text":"<font size=\'12\'>" + "增加一只传递阵" + _loc6_ + "</font>"
            });
         }
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.TOWN_TEAM_FIGHT));
         _loc7_ = param1.callbackParames[1];
         sendNotification(NoticeConst.TOWN_TRANSPORT,[GlobalDataManager.instance.heroInfo.uid,_loc7_.x,_loc7_.y]);
         sendNotification(NoticeConst.RE_TOWN_TEAM_ENTER_ROOM);
         this.addElements(_loc4_);
      }
      
      private function addTownTeamFightTeleport(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_TOWN_ADD_TOWN_TEAM_FIGHT_TELEPORT,param1.data);
      }
      
      private function onTownTeamBossAttack(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_TOWN_TEAM_BOSS_ATTACK,{
            "id":String(param1.data.uid),
            "state":param1.data.state
         });
      }
      
      private function onTownTeamBoxOpen(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_TOWN_TEAM_BOX_OPEN,String(param1.data.uid));
      }
      
      private function reTownTeamBossAttack(param1:SocketDataEvent) : void
      {
         if(param1.data.ret != "ok")
         {
            return;
         }
         if(!param1.data.hasOwnProperty("btStr") || param1.data.btStr == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("townteamfight.5"),
               "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
            });
            return;
         }
         var _loc2_:BattleModuleParams = new BattleModuleParams();
         _loc2_.battleString = param1.data.btStr;
         _loc2_.brid = null;
         _loc2_.endTalkid = 0;
         _loc2_.isChallenged = true;
         _loc2_.isFirstFight = false;
         _loc2_.isRecord = false;
         _loc2_.roundList = [];
         _loc2_.talkidList = [];
         sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
      }
      
      private function townTransport(param1:SocketDataEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Node = null;
         var _loc2_:Object = param1.data;
         var _loc3_:Array = [];
         var _loc4_:String = _loc2_[0];
         var _loc5_:int = int(_loc2_[1]);
         if(_loc5_ > 0)
         {
            _loc4_ = _loc4_ + "_" + _loc5_;
         }
         else
         {
            _loc4_ = _loc4_.toString();
         }
         for each(_loc6_ in _loc2_[2])
         {
            _loc9_ = new Node(_loc6_ >> 16,_loc6_ << 16 >> 16);
            _loc3_.push(_loc9_);
         }
         _loc7_ = int(_loc3_[_loc3_.length - 1].x);
         _loc8_ = int(_loc3_[_loc3_.length - 1].y);
         sendNotification(NoticeConst.TOWN_TRANSPORT,[_loc4_,_loc7_,_loc8_]);
      }
      
      private function townUpdate(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_TOWN_UPDATE,param1.data);
      }
      
      private function reTownLeaveForEnter(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.ENTER_TOWN,param1.callbackParames[0]);
      }
      
      private function reEnterClub(param1:SocketDataEvent) : void
      {
         var _loc4_:Number = NaN;
         if(param1.error != "ok")
         {
            return;
         }
         this.facade.sendNotification(NoticeConst.SC_USER_ENTERTOWN,param1.callbackParames);
         var _loc2_:Object = param1.data;
         FeastUtil.todayIsAlready(TimeManager.setTimezoneOffset(_loc2_.user_banquet_time * 1000).time / 1000);
         var _loc3_:Number = TimeManager.setTimezoneOffset(_loc2_.last_banquet_time * 1000).time / 1000;
         if(_loc3_ * 1000 + 5 * 60 * 1000 >= TimeManager.getInstance().getTime() && _loc3_ * 1000 <= TimeManager.getInstance().getTime())
         {
            _loc4_ = Number(TimeManager.setTimezoneOffset(_loc2_.last_banquet_time * 1000).time);
            sendNotification(NoticeConst.SC_GUILD_STARTBANQUET,[_loc4_,int(_loc2_.experience)]);
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_DEFEND_INIT,new SocketCallback(NetConst.RE_GUILD_DEFEND_INIT));
      }
      
      private function returnEnterBoss(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            return;
         }
         if(!param1.data.hasOwnProperty("level"))
         {
            GameScene.closeScene(GameScene.WORLDBOSS);
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
            return;
         }
         BossInfo.ins().bossId = param1.callbackParames[0].bossid;
         BossInfo.ins().read(param1.data);
         this.facade.sendNotification(NoticeConst.SC_USER_ENTERTOWN,param1.callbackParames);
         this.facade.sendNotification(NoticeConst.CHANE_BTN_NAME_LINEUP);
      }
      
      private function reTownMoveHandler(param1:SocketDataEvent) : void
      {
         TownMapProxy.moving = false;
      }
      
      private function reTownPetMoveHandler(param1:SocketDataEvent) : void
      {
      }
      
      private function reTownLeaveHandler(param1:SocketDataEvent) : void
      {
         this.endShowCooling();
         this.endFlowers();
      }
      
      protected function userMoveHandler(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_TOWN_MOVE,param1.data);
      }
      
      protected function addPlayer(param1:SocketDataEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:PlayerInfo = null;
         var _loc6_:XML = null;
         var _loc7_:Object = null;
         var _loc8_:* = undefined;
         var _loc2_:Array = [];
         var _loc3_:int = int(GlobalDataManager.instance.heroInfo.uid);
         for each(_loc4_ in param1.data)
         {
            if(!(_loc4_.uid == _loc3_ && !_loc4_.pid))
            {
               _loc5_ = new PlayerInfo();
               _loc5_.tx = _loc4_.x;
               _loc5_.ty = _loc4_.y;
               if(_loc4_.uid < 10000)
               {
                  _loc5_.uid = _loc4_.uid;
                  _loc5_.uniqueId = _loc4_.uid;
                  _loc5_.type = PlayerType.npc;
                  if(NpcRole.isSpecialNpc(_loc4_.uid))
                  {
                     _loc5_.name = _loc4_.extra.name;
                     _loc6_ = XmlManager.roleConfHash[_loc4_.extra.tid];
                     _loc5_.typeid = _loc6_.@imgID;
                     NpcConst.guildNpcHeaderId = _loc6_.@halfbody2;
                  }
               }
               else
               {
                  _loc7_ = _loc4_.extra;
                  if(_loc4_.pid != 0)
                  {
                     if(MapId.curMapId == MapId.pirateArenaMapId)
                     {
                        continue;
                     }
                     _loc5_.uid = _loc4_.pid;
                     _loc5_.ownerId = _loc4_.uid;
                     _loc5_.uniqueId = _loc5_.ownerId + "_" + _loc5_.uid;
                     _loc5_.type = PlayerType.pet;
                     _loc5_.typeid = XmlManager.petHash[_loc7_.tid].@action_tempID;
                     SceneTools.myFollowMinLen = XmlManager.petHash[_loc7_.tid].@followMinLen;
                     if(SceneTools.myFollowMinLen < SceneTools.followMinLen)
                     {
                        SceneTools.myFollowMinLen = SceneTools.followMinLen;
                     }
                     SceneTools.followLen = SceneTools.myFollowMinLen + 2;
                     _loc5_.name = _loc7_.name;
                     _loc5_.tid = _loc7_.tid;
                     if(_loc5_.ownerId == MainData.getInstance().userData.uid && _loc5_.uid <= 100000)
                     {
                        if(this._myPet)
                        {
                           this.facade.sendNotification(NoticeConst.SC_TOWN_DELPLAYER,[{
                              "pid":this._myPet.uid,
                              "uid":this._myPet.ownerId
                           }]);
                        }
                        this._myPet = _loc5_;
                     }
                     if(_loc4_.pid > 100000)
                     {
                        _loc5_.petDistance = 2;
                     }
                  }
                  else
                  {
                     _loc5_.uid = _loc4_.uid;
                     _loc5_.uniqueId = _loc5_.uid.toString();
                     _loc5_.name = _loc7_.name;
                     _loc5_.guildName = _loc7_.guildName;
                     _loc5_.guildIcon = _loc7_.emblemId;
                     _loc5_.guildId = _loc7_.guildId;
                     _loc5_.guildName = NameTools.filterGuildName(_loc5_.guildName,_loc5_.guildId);
                     _loc5_.typeid = XmlManager.roleConfHash[_loc7_.tid].@imgID;
                     _loc5_.roleTemplateID = _loc7_.tid;
                     _loc5_.dress = null;
                     if(_loc7_.dress)
                     {
                        _loc5_.dress = [];
                        for each(_loc8_ in _loc7_.imageDress)
                        {
                           _loc5_.dress.push(_loc8_);
                        }
                     }
                     if(MapId.curMapId == MapId.pirateArenaMapId)
                     {
                        _loc5_.type = PlayerType.PIRATE_ARENA;
                        _loc5_.cdEndTime = TimeManager.setTimezoneOffset(_loc7_.worldbullfightarena.attackCd * 1000).time;
                        _loc5_.cdReviveTime = TimeManager.setTimezoneOffset(_loc7_.worldbullfightarena.deathCd * 1000).time;
                        _loc5_.townTeamBossHp = _loc7_.worldbullfightarena.curHp;
                        _loc5_.townTeamBossMaxHp = _loc7_.worldbullfightarena.maxHp;
                     }
                     else
                     {
                        _loc5_.type = PlayerType.human;
                        _loc5_.vip = int(_loc7_.hasOwnProperty("vip") ? _loc7_.vip : 0);
                        _loc5_.titleId = _loc7_.title;
                        _loc5_.horseId = _loc7_.hasOwnProperty("rideid") && _loc7_.rideid > 0 ? int(_loc7_.rideid) : -1;
                        _loc5_.spiritId = 0;
                     }
                  }
               }
               _loc2_.push(_loc5_);
            }
         }
         sendNotification(NoticeConst.SC_TOWN_ADDPLAYER,_loc2_);
      }
      
      protected function delPlayer(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in param1.data)
         {
            if(Boolean(this._myPet && _loc2_.pid <= 100000) && Boolean(_loc2_.uid == this._myPet.ownerId) && _loc2_.pid == this._myPet.uid)
            {
               this._myPet = null;
            }
         }
         this.facade.sendNotification(NoticeConst.SC_TOWN_DELPLAYER,param1.data);
      }
      
      public function addElements(param1:Array) : void
      {
         var data:Object = null;
         var info:PlayerInfo = null;
         var element:* = undefined;
         var point:Point = null;
         var elements:Array = param1;
         var infos:Array = [];
         for each(data in elements)
         {
            if(data.roomId == GlobalDataManager.instance.heroInfo.townTeamRoomId)
            {
               info = new PlayerInfo();
               info.name = "";
               switch(data.elementType)
               {
                  case PlayerType.bottle:
                     info.type = PlayerType.bottle;
                     element = XmlManager.abyss_trigger.abyss_trigger.(@id == data.tid)[0];
                     info.townTeamBottleId = data.tid;
                     info.uid = data.tid;
                     info.typeid = element.@imgid;
                     point = XmlManager.abyssRoomElementsInfo.elements[data.tid];
                     info.tx = point.x;
                     info.ty = point.y;
                     break;
                  case PlayerType.box:
                     info.type = PlayerType.box;
                     element = XmlManager.abyss_trigger.abyss_trigger.(@id == data.tid)[0];
                     info.townTeamBoxId = data.tid;
                     info.uid = data.tid;
                     info.typeid = element.@imgid;
                     info.elementState = data.state;
                     point = XmlManager.abyssRoomElementsInfo.elements[data.tid];
                     info.tx = point.x;
                     info.ty = point.y;
                     info.elementState = data.state;
                     break;
                  case PlayerType.teamTownBoss:
                     info.type = PlayerType.teamTownBoss;
                     element = XmlManager.abyss_enemyanchor.abyss_enemyanchor.(@id == data.tid)[0];
                     info.townTeamBossId = data.tid;
                     info.uid = data.tid;
                     info.typeid = element.@imgid;
                     info.elementState = data.state;
                     info.townTeamBossHp = data.curHp;
                     info.townTeamBossMaxHp = data.maxHp;
                     point = XmlManager.abyssRoomElementsInfo.armies[data.tid];
                     info.tx = point.x;
                     info.ty = point.y;
                     info.bornPlayEffect = data.hasOwnProperty("bornPlayEffect") && Boolean(data.bornPlayEffect);
                     info.elementState = data.state;
                     break;
                  case PlayerType.teamTownTeleport:
                     info.type = PlayerType.teamTownTeleport;
                     element = XmlManager.abyss_TeleportHash[data.tid];
                     info.townTeamTeleportId = data.tid;
                     info.uid = data.tid;
                     info.typeid = element.@imgid;
                     point = XmlManager.abyssRoomElementsInfo.teleports[data.tid];
                     info.tx = point.x;
                     info.ty = point.y;
                     if(element.@play.toString() == "1")
                     {
                        sendNotification(NoticeConst.TOWN_TEAM_FIGHT_SHOW_TELEPORT,data.tid);
                     }
                     break;
                  case PlayerType.teamTownFighting:
                     info.type = PlayerType.teamTownFighting;
                     element = XmlManager.abyss_enemyanchor.abyss_enemyanchor.(@id == data.tid)[0];
                     info.townTeamBossId = data.tid;
                     info.uid = data.tid;
                     info.typeid = this.fightingImg;
                     point = XmlManager.abyssRoomElementsInfo.armies[info.townTeamBossId];
                     info.tx = point.x;
                     info.ty = point.y;
                     info.townTeamBossFighter = data.townTeamBossFighter;
                     info.elementState = data.state;
               }
               info.uniqueId = "townTeamElement_" + data.elementType + "_" + data.tid;
               infos.push(info);
            }
         }
         sendNotification(NoticeConst.SC_TOWN_ADDPLAYER,infos);
      }
      
      public function enterTown(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_ENTERTOWN,new SocketCallback(NetConst.RE_USER_ENTERTOWN,[param1]),param1.townId,param1.tx,param1.ty);
      }
      
      private function reUserEnterTownHandler(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            return;
         }
         sendNotification(NoticeConst.SC_USER_ENTERTOWN,param1.callbackParames);
         this.requestInitRandomBoss();
      }
      
      public function enterClub(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_ENTERCLUB,new SocketCallback(NetConst.RE_GUILD_ENTERCLUB,[param1]),param1.tx,param1.ty);
      }
      
      public function enterBossCopy(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOSS_ENTERBOSSCOPY,new SocketCallback(NetConst.RE_BOSS_ENTERBOSSCOPY,[param1]),param1.bossid,param1.tx,param1.ty);
      }
      
      public function move(param1:Array) : void
      {
         var _loc2_:TownMapProxy = facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         if(!_loc2_.canMoving || moveLock)
         {
            return;
         }
         TownMapProxy.moving = true;
         if(MapId.curMapId == MapId.pirateArenaMapId)
         {
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.CS_TOWN_MOVE,new SocketCallback(NetConst.RE_TOWN_MOVE),0,param1);
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_MOVE,new SocketCallback(NetConst.RE_TOWN_MOVE),0,param1);
      }
      
      public function petMove(param1:int, param2:Array) : void
      {
         var _loc3_:TownMapProxy = facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         if(!_loc3_.canMoving || moveLock)
         {
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_MOVE,new SocketCallback(NetConst.RE_TOWN_PETMOVE),param1,param2);
      }
      
      public function leaveTown() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_LEAVE,new SocketCallback(NetConst.RE_TOWN_MOVE));
      }
      
      public function leaveTownForEnter(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_LEAVE,new SocketCallback(NetConst.RE_TOWN_LEAVE_ENTER),param1);
      }
      
      public function townTeamBoxOpen(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_BOX_OPEN,new SocketCallback(NetConst.RE_TOWN_TEAM_BOX_OPEN,[param1.id]),param1.id);
      }
      
      public function townTeamBottelUse(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_BOTTEL_USE,new SocketCallback(NetConst.RE_TOWN_TEAM_BOTTEL_USE),param1.id);
      }
      
      public function townTeamBossAttack(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_BOSS_ATTACK,new SocketCallback(NetConst.RE_TOWN_TEAM_BOSS_ATTACK),param1.id,null,null);
      }
      
      public function townTeamEnterRoomFromTeleport(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_LEAVE_ROOM,new SocketCallback(NetConst.RE_TOWN_TEAM_LEAVE_ROOM,[param1,param2,param3]));
      }
      
      public function townTeamEnterRoomFromTeleportStep2(param1:SocketDataEvent) : void
      {
         GlobalDataManager.instance.heroInfo.townTeamRoomId = int(param1.callbackParames[0]);
         GlobalDataManager.instance.heroInfo.townTeamGotoByTeleportId = int(param1.callbackParames[1]);
         GameScene.closeScene(GameScene.TOWN);
         AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,int(param1.callbackParames[2]));
      }
      
      public function townTeamEnterRoom(param1:Object, param2:Boolean = false) : void
      {
         var _loc3_:XML = XmlManager.abyss_roomHash[GlobalDataManager.instance.heroInfo.townTeamRoomId];
         var _loc4_:XML = XmlManager.abyss_copyHash[int(_loc3_.@copyId)];
         var _loc5_:Array = _loc4_.@roomIds.toString().split(",");
         this.townTeamEnterRoom3(param1);
      }
      
      public function townTeamEnterRoom2(param1:SocketDataEvent) : void
      {
         var _loc2_:* = param1.callbackParames[0];
         this.townTeamEnterRoom3(_loc2_);
      }
      
      public function townTeamEnterRoom3(param1:*) : void
      {
         var point:Point = null;
         var tele1:XML = null;
         var gotoTeleXml:XML = null;
         var xml:XML = null;
         var data:* = param1;
         var roomId:int = int(GlobalDataManager.instance.heroInfo.townTeamRoomId);
         if(GlobalDataManager.instance.heroInfo.townTeamGotoByTeleportId != 0)
         {
            tele1 = XmlManager.abyss_TeleportHash[GlobalDataManager.instance.heroInfo.townTeamGotoByTeleportId];
            gotoTeleXml = XmlManager.abyss_Teleport.elements().(@gotoRoomId == int(tele1.@roomId) && @roomId == roomId)[0];
            point = XmlManager.abyssRoomElementsInfo.teleports[int(gotoTeleXml.@id)];
         }
         else
         {
            xml = XmlManager.townConf[int(XmlManager.abyss_roomHash[roomId].@townId)];
            point = new Point(int(xml.@startX),int(xml.@startY));
         }
         GlobalDataManager.instance.heroInfo.townTeamGotoByTeleportId = 0;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_ENTER_ROOM,new SocketCallback(NetConst.RE_TOWN_TEAM_ENTER_ROOM,[data,point]),roomId,point.x,point.y);
      }
      
      public function doRandomBossAttack(param1:int) : void
      {
         var _loc2_:int = this.countRandomBossCoolingTime();
         if(_loc2_ != 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("randomBoss.1"),_loc2_),
               "point":new Point((Core.stgW >> 1) - 80,(Core.stgH >> 1) - 120)
            });
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.RANDOM_BOSS_ATTACK,new SocketCallback(NetConst.RE_RANDOM_BOSS_ATTACK,[param1]),param1);
      }
      
      private function startShowCooling() : void
      {
         this.endShowCooling();
         this.doShowCooling();
         this.randomBossCoolingTimerId = setInterval(this.doShowCooling,1000);
      }
      
      private function doShowCooling() : void
      {
         var _loc1_:int = this.countRandomBossCoolingTime();
         if(_loc1_ == 0)
         {
            facade.sendNotification(NoticeConst.RANDOM_BOSS_UPDATE_COOLING,{
               "ifShow":false,
               "time":0
            });
            this._randomBossCoolingTime = 0;
            this.endShowCooling();
            return;
         }
         sendNotification(NoticeConst.RANDOM_BOSS_UPDATE_COOLING,{
            "ifShow":true,
            "time":_loc1_
         });
      }
      
      private function endShowCooling() : void
      {
         if(this.randomBossCoolingTimerId != 0)
         {
            clearInterval(this.randomBossCoolingTimerId);
         }
         this.randomBossCoolingTimerId = 0;
      }
      
      private function countRandomBossCoolingTime() : int
      {
         if(this._randomBossCoolingTime == 0)
         {
            return 0;
         }
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         return Math.max(0,Math.ceil((this._randomBossCoolingTime - _loc1_) / 1000));
      }
      
      public function doClearBossCd() : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var _check:Function = null;
         _check = function():void
         {
            randomBossAutoClearTime = (pop.cbAlertAgain as SwitchButton).isCheck;
         };
         var xml:XML = XmlManager.randomboss.elements()[0];
         if(MainData.getInstance().userData.gold_num < int(xml.@basicgoldcost))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("randomBoss.4"),
               "point":new Point((Core.stgW >> 1) - 20,(Core.stgH >> 1) - 120)
            });
            return;
         }
         if(this.randomBossAutoClearTime)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.RANDOM_BOSS_CLEAR_CD,new SocketCallback(NetConst.RE_RANDOM_BOSS_CLEAR_CD));
         }
         else
         {
            pop = PopUpCenter.confirmSwitchShowWin(Core.topView,"RandomBossClearCd",StringUtil.substitute(Globalization.getString("randomBoss.5"),int(xml.@basicgoldcost)),function():void
            {
               BabelTimeSocket.getInstance().sendMessage(NetConst.RANDOM_BOSS_CLEAR_CD,new SocketCallback(NetConst.RE_RANDOM_BOSS_CLEAR_CD));
            },null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
         }
      }
      
      private function beginFlowersInSence(param1:int = -1, param2:String = null) : void
      {
         this.endFlowers();
         if(param1 > 0)
         {
            sendNotification(NoticeConst.TOWN_BEGIN_FLOWER,{
               "playTimes":param1,
               "playClassKey":param2
            });
            return;
         }
         var _loc3_:int = 1000;
         this.beginFlowersInSenceTimer = setTimeout(this.beginFlowerOneTime,_loc3_,param2);
      }
      
      private function beginFlowerOneTime(param1:String = null) : void
      {
         this.beginFlowersInSenceTimer = 0;
         this.beginFlowerOneTimeIntervalTimer = 0;
         sendNotification(NoticeConst.TOWN_BEGIN_FLOWER,{
            "playTimes":-1,
            "playClassKey":param1
         });
         var _loc2_:int = 10000;
         this.beginFlowerOneTimeTimer = setTimeout(this.beginFlowerOneTimeInterval,_loc2_,param1);
      }
      
      private function beginFlowerOneTimeInterval(param1:String = null) : void
      {
         this.beginFlowerOneTimeTimer = 0;
         sendNotification(NoticeConst.TOWN_END_FLOWER,false);
         var _loc2_:int = 3000;
         this.beginFlowerOneTimeIntervalTimer = setTimeout(this.beginFlowerOneTime,_loc2_,param1);
      }
      
      private function endFlowerOneTime() : void
      {
         if(this.beginFlowerOneTimeTimer != 0)
         {
            clearInterval(this.beginFlowerOneTimeTimer);
         }
         this.beginFlowerOneTimeTimer = 0;
      }
      
      private function endFlowerOneTimeInterval() : void
      {
         if(this.beginFlowerOneTimeIntervalTimer != 0)
         {
            clearInterval(this.beginFlowerOneTimeIntervalTimer);
         }
         this.beginFlowerOneTimeIntervalTimer = 0;
      }
      
      private function endFlowers() : void
      {
         if(this.beginFlowersInSenceTimer != 0)
         {
            clearInterval(this.beginFlowersInSenceTimer);
         }
         this.beginFlowersInSenceTimer = 0;
         this.endFlowerOneTime();
         this.endFlowerOneTimeInterval();
         sendNotification(NoticeConst.TOWN_END_FLOWER,false);
      }
      
      public function beginFlowersByTimes(param1:int, param2:String = null) : void
      {
         this.beginFlowersInSence(param1,param2);
      }
      
      public function enterToPirateArena(param1:Object) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.CS_ENTER_PIRATE_ARENA,new SocketCallback(NetConst.RE_ENTER_PIRATE_ARENA,[param1]),param1.tx,param1.ty);
      }
      
      private function onEnterPirateArenaResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            return;
         }
         GlobalDataManager.instance.heroInfo.cdEndTime = 0;
         GlobalDataManager.instance.heroInfo.cdReviveTime = 0;
         GlobalDataManager.instance.heroInfo.townTeamBossHp = int(param1.data.hp);
         GlobalDataManager.instance.heroInfo.townTeamBossMaxHp = int(param1.data.hp);
         sendNotification(NoticeConst.SC_USER_ENTERTOWN,param1.callbackParames);
      }
      
      public function doPiratePlayerAttack(param1:int) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_PIRATE_ARENA).sendMessage(NetConst.CS_PIRATE_ARENA_PLAYER_ATTACK,new SocketCallback(NetConst.RE_PIRATE_ARENA_PLAYER_ATTACK,[param1]),param1);
      }
      
      private function piratePlayerAttackBack(param1:SocketDataEvent) : void
      {
         var _loc3_:PirateArenaProxy = null;
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("ranklist"))
         {
            _loc3_ = facade.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
            _loc3_.handlerRankData(_loc2_.ranklist);
         }
         if(param1.error != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            sendNotification(NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK);
            return;
         }
         if(_loc2_.hasOwnProperty("offlineUid") && _loc2_.offlineUid != 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            sendNotification(NoticeConst.SC_DELETE_OFFLINE_PLAYER_ARENA,int(_loc2_.offlineUid));
            return;
         }
         if(_loc2_.hasOwnProperty("cdFail") || _loc2_.hasOwnProperty("ret") && _loc2_.ret == "attacking")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.10"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            sendNotification(NoticeConst.SC_PIRATE_ARENA_ATTACK_CDFAIL,_loc2_.cdFail);
            return;
         }
         if(_loc2_.hasOwnProperty("ret") && _loc2_.ret == "attacking")
         {
            Config.clientDebug && PopUpCenter.alertWin("现在状态是该玩家正在攻打!");
            return;
         }
      }
      
      private function recivePirateBattleInfo(param1:SocketDataEvent) : void
      {
         var _loc6_:Object = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:Object = param1.data;
         if(param1.error != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc3_:int = int(PirateArenaManager.instance.pirateArenaUid);
         var _loc4_:Object = _loc2_.info1;
         var _loc5_:Object = _loc2_.info2;
         if(_loc4_.uid == _loc3_)
         {
            _loc6_ = _loc4_;
         }
         if(_loc5_.uid == _loc3_)
         {
            _loc6_ = _loc5_;
         }
         if(_loc6_)
         {
            _loc7_ = Number(TimeManager.setTimezoneOffset(_loc6_.attackCd * 1000).time);
            _loc8_ = Number(TimeManager.setTimezoneOffset(_loc6_.deathCd * 1000).time);
            GlobalDataManager.instance.heroInfo.cdEndTime = _loc7_;
            GlobalDataManager.instance.heroInfo.cdReviveTime = _loc8_;
            GlobalDataManager.instance.heroInfo.townTeamBossHp = _loc6_.curHp;
            GlobalDataManager.instance.heroInfo.townTeamBossMaxHp = _loc6_.maxHp;
            sendNotification(NoticeConst.SC_PIRATE_ARENA_PLAYER_ATTACK,{
               "cdEndTime":_loc7_ + 1000,
               "reviveEndTime":_loc8_ + 1000
            });
            if(BattleConst.isBattle)
            {
               sendNotification(NoticeConst.CS_EXIT_PIRATE_ARENA_BATTLE,_loc2_.brid);
            }
            else
            {
               sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,_loc2_.brid);
            }
         }
         sendNotification(NoticeConst.SC_PIRATE_OTHER_PLAYER_ATTACK,{
            "attack":_loc4_,
            "defender":_loc5_
         });
      }
      
      private function piratePlayerClearCdBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.data != 0)
         {
            _loc2_ = int(GlobalDataManager.instance.heroInfo.uid);
            if(int(param1.data) == _loc2_)
            {
               return;
            }
            sendNotification(NoticeConst.SC_PIRATE_ARENA_CLEAR_CD,int(param1.data));
         }
      }
      
      private function pirateInspirekBack(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_UPDATE_HP_PLAYER_ARENA,param1.data);
         }
      }
      
      private function onGuildDefendInitBack(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:Date = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Object = null;
         var _loc10_:* = undefined;
         var _loc11_:int = 0;
         var _loc12_:GuildDefendData = null;
         var _loc13_:PlayerInfo = null;
         MainData.getInstance().guildDefendData.data = param1.data;
         var _loc2_:GuildDefendActi = ActivityManager.getActivityByID(17) as GuildDefendActi;
         if(!_loc2_.isShow())
         {
            return;
         }
         if(!_loc2_.isActive())
         {
            return;
         }
         if(!_loc2_.canJoinActivity())
         {
            return;
         }
         var _loc3_:Array = [];
         var _loc4_:Object = param1.data.enemyinfo;
         for(_loc5_ in _loc4_)
         {
            _loc7_ = 0;
            _loc8_ = 0;
            _loc9_ = _loc4_[_loc5_];
            for(_loc10_ in _loc9_)
            {
               _loc7_ += _loc9_[_loc10_].curhp;
               _loc8_ += _loc9_[_loc10_].maxhp;
            }
            _loc11_ = int(_loc5_);
            _loc12_ = TownMonsterManager.getGuildDefendBossModelId(_loc11_);
            if(_loc12_)
            {
               _loc13_ = new PlayerInfo();
               _loc13_.name = "lv." + MainData.getInstance().guildData.guildboss_level + "   " + _loc12_.name;
               _loc13_.type = PlayerType.GUILD_DEFEND_BOSS;
               _loc13_.uid = _loc11_;
               _loc13_.typeid = _loc12_.modelId;
               _loc13_.uniqueId = "guildDefend" + "_" + _loc11_;
               _loc13_.townTeamBossHp = _loc7_;
               _loc13_.townTeamBossMaxHp = _loc8_;
               _loc13_.tx = _loc12_.tx;
               _loc13_.ty = _loc12_.ty;
               _loc13_.bornPlayEffect = false;
               _loc13_.townTeamBossHp = _loc7_;
               _loc13_.townTeamBossMaxHp = _loc8_;
               _loc13_.guildDefendDesc = _loc12_.info;
               _loc3_.push(_loc13_);
            }
         }
         sendNotification(NoticeConst.SC_TOWN_ADDPLAYER,_loc3_);
         _loc6_ = TimeManager.setTimezoneOffset(param1.data.fight_cd_time * 1000);
         MainData.getInstance().guildData.fight_cd_time = _loc6_.time;
         MainData.getInstance().guildData.clearcd_count = int(param1.data.clearcd_count);
         sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK);
         MainData.getInstance().guildData.attack_round = int(param1.data.round);
         sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_ROUND);
      }
      
      public function attackGuildBoss(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_DEFEND_ATTACK,new SocketCallback(NetConst.RE_GUILD_DEFEND_ATTACK,[param1]),param1);
      }
      
      private function onGuildDefendAttackBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Date = null;
         var _loc6_:* = undefined;
         var _loc7_:Object = null;
         var _loc8_:Item = null;
         if(!param1.data.issucess && Boolean(param1.data.isdead))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.416"),
               "point":new Point(Core.stgW >> 1,Core.stgH >> 1),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_DELETE,"guildDefend_" + _loc2_);
            return;
         }
         if(param1.data.issucess)
         {
            _loc3_ = param1.data.baginfo;
            if(_loc3_)
            {
               for(_loc6_ in _loc3_)
               {
                  _loc7_ = _loc3_[_loc6_];
                  _loc8_ = ItemFactory.creatItem(_loc7_);
                  if(MainData.getInstance().bagData.available)
                  {
                     MainData.getInstance().bagData.setGridItem(_loc6_,_loc8_);
                  }
               }
            }
            _loc4_ = param1.data.reward;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + (_loc4_.hasOwnProperty("gold") ? int(_loc4_.gold) : 0);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + (_loc4_.hasOwnProperty("belly") ? int(_loc4_.belly) : 0);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + (_loc4_.hasOwnProperty("experience") ? int(_loc4_.experience) : 0);
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + (_loc4_.hasOwnProperty("prestige") ? int(_loc4_.prestige) : 0);
            sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.data.brid));
            MainData.getInstance().guildData.attack_round = int(param1.data.round);
            MainData.getInstance().guildData.clearcd_count = int(param1.data.clearcd_count);
            _loc5_ = TimeManager.setTimezoneOffset(param1.data.fight_cd_time * 1000);
            MainData.getInstance().guildData.fight_cd_time = _loc5_.time;
            sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK);
            sendNotification(NoticeConst.SC_GUILD_DEFEND_MY_RANK,param1.data.damage);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.415"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      private function onGuildDefendBossAdd(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Object = null;
         var _loc9_:* = undefined;
         var _loc10_:int = 0;
         var _loc11_:GuildDefendData = null;
         var _loc12_:PlayerInfo = null;
         var _loc2_:GuildDefendActi = ActivityManager.getActivityByID(17) as GuildDefendActi;
         if(!_loc2_.canJoinActivity())
         {
            return;
         }
         var _loc3_:Object = param1.data;
         var _loc4_:Array = [];
         for(_loc5_ in _loc3_)
         {
            _loc6_ = 0;
            _loc7_ = 0;
            _loc8_ = _loc3_[_loc5_];
            for(_loc9_ in _loc8_)
            {
               _loc6_ += _loc8_[_loc9_].curhp;
               _loc7_ += _loc8_[_loc9_].maxhp;
            }
            _loc10_ = int(_loc5_);
            _loc11_ = TownMonsterManager.getGuildDefendBossModelId(_loc10_);
            if(_loc11_)
            {
               _loc12_ = new PlayerInfo();
               _loc12_.name = "lv." + MainData.getInstance().guildData.guildboss_level + "   " + _loc11_.name;
               _loc12_.type = PlayerType.GUILD_DEFEND_BOSS;
               _loc12_.uid = _loc10_;
               _loc12_.typeid = _loc11_.modelId;
               _loc12_.uniqueId = "guildDefend" + "_" + _loc10_;
               _loc12_.townTeamBossHp = _loc6_;
               _loc12_.townTeamBossMaxHp = _loc7_;
               _loc12_.tx = _loc11_.tx;
               _loc12_.ty = _loc11_.ty;
               _loc12_.bornPlayEffect = false;
               _loc12_.townTeamBossHp = _loc6_;
               _loc12_.townTeamBossMaxHp = _loc7_;
               _loc12_.guildDefendDesc = _loc11_.info;
               _loc4_.push(_loc12_);
            }
         }
         sendNotification(NoticeConst.SC_TOWN_ADDPLAYER,_loc4_);
      }
      
      private function onGuildDefendBossUpdate(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         if(param1.error == "ok")
         {
            MainData.getInstance().guildData.attack_round = int(param1.data.round);
            sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_ROUND);
            _loc2_ = param1.data.info;
            _loc3_ = int(param1.data.monster_teamid);
            for(_loc6_ in _loc2_)
            {
               _loc4_ += _loc2_[_loc6_].curhp;
               _loc5_ += _loc2_[_loc6_].maxhp;
            }
            sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_UPDATE,{
               "monsterId":"guildDefend_" + _loc3_,
               "curHp":_loc4_,
               "maxHp":_loc5_
            });
         }
      }
   }
}

