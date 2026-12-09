package town.mvc.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.user.RolesManager;
   import game.data.user.UserData;
   import game.items.framework.items.FashionDress;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.modules.npcTreasureBoat.NpcTreasureProxy;
   import game.modules.task.model.TeamTools;
   import game.modules.town.MapId;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import town.mvc.proxys.TownProxy;
   import train.SceneVars;
   import train.compent.FlowerContainer;
   import train.map.MapKey;
   import train.map.MapMaster;
   import train.map.astarHelp.Node;
   import train.map.avatar.PartType;
   import train.map.enum.StatusType;
   import train.map.enum.TipsType;
   import train.map.player.BoxMonster;
   import train.map.player.HeroRole;
   import train.map.player.TownTeamBossMonster;
   import util.DisplayHelper;
   
   public class TownMediator extends Mediator
   {
      
      public static var NAME:String = "Module_TOWN_TownMediator";
      
      private var _view:MapMaster;
      
      private const _flowers:Vector.<FlowerContainer> = new Vector.<FlowerContainer>();
      
      private var treasureNpcEffect:MovieClip;
      
      private var changeRoleEffect:MovieClip;
      
      public function TownMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as MapMaster;
         this._view.showHandle = this.showHandle;
         if(!AppFacade.instance.hasProxy(TownProxy.NAME))
         {
            AppFacade.instance.registerProxy(new TownProxy());
         }
      }
      
      private function showHandle(param1:Object) : void
      {
         var _loc2_:NpcTreasureProxy = facade.retrieveProxy(NpcTreasureProxy.NAME) as NpcTreasureProxy;
         _loc2_.isShowBlackNpcTip && this.addBlackTip({
            "key":"BlackBoatNpcTip",
            "x":630,
            "y":200
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TOWN_ADDPLAYER,NoticeConst.SC_TOWN_DELPLAYER,NoticeConst.SC_TOWN_MOVE,NoticeConst.SC_USER_ENTERTOWN,NoticeConst.TRY_NPC_TALK,NoticeConst.TOWN_FIND_NPC,NoticeConst.TOWN_FIND_TELEPORT,NoticeConst.TASK_HEADSTATE_REFRESH,NoticeConst.SC_TOWN_PETMOVE,NoticeConst.GUILDCLUB_BANQUETADDEXP,NoticeConst.SC_GUILD_ENDBANQUET,NoticeConst.SC_GUILD_STARTBANQUET,NoticeConst.TOWN_GOTOPOINT,NoticeConst.STAGE_RESIZE,GameScene.getBackNoticeName(ModuleName.module_TownMap),GameScene.getHideNoticeName(ModuleName.module_TownMap),NoticeConst.BOSS_ATTACKSUCCESS,NoticeConst.TOWN_TRANSPORT,NoticeConst.SC_TOWN_UPDATE,NoticeConst.TOWN_SHOWHEROUPDATE,NoticeConst.KEYBOARD_LOCKCHANGE,NoticeConst.HERO_UPLEVEL,NoticeConst.HERO_OCCUPATIONAL,NoticeConst.TOWN_SHOWGUIDE,NoticeConst.TOWN_HIDEGUIDE,NoticeConst.SC_TOWN_TEAM_BOX_OPEN,NoticeConst.SC_TOWN_TEAM_BOSS_ATTACK,NoticeConst.RE_TOWN_TEAM_BOX_OPEN,NoticeConst.RE_TOWN_TEAM_BOTTEL_USE,NoticeConst.RE_TOWN_TEAM_BOSS_ATTACK,NoticeConst.SC_TOWN_ADD_TOWN_TEAM_FIGHT_TELEPORT
         ,NoticeConst.TOWN_MAP_LOAD_COMPLETE,NoticeConst.BATTLE_PLAY_END,NoticeConst.TOWN_TEAM_BOSS_STATE,NoticeConst.TOWN_TEAM_BOSS_VIEW,NoticeConst.TOWN_TEAM_BOX_STATE,NoticeConst.TOWN_TEAM_BOX_VIEW,NoticeConst.RE_TOWN_TEAM_ENTER_ROOM,NoticeConst.RANDOM_BOSS_UPDATE_COOLING,NoticeConst.RANDOM_BOSS_DELETE,NoticeConst.RANDOM_BOSS_HP_CHANGE,NoticeConst.RANDOM_BOSS_DELETE_ALL,NoticeConst.TOWN_ADD_TOP_TOOLTIP,NoticeConst.TOWN_BEGIN_FLOWER,NoticeConst.TOWN_END_FLOWER,NoticeConst.SC_SHOWVIP_DESIGNATION,NoticeConst.ADD_BLACK_TIP,NoticeConst.HIDE_BLACK_TIP,NoticeConst.HERO_RIDE_INFO_CHANGE,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step47),NoticeConst.SC_PIRATE_OTHER_PLAYER_ATTACK,NoticeConst.HIDEARENAS_CD_PLAYER,NoticeConst.SC_DELETE_OFFLINE_PLAYER_ARENA,NoticeConst.SC_UPDATE_HP_PLAYER_ARENA,NoticeConst.CLEAR_PIRATEARENACD,NoticeConst.ATTACK_RANK_PLAYER,NoticeConst.SC_PIRATE_ARENA_CLEAR_CD,NoticeConst.CHANGE_USER_FASHION_SHOW,NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK,NoticeConst.SC_GUILD_DEFEND_MONSTER_UPDATE
         ,NoticeConst.SC_GUILD_DEFEND_END,NoticeConst.SC_GUILD_DEFEND_MONSTER_DELETE,NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK,NoticeConst.SC_USERROLE_CHANGE];
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
         if(Boolean(this.treasureNpcEffect) && Boolean(DisplayHelper.removeFromStage(this.treasureNpcEffect)))
         {
            this.treasureNpcEffect = null;
         }
         this.endFlowers(true);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:UserData = null;
         var _loc10_:int = 0;
         var _loc11_:Point = null;
         var _loc12_:int = 0;
         var _loc13_:BoxMonster = null;
         var _loc14_:TownTeamBossMonster = null;
         var _loc15_:DisplayObject = null;
         var _loc16_:int = 0;
         var _loc17_:String = null;
         var _loc18_:Boolean = false;
         var _loc19_:Array = null;
         var _loc20_:PlayerInfo = null;
         var _loc21_:PlayerInfo = null;
         var _loc22_:int = 0;
         var _loc23_:Object = null;
         var _loc24_:* = undefined;
         var _loc25_:int = 0;
         var _loc26_:String = null;
         var _loc27_:int = 0;
         var _loc28_:Node = null;
         var _loc29_:FashionDress = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_TOWN_ADDPLAYER:
               for each(_loc21_ in _loc2_)
               {
                  this._view.addedAvatar(_loc21_);
               }
               break;
            case NoticeConst.SC_TOWN_ADD_TOWN_TEAM_FIGHT_TELEPORT:
               for each(_loc22_ in _loc2_)
               {
                  this._view.addTownTeamFightTeleports(_loc22_);
               }
               break;
            case NoticeConst.SC_TOWN_DELPLAYER:
               for each(_loc23_ in _loc2_)
               {
                  _loc24_ = _loc23_.uid;
                  _loc25_ = int(_loc23_.pid);
                  if(_loc25_ > 0)
                  {
                     _loc26_ = _loc24_ + "_" + _loc25_;
                  }
                  else
                  {
                     _loc26_ = _loc24_.toString();
                  }
                  this._view.delOthPlayer(_loc26_);
               }
               break;
            case NoticeConst.SC_TOWN_MOVE:
               _loc3_ = [];
               _loc4_ = int(_loc2_[0]);
               _loc5_ = int(_loc2_[1]);
               if(_loc5_ > 0)
               {
                  _loc26_ = _loc4_ + "_" + _loc5_;
               }
               else
               {
                  _loc26_ = _loc4_.toString();
               }
               for each(_loc27_ in _loc2_[2])
               {
                  _loc28_ = new Node(_loc27_ >> 16,_loc27_ << 16 >> 16);
                  _loc3_.push(_loc28_);
               }
               this._view.othMove(_loc26_,_loc3_);
               break;
            case NoticeConst.HERO_DRESS_CHANGE:
               if(!MainData.getInstance().groupData.available)
               {
                  break;
               }
               if(!MainData.getInstance().userData.available)
               {
                  break;
               }
               _loc6_ = MainData.getInstance().groupData.roleModle.dressList;
               _loc7_ = [];
               for each(_loc29_ in _loc6_)
               {
                  _loc7_.push({"template_id":_loc29_.itemTemplateID});
               }
               if(!MainData.getInstance().userData.show_dress)
               {
                  _loc7_ = [];
               }
               GlobalDataManager.instance.heroInfo.dress = _loc7_;
               SceneVars.me.info.dress = _loc7_;
               SceneVars.me.setAvatar(PartType.cloth,SceneVars.me.info.typeid,_loc7_,SceneVars.me.info.roleTemplateID);
               SceneVars.me.correctPoint();
               break;
            case NoticeConst.HERO_RIDE_INFO_CHANGE:
               _loc8_ = Boolean(MainData.getInstance().userData.showRide) && MainData.getInstance().userData.rideId > 0 ? int(MainData.getInstance().userData.rideId) : -1;
               if(_loc8_ == SceneVars.me.info.horseId)
               {
                  break;
               }
               SceneVars.me.info.horseId = _loc8_;
               if(MapId.curMapId == MapId.pirateArenaMapId)
               {
                  break;
               }
               SceneVars.me.setAvatar(PartType.horseHead,SceneVars.me.info.horseId,SceneVars.me.info.dress,SceneVars.me.info.roleTemplateID);
               SceneVars.me.correctPoint();
               break;
            case NoticeConst.SC_SHOWVIP_DESIGNATION:
               if(!MainData.getInstance().groupData.available)
               {
                  break;
               }
               if(!MainData.getInstance().userData.available)
               {
                  break;
               }
               _loc9_ = MainData.getInstance().userData;
               _loc10_ = _loc9_.show_vip != 1 ? 0 : int(_loc9_.vip);
               SceneVars.me.info.vip = _loc10_;
               SceneVars.me.setHead(SceneVars.me.info.name,SceneVars.me.info.guildName,SceneVars.me.info.guildIcon,SceneVars.me.info.titleId,SceneVars.me.info.vip);
               break;
            case NoticeConst.SC_USER_ENTERTOWN:
               this._view.enterMap();
               break;
            case NoticeConst.TRY_NPC_TALK:
               this._view.tryTalkNpc();
               break;
            case NoticeConst.TOWN_FIND_NPC:
               SceneVars.me.findNpc(_loc2_.id,_loc2_.showAuto);
               break;
            case NoticeConst.TASK_HEADSTATE_REFRESH:
               this._view.updateNPCHeader(param1.getBody());
               break;
            case NoticeConst.GUILDCLUB_BANQUETADDEXP:
               this._view.addTips(SceneVars.me.info.uniqueId,int(_loc2_),TipsType.experience);
               break;
            case NoticeConst.SC_GUILD_ENDBANQUET:
               this.endBanquet();
               break;
            case NoticeConst.SC_GUILD_STARTBANQUET:
               this.startBanquet();
               break;
            case NoticeConst.TOWN_GOTOPOINT:
               _loc11_ = param1.getBody().np as Point;
               SceneVars.me.moveData.clear();
               SceneVars.me.heroWalk(_loc11_.x,_loc11_.y,param1.getBody().showAuto);
               break;
            case NoticeConst.TOWN_FIND_TELEPORT:
               _loc12_ = Boolean(param1.getBody()) && Boolean(param1.getBody().hasOwnProperty("taskID")) ? int(param1.getBody().taskID) : 0;
               this.findTeleport(_loc2_,_loc12_);
               break;
            case NoticeConst.STAGE_RESIZE:
               SceneVars.scene.stageResize();
               break;
            case GameScene.getBackNoticeName(ModuleName.module_TownMap):
               SceneVars.control.backMap();
               break;
            case GameScene.getHideNoticeName(ModuleName.module_TownMap):
               SceneVars.control.hideMap();
               break;
            case NoticeConst.BOSS_ATTACKSUCCESS:
               SceneVars.control.attackBossCdStart();
               break;
            case NoticeConst.TOWN_TRANSPORT:
               SceneVars.scene.flyTo(_loc2_[0],_loc2_[1],_loc2_[2]);
               break;
            case NoticeConst.SC_TOWN_UPDATE:
               SceneVars.control.scTownUpdate(param1.getBody());
               break;
            case NoticeConst.TOWN_SHOWHEROUPDATE:
               SceneVars.control.showHeroChange();
               break;
            case NoticeConst.KEYBOARD_LOCKCHANGE:
               MapKey.instance.changeLock();
               break;
            case NoticeConst.HERO_UPLEVEL:
               SceneVars.control.addUpLevel();
               break;
            case NoticeConst.HERO_OCCUPATIONAL:
               SceneVars.control.addLive();
               break;
            case NoticeConst.TOWN_SHOWGUIDE:
               SceneVars.control.checkGuide();
               break;
            case NoticeConst.TOWN_HIDEGUIDE:
               SceneVars.control.hideGuide();
               break;
            case NoticeConst.SC_TOWN_TEAM_BOX_OPEN:
               _loc13_ = this._view.getPlayerById(param1.getBody() as String) as BoxMonster;
               _loc13_.openBox();
               break;
            case NoticeConst.SC_TOWN_TEAM_BOSS_ATTACK:
               _loc14_ = this._view.getPlayerById(param1.getBody().id as String) as TownTeamBossMonster;
               if(param1.getBody().state == 0)
               {
                  _loc14_.general();
               }
               else
               {
                  _loc14_.fighting();
               }
               break;
            case NoticeConst.TOWN_TEAM_BOSS_STATE:
               this._view.changeTownTeamBossState(param1.getBody().id,param1.getBody().hp);
               break;
            case NoticeConst.TOWN_TEAM_BOSS_VIEW:
               this._view.changeTownTeamBossView(param1.getBody().id,param1.getBody().fighting);
               break;
            case NoticeConst.TOWN_TEAM_BOX_STATE:
               this._view.changeTownTeamBoxState(param1.getBody().id,param1.getBody().state);
               break;
            case NoticeConst.TOWN_TEAM_BOX_VIEW:
               this._view.changeTownTeamBoxView(param1.getBody().id,param1.getBody().opening);
               break;
            case NoticeConst.BATTLE_PLAY_END:
               sendNotification(NoticeConst.TOWN_TEAM_BOX_VIEW_FIGHTING_END,false);
               if(_loc2_)
               {
                  sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,_loc2_);
               }
               break;
            case NoticeConst.RE_TOWN_TEAM_ENTER_ROOM:
               this._view.showElementTalk();
               break;
            case NoticeConst.RANDOM_BOSS_UPDATE_COOLING:
               this._view.showRandomBossCooling(param1.getBody().ifShow as Boolean,param1.getBody().time as int);
               break;
            case NoticeConst.RANDOM_BOSS_DELETE:
               this._view.delOthPlayer(param1.getBody().bossId);
               break;
            case NoticeConst.RANDOM_BOSS_HP_CHANGE:
               this._view.changeTownTeamBossState(param1.getBody().bossId,param1.getBody().hp);
               break;
            case NoticeConst.RANDOM_BOSS_DELETE_ALL:
               this._view.delAllRandomBoss();
               break;
            case NoticeConst.TOWN_ADD_TOP_TOOLTIP:
               _loc15_ = param1.getBody() as DisplayObject;
               _loc15_.x = this._view.mouseX + this._view.x;
               _loc15_.y = this._view.mouseY;
               _loc15_.x = Math.max(0,_loc15_.x);
               _loc15_.x = Math.min(Core.stgW - _loc15_.width - 20,_loc15_.x);
               _loc15_.y = Math.min(Core.stgH - _loc15_.height - 80,_loc15_.y);
               this._view.s_staticUi1.addChild(_loc15_);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step47):
               this._view.addTeleports();
               break;
            case NoticeConst.TOWN_BEGIN_FLOWER:
               _loc16_ = Boolean(param1.getBody()) && Boolean(param1.getBody().playTimes) ? int(param1.getBody().playTimes) : -1;
               _loc17_ = Boolean(param1.getBody()) && Boolean(param1.getBody().playClassKey) ? String(param1.getBody().playClassKey) : null;
               this.beginFlowers(_loc16_,_loc17_);
               break;
            case NoticeConst.TOWN_END_FLOWER:
               _loc18_ = param1.getBody() as Boolean;
               this.endFlowers(_loc18_);
               break;
            case NoticeConst.ADD_BLACK_TIP:
               this.addBlackTip(param1.getBody());
               break;
            case NoticeConst.HIDE_BLACK_TIP:
               if(Boolean(this.treasureNpcEffect) && Boolean(DisplayHelper.removeFromStage(this.treasureNpcEffect)))
               {
                  this.treasureNpcEffect = null;
               }
               break;
            case NoticeConst.SC_PIRATE_OTHER_PLAYER_ATTACK:
               this._view.updatePirateAttack(_loc2_);
               if(!facade.retrieveMediator(TownPirateArenaMediator.NAME))
               {
                  facade.registerMediator(new TownPirateArenaMediator());
               }
               sendNotification(NoticeConst.CS_POP_PIRATE_ARENA_TIPS,_loc2_);
               break;
            case NoticeConst.HIDEARENAS_CD_PLAYER:
               SceneVars.isHideCdPlayer = !_loc2_;
               if(_loc2_)
               {
                  this._view.showPiratePlayerByCd();
               }
               else
               {
                  this._view.hidePiratePlayerByCd();
               }
               break;
            case NoticeConst.CLEAR_PIRATEARENACD:
               SceneVars.control.updateSelfArenaState();
               this._view.findRoleAutoAttack();
               break;
            case NoticeConst.SC_PIRATE_ARENA_CLEAR_CD:
               this._view.pirateOtherPlayerClearCd(int(_loc2_));
               break;
            case NoticeConst.SC_DELETE_OFFLINE_PLAYER_ARENA:
               this._view.delOthPlayer(String(_loc2_));
               this._view.findRoleAutoAttack();
               break;
            case NoticeConst.SC_UPDATE_HP_PLAYER_ARENA:
               this._view.pirateInspireBlood(_loc2_);
               break;
            case NoticeConst.ATTACK_RANK_PLAYER:
               this._view.assginAttactPlayer(int(_loc2_));
               break;
            case NoticeConst.CHANGE_USER_FASHION_SHOW:
               if(!MainData.getInstance().userData.available)
               {
                  break;
               }
               _loc19_ = MainData.getInstance().userData.imageDress;
               if(_loc19_)
               {
                  GlobalDataManager.instance.heroInfo.dress = _loc19_;
                  SceneVars.me.info.dress = _loc19_;
                  SceneVars.me.setAvatar(PartType.cloth,SceneVars.me.info.typeid,_loc19_,SceneVars.me.info.roleTemplateID);
                  SceneVars.me.correctPoint();
               }
               break;
            case NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK:
               this._view.updateGuildDefendMyState();
               break;
            case NoticeConst.SC_GUILD_DEFEND_MONSTER_UPDATE:
               this._view.updateGuildDefendMonster(_loc2_.monsterId,_loc2_.curHp,_loc2_.maxHp);
               break;
            case NoticeConst.SC_GUILD_DEFEND_END:
               this._view.delAllGuildDefendBoss();
               SceneVars.me.isDead = false;
               MainData.getInstance().guildData.attack_round = 1;
               MainData.getInstance().guildData.clearcd_count = 0;
               MainData.getInstance().guildData.fight_cd_time = 0;
               break;
            case NoticeConst.SC_GUILD_DEFEND_MONSTER_DELETE:
               this._view.delOthPlayer(String(_loc2_));
               break;
            case NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK:
               this._view.findRoleAutoAttack();
               break;
            case NoticeConst.SC_USERROLE_CHANGE:
               GlobalDataManager.instance.heroInfo.roleTemplateID = int(_loc2_);
               SceneVars.me.info.roleTemplateID = int(_loc2_);
               _loc20_ = GlobalDataManager.instance.heroInfo as PlayerInfo;
               _loc20_.typeid = RolesManager.instance.getRolesImgIDByID(int(_loc2_));
               if(!MainData.getInstance().userData.available)
               {
                  break;
               }
               _loc19_ = MainData.getInstance().userData.imageDress;
               if(_loc19_)
               {
                  GlobalDataManager.instance.heroInfo.dress = _loc19_;
                  SceneVars.me.info.dress = _loc19_;
                  SceneVars.me.setAvatar(PartType.cloth,_loc20_.typeid,_loc19_,int(_loc2_));
                  SceneVars.me.correctPoint();
               }
               this.addChangeRole();
               sendNotification(NoticeConst.CS_USERROLE_CHANGHEARIMG);
         }
      }
      
      private function addChangeRole() : void
      {
         this.changeRoleEffect && Core.topView.removeChild(this.changeRoleEffect);
         this.changeRoleEffect = AssetManager.getMc("changeRoleMc");
         this.changeRoleEffect.x = 630;
         this.changeRoleEffect.y = 200;
         Core.topView.addChild(this.changeRoleEffect);
         this.changeRoleEffect.addFrameScript(this.changeRoleEffect.totalFrames - 1,this.onFrame);
         this.changeRoleEffect.play();
      }
      
      private function onFrame() : void
      {
         if(this.changeRoleEffect)
         {
            this.changeRoleEffect.addFrameScript(this.changeRoleEffect.totalFrames - 1,null);
            this.changeRoleEffect.stop();
            Core.topView.removeChild(this.changeRoleEffect);
            this.changeRoleEffect = null;
         }
      }
      
      private function addBlackTip(param1:Object = null) : void
      {
         this.treasureNpcEffect && DisplayHelper.removeFromStage(this.treasureNpcEffect);
         var _loc2_:String = Boolean(param1) && Boolean(param1.key) ? param1.key : "TreasureNpc";
         var _loc3_:int = Boolean(param1) && param1.hasOwnProperty("x") ? int(param1.x) : 300;
         var _loc4_:int = Boolean(param1) && param1.hasOwnProperty("y") ? int(param1.y) : 300;
         this.treasureNpcEffect = AssetManager.getMc(_loc2_);
         this.treasureNpcEffect.x = _loc3_;
         this.treasureNpcEffect.y = _loc4_;
         this.treasureNpcEffect.gotoAndPlay(1);
         this._view.s_staticUi2.addChild(this.treasureNpcEffect);
      }
      
      private function findTeleport(param1:Object, param2:int = 0) : void
      {
         var teleportid:int;
         var txml:XML;
         var data:Object = param1;
         var taskId:int = param2;
         if(TeamTools.isMopup())
         {
            return;
         }
         teleportid = int(data.id);
         txml = XmlManager.teleportConf.elements().(@id == teleportid)[0] as XML;
         SceneVars.me.findTeleportRole(data.id,txml.@tx,txml.@ty,data.showAuto,taskId);
      }
      
      private function startBanquet() : void
      {
         var _loc1_:HeroRole = null;
         for each(_loc1_ in this._view.dic_roles)
         {
            if(_loc1_.info.type == PlayerType.human)
            {
               this._view.addStatus(_loc1_.info.uniqueId,StatusType.sit);
            }
         }
         SceneVars.isFeast = true;
      }
      
      private function endBanquet() : void
      {
         var _loc1_:HeroRole = null;
         if(!SceneVars.isFeast)
         {
            return;
         }
         for each(_loc1_ in this._view.dic_roles)
         {
            if(_loc1_.info.type == PlayerType.human)
            {
               this._view.delStatus(_loc1_.info.uniqueId,StatusType.sit);
            }
         }
         SceneVars.isFeast = false;
      }
      
      private function beginFlowers(param1:int = -1, param2:String = null) : void
      {
         var _loc4_:Point = null;
         var _loc5_:FlowerContainer = null;
         this.endFlowers(true);
         var _loc3_:Array = [new Point(200,200),new Point(500,500),new Point(280,330),new Point(320,140),new Point(250,470),new Point(420,230),new Point(220,420),new Point(660,510)];
         _loc3_ = [new Point(300,200),new Point(380,380),new Point(320,500),new Point(570,260),new Point(630,480),new Point(550,540),new Point(760,250),new Point(710,450),new Point(950,250),new Point(1050,300),new Point(980,400),new Point(1060,500)];
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = new FlowerContainer();
            this._view.s_staticUi2.addChild(_loc5_);
            _loc5_.x = _loc4_.x;
            _loc5_.y = _loc4_.y;
            _loc5_.start(param1,param2);
            this._flowers.push(_loc5_);
         }
      }
      
      private function endFlowers(param1:Boolean) : void
      {
         var _loc2_:FlowerContainer = null;
         for each(_loc2_ in this._flowers)
         {
            _loc2_.stop(param1);
            _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         }
         this._flowers.length = 0;
      }
   }
}

