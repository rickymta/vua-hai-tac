package town.mvc
{
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.user.PlaceType;
   import game.manager.GlobalDataManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.guide.view.GuideArrow;
   import game.modules.task.guide.GuideTools;
   import game.modules.town.MapId;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.proxy.WorldBossProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleUtil;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import train.SceneVars;
   import train.com.extra.AutoLoadMovie;
   import train.com.extra.SceneTools;
   import train.map.avatar.ActionType;
   import train.map.avatar.DirType;
   import train.map.enum.SeatType;
   import train.map.player.HeroRole;
   import train.map.player.MyPetRole;
   import train.map.player.MyRole;
   import util.time.TimeManager;
   
   public class MapControl
   {
      
      private var _hitTimer:Timer;
      
      private var _hitTime:Number = 300;
      
      private var _mapid:int;
      
      private var _bossid:int = 99999;
      
      private var _bossIdKey:String = "boss_99999";
      
      private var _bossPoint:Point = new Point(20,15);
      
      private var _bossHitLen:int = 12;
      
      private var _nextHitBossTime:Number = 15000;
      
      private var _mapType:int;
      
      private var _limitMove:Boolean;
      
      private var _moveMax_x:int;
      
      private var _moveMax_y:int;
      
      private var _bossModules:Array = [ModuleName.module_WorldBossCdPane,ModuleName.module_WorldBossHeaderPane,ModuleName.module_WorldBossRankPane,ModuleName.module_WorldBossStatistics];
      
      private var _clubModules:Array = [ModuleName.module_FeastCountdown];
      
      private var _guildDefendOpenModules:Array = [ModuleName.GUILD_DEFEND_CD_MODULE,ModuleName.GUILD_DEFEND_RANK_MODULE];
      
      private var _guildDefendCloseModules:Array = [ModuleName.module_TopSpecialButtonModule,ModuleName.module_TaskTrack];
      
      private var _pirateArenaModules:Array = [ModuleName.MODULE_PIRATE_ARENA_WIN];
      
      public function MapControl()
      {
         super();
         this._hitTimer = new Timer(this._hitTime);
         this._hitTimer.addEventListener(TimerEvent.TIMER,this.hitCheck);
      }
      
      private function hitCheck(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = Boolean(BossInfo.ins().hasCd());
         if(this._limitMove && !_loc2_)
         {
            this.bossAttackCdOver();
         }
         if(_loc2_ || BossInfo.ins().hp <= 0)
         {
            return;
         }
         var _loc3_:HeroRole = SceneVars.scene.getPlayerById(this._bossIdKey);
         if(SceneTools.chkPathDistance(SceneVars.me.tx,SceneVars.me.ty,_loc3_.tx,_loc3_.ty,this._bossHitLen + SceneVars.me.radius))
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_WORLDBOSS_HITBOSS);
         }
         else if(Boolean(MapId.isAutoAttackBoss) && SceneVars.me.curAction == ActionType.stop)
         {
            SceneVars.me.moveData.clearCall();
            SceneVars.me.heroWalk(_loc3_.tx,_loc3_.ty);
         }
      }
      
      private function addMovieEffect(param1:HeroRole, param2:int, param3:int) : void
      {
         var _loc4_:AutoLoadMovie = new AutoLoadMovie();
         _loc4_.setUrl(UrlManager.getEffectUrl(param2),param1.delEffect,[_loc4_]);
         param1.addEffect(_loc4_,param3);
      }
      
      private function initMapType() : void
      {
         if(MapId.isBossMap(this._mapid))
         {
            this._mapType = PlaceType.worldBoss;
            return;
         }
         switch(this._mapid)
         {
            case MapId.clubMapId:
               this._mapType = PlaceType.club;
               break;
            case MapId.pirateArenaMapId:
               this._mapType = PlaceType.PIRATE_ARENA;
               break;
            default:
               this._mapType = PlaceType.town;
         }
      }
      
      private function enterBossMap() : void
      {
         var _loc8_:Array = null;
         this._hitTimer.stop();
         this._hitTimer.start();
         this._moveMax_x = XmlManager.townConf[this._mapid].@endX;
         this._moveMax_y = XmlManager.townConf[this._mapid].@endY;
         ModuleUtil.openModules(this._bossModules);
         var _loc1_:XML = BossInfo.getBossXml(this._mapid);
         this._bossPoint = new Point(int(_loc1_.@tx),int(_loc1_.@ty));
         var _loc2_:PlayerInfo = new PlayerInfo();
         _loc2_.name = _loc1_.@name;
         _loc2_.uid = this._bossid;
         _loc2_.uniqueId = this._bossIdKey;
         var _loc3_:Array = Boolean(_loc1_.@levelArr) && _loc1_.@levelArr.toString() != "" ? _loc1_.@levelArr.toString().split("|") : [];
         var _loc4_:Array = Boolean(_loc1_.@levelTypeidArr) && _loc1_.@levelTypeidArr.toString() != "" ? _loc1_.@levelTypeidArr.toString().split("|") : [];
         var _loc5_:Array = Boolean(_loc1_.@levelXy) && _loc1_.@levelXy.toString() != "" ? _loc1_.@levelXy.toString().split(",") : [];
         _loc2_.typeid = _loc1_.@typeid;
         var _loc6_:Point = new Point(this._bossPoint.x,this._bossPoint.y);
         var _loc7_:* = int(_loc3_.length);
         while(_loc7_ > 0)
         {
            if(BossInfo.ins().level >= int(_loc3_[_loc7_ - 1]))
            {
               _loc2_.typeid = _loc4_[_loc7_ - 1];
               _loc8_ = _loc5_[_loc7_ - 1].split("|");
               _loc6_ = new Point(int(_loc8_[0]),int(_loc8_[1]));
               break;
            }
            _loc7_--;
         }
         _loc2_.type = PlayerType.boss;
         _loc2_.tx = _loc6_.x;
         _loc2_.ty = _loc6_.y;
         SceneVars.scene.addedAvatar(_loc2_);
         SceneVars.scene.getPlayerById(this._bossIdKey).setDir(DirType.left);
         if(BossInfo.ins().hasCd())
         {
            this.attackBossCdStart();
         }
      }
      
      public function addUpLevel() : void
      {
         this.addMovieEffect(SceneVars.me,21,SeatType.inFoot);
      }
      
      public function addLive() : void
      {
         this.addMovieEffect(SceneVars.me,22,SeatType.inFoot);
      }
      
      public function showHeroChangeForServer() : void
      {
         var _loc2_:HeroRole = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(MapId.showHeroForServer)
         {
            return;
         }
         var _loc1_:Array = [];
         for each(_loc2_ in SceneVars.scene.dic_roles)
         {
            if(_loc2_.canHide)
            {
               _loc1_.push(_loc2_.info.uniqueId);
            }
         }
         _loc3_ = int(_loc1_.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            SceneVars.scene.delOthPlayer(_loc1_[_loc4_]);
            _loc4_++;
         }
      }
      
      public function showHeroChange() : void
      {
         var _loc3_:HeroRole = null;
         this.showHeroChangeForServer();
      }
      
      public function scTownUpdate(param1:Object) : void
      {
         var _loc5_:PlayerInfo = null;
         var _loc6_:Object = null;
         var _loc7_:HeroRole = null;
         var _loc2_:Object = param1;
         var _loc3_:String = _loc2_[0];
         var _loc4_:HeroRole = _loc3_ == SceneVars.me.info.uniqueId ? SceneVars.me : SceneVars.scene.getPlayerById(_loc3_);
         if(_loc4_)
         {
            _loc5_ = _loc4_.info;
            _loc6_ = _loc2_[2];
            if(_loc6_.hasOwnProperty("name"))
            {
               _loc5_.name = _loc6_.name;
            }
            if(_loc6_.hasOwnProperty("tid"))
            {
            }
            if(_loc6_.hasOwnProperty("guildName"))
            {
               _loc5_.guildName = _loc6_.guildName;
            }
            if(_loc6_.hasOwnProperty("emblemId"))
            {
               _loc5_.guildIcon = _loc6_.emblemId;
            }
            if(_loc6_.hasOwnProperty("guildId"))
            {
               _loc5_.guildId = _loc6_.guildId;
               if(!_loc5_.guildId)
               {
                  _loc5_.guildIcon = 0;
               }
            }
            if(_loc6_.hasOwnProperty("title"))
            {
               _loc5_.titleId = _loc6_.title;
            }
            if(_loc6_.hasOwnProperty("vip"))
            {
               _loc5_.vip = _loc6_.vip;
            }
            if(_loc6_.hasOwnProperty("elvesinfo"))
            {
               _loc5_.spiritId = _loc6_.elvesinfo.elveTid;
               _loc4_.setSpiritData(_loc5_.spiritId);
               if(_loc3_ == SceneVars.me.info.uniqueId)
               {
                  MainData.getInstance().userData.elvesinfo.elveTid = _loc5_.spiritId;
               }
            }
            if(SceneVars.townId == MapId.pirateArenaMapId)
            {
               _loc4_.setHead(_loc5_.name,_loc5_.guildName,_loc5_.guildIcon);
            }
            else
            {
               _loc4_.setHead(_loc5_.name,_loc5_.guildName,_loc5_.guildIcon,_loc5_.titleId,_loc5_.vip);
            }
         }
         if(_loc4_ == SceneVars.me)
         {
            for each(_loc7_ in SceneVars.scene.dic_roles)
            {
               if(_loc7_.info.type == PlayerType.human && !(_loc7_ is MyRole))
               {
                  _loc7_.head.update();
               }
            }
         }
      }
      
      public function hideMap() : void
      {
         switch(this._mapType)
         {
            case PlaceType.club:
               ModuleUtil.visibleModules(this._clubModules,false);
               ModuleUtil.visibleModules(this._guildDefendOpenModules,false);
               break;
            case PlaceType.worldBoss:
               ModuleUtil.visibleModules(this._bossModules,false);
         }
      }
      
      public function backMap() : void
      {
         var _loc2_:GuildDefendActi = null;
         var _loc1_:String = XmlManager.townConf[this._mapid].@musicid;
         if(_loc1_ != "")
         {
            AppFacade.instance.sendNotification(NoticeConst.PLAY_BGM,{"name":_loc1_});
         }
         switch(this._mapType)
         {
            case PlaceType.club:
               ModuleUtil.visibleModules(this._clubModules,true);
               _loc2_ = ActivityManager.getActivityByID(17) as GuildDefendActi;
               if(Boolean(_loc2_) && Boolean(_loc2_.isActive()) && Boolean(_loc2_.canJoinActivity()))
               {
                  ModuleUtil.closeModules(this._guildDefendCloseModules);
                  ModuleUtil.guildDefendModuleHandler(this._guildDefendOpenModules);
               }
               else
               {
                  ModuleUtil.openModules(this._guildDefendCloseModules);
                  ModuleUtil.closeModules(this._guildDefendOpenModules);
                  AppFacade.instance.sendNotification(NoticeConst.SC_GUILD_DEFEND_END);
               }
               break;
            case PlaceType.worldBoss:
               WorldBossProxy(AppFacade.instance.retrieveProxy(WorldBossProxy.NAME)).backCallBossOver();
               ModuleUtil.visibleModules(this._bossModules,true);
         }
      }
      
      public function sendEnter(param1:int, param2:int, param3:int) : void
      {
         var abyssRooms:XMLList = null;
         var rooms:XMLList = null;
         var rs:* = undefined;
         var xml1:XML = null;
         var roomIds:Array = null;
         var mapid:int = param1;
         var logx:int = param2;
         var logy:int = param3;
         this._limitMove = false;
         this._mapid = mapid;
         this.initMapType();
         SceneVars.scene.cameraW = 0;
         var _loc5_:int = this._mapType;
         switch(_loc5_)
         {
            case PlaceType.club:
               AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_ENTERCLUB,{
                  "tx":logx,
                  "ty":logy
               });
               break;
            case PlaceType.worldBoss:
               SceneVars.scene.cameraW = 300;
               AppFacade.instance.sendNotification(NoticeConst.CS_BOSS_ENTERBOSSCOPY,{
                  "bossid":mapid,
                  "tx":logx,
                  "ty":logy
               });
               break;
            case PlaceType.PIRATE_ARENA:
               AppFacade.instance.sendNotification(NoticeConst.CS_ENTER_PIRATE_ARENA_TOWN,{
                  "tx":logx,
                  "ty":logy
               });
               break;
            default:
               abyssRooms = XmlManager.abyss_room.elements();
               rooms = XMLList(_loc5_);
               rs = XmlManager.abyss_room.abyss_room.(@townId == mapid);
               if(Boolean(rs) && rs.length() > 0)
               {
                  if(GlobalDataManager.instance.heroInfo.townTeamRoomId == 0)
                  {
                     xml1 = XmlManager.abyss_copyHash[int(rs[0].@copyId)];
                     roomIds = xml1.@roomIds.toString().split(",");
                     GlobalDataManager.instance.heroInfo.townTeamRoomId = int(roomIds[0]);
                  }
                  AppFacade.instance.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_TEAM,{
                     "townId":mapid,
                     "tx":logx,
                     "ty":logy
                  });
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_USER_ENTERTOWN,{
                     "townId":mapid,
                     "tx":logx,
                     "ty":logy
                  });
               }
         }
      }
      
      public function enterMap() : void
      {
         var _loc2_:GuildDefendActi = null;
         MapId.curMapId = this._mapid;
         AppFacade.instance.sendNotification(NoticeConst.LOADING_END);
         var _loc1_:String = XmlManager.townConf[this._mapid].@musicid;
         if(_loc1_ != "")
         {
            AppFacade.instance.sendNotification(NoticeConst.PLAY_BGM,{"name":_loc1_});
         }
         switch(this._mapType)
         {
            case PlaceType.worldBoss:
               this.enterBossMap();
               break;
            case PlaceType.PIRATE_ARENA:
               ModuleUtil.openModules(this._pirateArenaModules);
               break;
            case PlaceType.club:
               _loc2_ = ActivityManager.getActivityByID(17) as GuildDefendActi;
               if(Boolean(_loc2_) && Boolean(_loc2_.isActive()) && Boolean(_loc2_.canJoinActivity()))
               {
                  ModuleUtil.closeModules(this._guildDefendCloseModules);
                  ModuleUtil.openModules(this._guildDefendOpenModules);
               }
         }
         this.checkGuide();
      }
      
      public function close() : void
      {
         ModuleUtil.closeModules(this._bossModules);
         ModuleUtil.closeModules(this._clubModules);
         ModuleUtil.closeModules(this._pirateArenaModules);
         ModuleUtil.closeModules(this._guildDefendOpenModules);
         ModuleUtil.closeModules([ModuleName.GUILD_DEFEND_OVER_MODULE]);
         this._hitTimer.stop();
         this.hideGuide();
      }
      
      public function attackBossCdStart() : void
      {
         var _loc1_:HeroRole = null;
         SceneVars.me.isDead = true;
         for each(_loc1_ in SceneVars.me.followerDic)
         {
            _loc1_ is MyPetRole && ((_loc1_ as MyPetRole).isDead = true);
         }
         this._limitMove = true;
      }
      
      public function bossAttackCdOver() : void
      {
         var _loc1_:HeroRole = null;
         SceneVars.me.isDead = false;
         for each(_loc1_ in SceneVars.me.followerDic)
         {
            _loc1_ is MyPetRole && ((_loc1_ as MyPetRole).isDead = false);
         }
         this._limitMove = false;
      }
      
      public function goCheck(param1:Point) : void
      {
         if(this._mapType != PlaceType.worldBoss)
         {
            return;
         }
         if(!this._limitMove)
         {
            return;
         }
         if(param1.x > this._moveMax_x)
         {
            param1.x = this._moveMax_x;
         }
         if(param1.y > this._moveMax_y)
         {
            param1.y = this._moveMax_y;
         }
      }
      
      public function checkGuide() : void
      {
         var _loc1_:XML = null;
         this.hideGuide();
         if(GuideManager.getInstance().isGuide(Step.TOWN))
         {
            _loc1_ = XmlManager.npcConf[GuideTools.ins.guideNpcid];
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,SceneVars.scene.s_ui,GuideTools.tips4,[int(_loc1_.@tx) * 30 - 30,int(_loc1_.@ty) * 30 - 150]]);
         }
      }
      
      public function hideGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,SceneVars.scene.s_ui);
      }
      
      public function attackPiratePlayerCd(param1:Number) : void
      {
         var _loc3_:HeroRole = null;
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if(param1 - _loc2_ > 0)
         {
            SceneVars.me.isDead = true;
         }
         for each(_loc3_ in SceneVars.me.followerDic)
         {
            _loc3_ is MyPetRole && ((_loc3_ as MyPetRole).isDead = true);
         }
      }
      
      public function updateSelfArenaState() : void
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         SceneVars.me.info.cdReviveTime = _loc1_;
         SceneVars.me.info.townTeamBossHp = SceneVars.me.info.townTeamBossMaxHp;
         SceneVars.me.refreshMyHp();
         SceneVars.me.isDead = false;
      }
   }
}

