package train.map.player
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.task.autoway.MapLine;
   import game.modules.task.model.NPCData;
   import game.modules.task.model.TeamTools;
   import game.modules.town.enums.ExitType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.progressBar.ProgressBar;
   import train.SceneVars;
   import train.com.extra.MapUtil;
   import train.com.extra.MoveData;
   import train.com.extra.SceneTools;
   import train.com.extra.moveUtils.MoveMax;
   import train.map.MapKey;
   import train.map.SceneCamera;
   import train.map.astarHelp.Node;
   import train.map.avatar.ActionType;
   import train.map.avatar.PartType;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MyRole extends HeroRole
   {
      
      public var wantNpcPt:Point = new Point();
      
      public var moveData:MoveData;
      
      private var _isLock:Boolean;
      
      private var _targetId:String;
      
      private var _useKeyMove:Boolean;
      
      private var _taskId:int;
      
      private var _hpBar:ProgressBar;
      
      private var _blueArrow:MovieClip;
      
      public function MyRole()
      {
         super();
         this.showInx = 13;
      }
      
      private function getLastPoint(param1:Array) : Point
      {
         var _loc3_:Node = null;
         var _loc2_:* = int(param1.length - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = param1[_loc2_];
            if(!SceneVars.scene.hinder[_loc3_.x + "," + _loc3_.y] && SceneVars.scene.astarTools.testRadius(_radius,_loc3_))
            {
               return new Point(_loc3_.x,_loc3_.y);
            }
            _loc2_--;
         }
         return null;
      }
      
      private function checkExit() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = this.tx + "," + this.ty;
         if(SceneVars.scene.dic_hitexit[_loc1_])
         {
            _loc2_ = int(SceneVars.scene.dic_hitexit[_loc1_]);
            this.arriveExit(_loc2_);
         }
         else if(SceneVars.scene.dic_hitTownTeamTeleportExit[_loc1_])
         {
            _loc2_ = int(SceneVars.scene.dic_hitTownTeamTeleportExit[_loc1_]);
            this.doTownTeamFightTeleport(_loc2_);
         }
      }
      
      private function arriveExit(param1:int) : void
      {
         var data:XML = null;
         var hadFirstTask:Boolean = false;
         var hadTake:Boolean = false;
         var list:* = undefined;
         var cur:TaskInfo = null;
         var exitId:int = param1;
         data = XmlManager.teleportConf.elements().(@id == exitId)[0];
         switch(int(data.@type))
         {
            case ExitType.normal:
               break;
            case ExitType.copy:
               hadFirstTask = false;
               hadTake = false;
               list = MainData.getInstance().taskData.list;
               for each(cur in MainData.getInstance().taskData.list)
               {
                  if(cur.taskId == 17)
                  {
                     hadFirstTask = true;
                  }
                  if(cur.taskId == 17 && (cur.taskState == TaskState.t_Complete || cur.taskState == TaskState.t_Execute))
                  {
                     hadTake = true;
                  }
               }
               if(!(hadFirstTask && hadTake))
               {
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.COPYEXITCLICK,{
                  "data":data.@data,
                  "taskId":this._taskId
               });
               this._taskId = 0;
               break;
            case ExitType.outClub:
               AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
               break;
            case ExitType.team:
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("copyOnHook.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(TeamTools.isMopup())
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("teamModule.52"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.TEAM_CHALLENGE_CHOOSE_COPY_MODULE))
               {
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.TEAM_CHALLENGE_CHOOSE_COPY_MODULE,ModuleParams.act_Close));
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.TEAM_CHALLENGE_CHOOSE_COPY_MODULE,ModuleParams.act_Open));
               }
         }
      }
      
      private function attackRandomBoss(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         AppFacade.instance.sendNotification(NoticeConst.RANDOM_BOSS_ATTACK,{"id":this._targetId});
      }
      
      private function ifCloseRandomBoss(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,SceneTools.npcTalkLen);
      }
      
      private function attackTownTeamBox(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_TEAM_BOX_OPEN,{"id":int(this._targetId)});
      }
      
      private function ifCloseTownTeamBox(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,SceneTools.npcTalkLen);
      }
      
      private function attackTownTeamArmy(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_TEAM_BOSS_ATTACK,{"id":this._targetId});
      }
      
      private function ifCloseTownTeamArmy(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,SceneTools.npcTalkLen);
      }
      
      private function attackTownTeamBottleId(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_TEAM_BOTTEL_USE,{"id":this._targetId});
      }
      
      private function ifCloseTownTeamBottleId(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,SceneTools.npcTalkLen);
      }
      
      private function teleport(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         this.arriveExit(int(this._targetId));
      }
      
      private function canTeleport(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,2);
      }
      
      private function canTownTeamFightTeleport(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,2);
      }
      
      private function townTeamFightTeleport(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         this.doTownTeamFightTeleport(int(this._targetId));
      }
      
      private function doTownTeamFightTeleport(param1:int) : void
      {
         var _loc2_:XML = XmlManager.abyss_TeleportHash[param1];
         if(_loc2_ == null)
         {
            throw new Error("深渊传送阵找不到：" + param1);
         }
         var _loc3_:XML = XmlManager.abyss_roomHash[int(_loc2_.@gotoRoomId)];
         if(!_loc3_)
         {
            throw new Error("深渊房间找不到：" + int(_loc2_.@gotoRoomId) + "\n" + param1 + "\n" + XmlManager.abyss_Teleport.toXMLString() + "\n" + _loc2_.toXMLString());
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_TEAM_ROOM_FROM_TELEPORT,{
            "gotoRoomId":int(_loc2_.@gotoRoomId),
            "teleportId":int(param1),
            "townId":int(_loc3_.@townId)
         });
      }
      
      private function canSpeakNpc(param1:int, param2:int) : Boolean
      {
         return SceneTools.chkPathDistance(param1,param2,this.wantNpcPt.x,this.wantNpcPt.y,SceneTools.npcTalkLen);
      }
      
      private function speakNpc(param1:Boolean) : void
      {
         var _loc2_:XML = XmlManager.npcConf[this._targetId];
         this.body.setDir(this.getDir(_loc2_.@tx,_loc2_.@ty));
         this.moveData.clearCall();
         this.stopWalk();
         this.clearState();
         NPCData.lastNpcId = uint(this._targetId);
         AppFacade.instance.sendNotification(NoticeConst.SC_CLICKNPC,uint(this._targetId));
      }
      
      private function attackPiratePlayer(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         AppFacade.instance.sendNotification(NoticeConst.CS_PIRATE_ARENA_PLAYER_ATTACK,{"id":this._targetId});
      }
      
      private function attackGuildDefendMonster(param1:Boolean) : void
      {
         this.body.setDir(this.getDir(this.wantNpcPt.x,this.wantNpcPt.y));
         this.moveData.clearCall();
         this.stopWalk();
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_MONSTER_ATTACK,{"id":this._targetId});
      }
      
      public function get isLock() : Boolean
      {
         return this._isLock;
      }
      
      public function set isLock(param1:Boolean) : void
      {
         this._isLock = param1;
      }
      
      override public function initRole(param1:int, param2:int = -1, param3:Array = null, param4:int = -1, param5:int = -1, param6:int = -1) : void
      {
         super.initRole(param1,param2,param3,param4,param5,param6);
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.moveData = new MoveData(this);
         this.moveSpeed = SceneTools.moveSpeed;
      }
      
      public function initHpBar() : void
      {
         this._hpBar = new ProgressBar(UIManager.getUISkin("pro_red_small"),UIManager.getUISkin("pro_bg_small"),80);
      }
      
      public function initArrow() : void
      {
         this._blueArrow = AssetManager.getMc("copy.BlueArrowEffects");
      }
      
      override public function set isDead(param1:Boolean) : void
      {
         super.isDead = param1;
         if(this._hpBar)
         {
            if(param1)
            {
               this._hpBar.filters = [FilterLib.enbaleFilter];
            }
            else
            {
               this._hpBar.filters = [];
            }
         }
      }
      
      override protected function updateNameY(param1:int) : void
      {
         super.updateNameY(param1);
         if(this._hpBar)
         {
            this._hpBar.x = -20;
            this._hpBar.y = param1 + 5;
            if(!this._hpBar.parent)
            {
               this.addChild(this._hpBar);
            }
         }
         if(this._blueArrow)
         {
            this._blueArrow.x = 15;
            this._blueArrow.y = param1 - this.headTag.headBmp.height;
            if(!this._blueArrow.parent)
            {
               this.addChild(this._blueArrow);
               this._blueArrow.play();
            }
         }
      }
      
      public function refreshMyHp() : void
      {
         this._hpBar && this._hpBar.updateProgressByVal(info.townTeamBossHp,info.townTeamBossMaxHp,true);
      }
      
      override public function set inView(param1:Boolean) : void
      {
         super.inView = param1;
         this.body.inView = param1;
      }
      
      public function clearState() : void
      {
         MapLine.instance.isRun && AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
      }
      
      public function moveByKey(param1:Point) : void
      {
         var _loc2_:Node = null;
         var _loc3_:Point = null;
         if(!param1.x && !param1.y)
         {
            if(this._useKeyMove)
            {
               this._useKeyMove = false;
               this.moveData.clear();
               this.clearState();
               AppFacade.instance.sendNotification(NoticeConst.CS_TOWN_MOVE,[SceneVars.me.tx << 16 | SceneVars.me.ty]);
            }
         }
         else if(this.moveData.walkPath.length <= 1 || MapKey.instance.isChange)
         {
            this.clearState();
            this.moveData.clearCall();
            _loc2_ = this.moveData.getLongNode(this.tx,this.ty,param1.x,param1.y);
            if(!_loc2_ || this.moveData.walkPath[0] == _loc2_)
            {
               return;
            }
            this._useKeyMove = true;
            _loc3_ = new Point(_loc2_.x,_loc2_.y);
            SceneVars.control.goCheck(_loc3_);
            this.heroWalk(_loc3_.x,_loc3_.y);
         }
      }
      
      override public function flyTo(param1:int, param2:int) : void
      {
         this.stopWalk();
         this.moveData.clear();
         super.flyTo(param1,param2);
         this.initPosition();
         AppFacade.instance.sendNotification(NoticeConst.TOWN_SMALLMAP_HEROXY,{
            "x":this.x,
            "y":this.y
         });
      }
      
      override public function groupGoTo(param1:int, param2:int) : void
      {
         this.path.push(new Node(param1,param2));
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      public function heroWalk(param1:int, param2:int, param3:Boolean = false) : void
      {
         this.goTo(param1,param2);
         if(param3)
         {
            if(Boolean(this.moveData.walkPath.length) || Boolean(this.moveData.pendingPath.length))
            {
               SceneVars.autoPathText.show();
            }
            else
            {
               SceneVars.autoPathText.hide();
            }
         }
         else
         {
            SceneVars.autoPathText.hide();
         }
      }
      
      override public function goTo(param1:int, param2:int) : void
      {
         SceneVars.scene.checkCloseWin();
         if(!this.moving && this.moveData.startTryCan())
         {
            return;
         }
         if(param1 == this.tx && param2 == this.ty)
         {
            if(this.moveData.callFun_Arrive != null)
            {
               this.moveData.clearPath();
            }
            return;
         }
         var _loc3_:Point = new Point(param1,param2);
         if(Boolean(SceneVars.scene.hinder[param1 + "," + param2]) || !SceneVars.scene.astarTools.testRadius(_radius,new Node(param1,param2)))
         {
            _loc3_ = this.getLastPoint(SceneVars.scene.astarTools.findPath(this.tx,this.ty,param1,param2,true,_radius));
            if(!_loc3_)
            {
               this.moveData.clearCall();
               return;
            }
         }
         if(!SceneVars.scene.astarTools.findPath(this.tx,this.ty,_loc3_.x,_loc3_.y,false,_radius))
         {
            this.moveData.clearCall();
            return;
         }
         SceneVars.isMeMove = true;
         this.moveData.walkPath.length = 0;
         this.moveData.pendingPath = SceneVars.scene.astarTools.Path;
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      override protected function walk() : void
      {
         this.moveData.parsePath();
         if(!this.moveData.walkPath.length)
         {
            if(this.moveData.callFun_Arrive != null)
            {
               this.moveData.callArrive(true);
            }
            else
            {
               this.stopWalk();
               this.checkExit();
            }
            return;
         }
         var _loc1_:Node = this.moveData.walkPath.shift();
         var _loc2_:int = this.getDir(_loc1_.x,_loc1_.y);
         this.setActionAndDir(ActionType.move,_loc2_);
         var _loc3_:int = SceneTools.getMoveTime(_loc1_.x - this.tx,_loc1_.y - this.ty,this.moveSpeed);
         this.resetTilePos(_loc1_.x,_loc1_.y);
         var _loc4_:Point = MapUtil.os_tileToAbs(_loc1_.x,_loc1_.y,moveHelpPoint);
         MoveMax.to(this,_loc3_,_loc4_.x,_loc4_.y,this.resetMapPos,this.walk);
         this.noticeFollow();
         AppFacade.instance.sendNotification(NoticeConst.TOWN_SMALLMAP_HEROGO,{
            "toX":_loc4_.x,
            "toY":_loc4_.y,
            "times":_loc3_
         });
      }
      
      override public function stopWalk() : void
      {
         if(!this.moving)
         {
            return;
         }
         MoveMax.killTweensOf(this);
         this.moving = false;
         this.setAction(ActionType.stop);
         this.moveData.clearPath();
         SceneVars.autoPathText.hide();
      }
      
      protected function resetMapPos() : void
      {
         SceneCamera.isMoving = true;
      }
      
      public function initPosition() : void
      {
         SceneVars.scene.x = Core.absX - this.x >> 0;
         SceneVars.scene.y = Core.absY - this.y >> 0;
         SceneVars.scene.x > 0 && (SceneVars.scene.x = 0);
         SceneVars.scene.y > 0 && (SceneVars.scene.y = 0);
         if(SceneVars.scene.x < Core.stgW - SceneVars.scene.mapWidth)
         {
            SceneVars.scene.x = Core.stgW - SceneVars.scene.mapWidth;
         }
         if(SceneVars.scene.y < Core.stgH - SceneVars.scene.mapHeight)
         {
            SceneVars.scene.y = Core.stgH - SceneVars.scene.mapHeight;
         }
         SceneVars.scene.updateBgPos();
      }
      
      public function findNpc(param1:String, param2:Boolean = false) : void
      {
         if(this.isLock)
         {
            return;
         }
         var _loc3_:XML = XmlManager.npcConf[param1];
         this.wantNpcPt.x = _loc3_.@tx;
         this.wantNpcPt.y = int(_loc3_.@ty) + 1;
         this._targetId = param1;
         this.moveData.callFun_CanTest = this.canSpeakNpc;
         this.moveData.callFun_Arrive = this.speakNpc;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      public function findRandomBoss(param1:int, param2:Boolean, param3:int, param4:int) : void
      {
         if(this.isLock)
         {
            return;
         }
         this.wantNpcPt.x = param3;
         this.wantNpcPt.y = param4 + 1;
         this._targetId = param1.toString();
         this.moveData.callFun_CanTest = this.ifCloseRandomBoss;
         this.moveData.callFun_Arrive = this.attackRandomBoss;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      public function findTownTeamArmy(param1:int, param2:Boolean, param3:int, param4:int) : void
      {
         if(this.isLock)
         {
            return;
         }
         this.wantNpcPt.x = param3;
         this.wantNpcPt.y = param4 + 1;
         this._targetId = param1.toString();
         this.moveData.callFun_CanTest = this.ifCloseTownTeamArmy;
         this.moveData.callFun_Arrive = this.attackTownTeamArmy;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      public function findTownTeamBox(param1:int, param2:Boolean, param3:int, param4:int) : void
      {
         if(this.isLock)
         {
            return;
         }
         this.wantNpcPt.x = param3;
         this.wantNpcPt.y = param4 + 1;
         this._targetId = param1.toString();
         this.moveData.callFun_CanTest = this.ifCloseTownTeamBox;
         this.moveData.callFun_Arrive = this.attackTownTeamBox;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      public function findTownTeamBottle(param1:int, param2:Boolean, param3:int, param4:int) : void
      {
         if(this.isLock)
         {
            return;
         }
         this.wantNpcPt.x = param3;
         this.wantNpcPt.y = param4 + 1;
         this._targetId = param1.toString();
         this.moveData.callFun_CanTest = this.ifCloseTownTeamBottleId;
         this.moveData.callFun_Arrive = this.attackTownTeamBottleId;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      public function findTeleportRole(param1:String, param2:int, param3:int, param4:Boolean = false, param5:int = 0) : void
      {
         if(this.isLock)
         {
            return;
         }
         this._targetId = param1;
         this.wantNpcPt.x = param2;
         this.wantNpcPt.y = param3;
         this._taskId = param5;
         this.moveData.callFun_CanTest = this.canTeleport;
         this.moveData.callFun_Arrive = this.teleport;
         this.heroWalk(param2,param3,param4);
      }
      
      public function findTownTeamFightTeleportRole(param1:String, param2:int, param3:int, param4:Boolean = false) : void
      {
         if(this.isLock)
         {
            return;
         }
         this._targetId = param1;
         this.wantNpcPt.x = param2;
         this.wantNpcPt.y = param3;
         this.moveData.callFun_CanTest = this.canTownTeamFightTeleport;
         this.moveData.callFun_Arrive = this.townTeamFightTeleport;
         this.heroWalk(param2,param3,param4);
      }
      
      public function findPirateArenaPlayer(param1:int, param2:Boolean, param3:int, param4:int) : void
      {
         if(this.isLock)
         {
            return;
         }
         this.wantNpcPt.x = param3;
         this.wantNpcPt.y = param4;
         this._targetId = param1.toString();
         this.moveData.callFun_CanTest = this.ifCloseTownTeamArmy;
         this.moveData.callFun_Arrive = this.attackPiratePlayer;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      public function findGuildDefendBoss(param1:int, param2:Boolean, param3:int, param4:int) : void
      {
         if(this.isLock)
         {
            return;
         }
         this.wantNpcPt.x = param3;
         this.wantNpcPt.y = param4 + 1;
         this._targetId = param1.toString();
         this.moveData.callFun_CanTest = this.ifCloseRandomBoss;
         this.moveData.callFun_Arrive = this.attackGuildDefendMonster;
         this.heroWalk(this.wantNpcPt.x,this.wantNpcPt.y,param2);
      }
      
      override public function dispose() : void
      {
         if(this._blueArrow)
         {
            this._blueArrow.stop();
            this._blueArrow = null;
         }
         this.moveData.dispose();
         super.dispose();
      }
      
      override public function get walkEndNode() : Node
      {
         return new Node(this.tx,this.ty);
      }
      
      override public function setAvatar(param1:int, param2:int = -1, param3:Array = null, param4:int = -1, param5:int = 0) : void
      {
         super.setAvatar(param1,param2,param3,param4,param5);
         showInx = body.ifAvatarExist(PartType.horseHead) ? 11 : 13;
         this.depthChange();
      }
      
      public function isCanAttackPirateArena() : Boolean
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         var _loc2_:Number = Number(SceneVars.me.info.cdEndTime);
         if(_loc2_ - _loc1_ > 0)
         {
            return false;
         }
         var _loc3_:Number = Number(SceneVars.me.info.cdReviveTime);
         if(_loc3_ - _loc1_ > 0)
         {
            return false;
         }
         return true;
      }
      
      public function getWalkPath() : Array
      {
         return this.path;
      }
      
      private function newResetMapPos() : void
      {
         (this.x = this.x >> 0) > Core.absX && this.x < SceneVars.scene.mapWidth - Core.stgW + Core.absX && SceneVars.scene.x != Core.absX - this.x && (SceneVars.scene.x = Core.absX - this.x);
         (this.y = this.y >> 0) > Core.absY && this.y < SceneVars.scene.mapHeight - Core.stgH + Core.absY && SceneVars.scene.y != Core.absY - this.y && (SceneVars.scene.y = Core.absY - this.y);
      }
   }
}

