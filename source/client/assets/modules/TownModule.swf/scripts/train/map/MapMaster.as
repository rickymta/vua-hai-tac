package train.map
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.user.UserData;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.MouseManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.task.autoway.MapLine;
   import game.modules.town.FPSInfoPanel;
   import game.modules.town.MapId;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleUtil;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.movieclip.LoopTimeMovieClip;
   import mmo.utils.dataLoader.model.FrameArray;
   import mx.utils.StringUtil;
   import town.mvc.view.TownImageMediator;
   import town.mvc.view.TownMediator;
   import town.mvc.view.TownPirateArenaMediator;
   import train.SceneVars;
   import train.com.extra.AutoLoadMovie;
   import train.com.extra.MapUtil;
   import train.com.extra.SceneTools;
   import train.map.avatar.ActionType;
   import train.map.avatar.DirType;
   import train.map.avatar.PartType;
   import train.map.com.HeadPane;
   import train.map.enum.StatusType;
   import train.map.npc.NpcRole;
   import train.map.npc.TeleportRole;
   import train.map.npc.TownTeamFightTeleportRole;
   import train.map.player.BaseRole;
   import train.map.player.BossMonster;
   import train.map.player.BottleMonster;
   import train.map.player.BoxAndBossMonsterBoss;
   import train.map.player.BoxMonster;
   import train.map.player.GuildDefendMonster;
   import train.map.player.HeroRole;
   import train.map.player.MyPetRole;
   import train.map.player.MyRole;
   import train.map.player.OthRole;
   import train.map.player.PetRole;
   import train.map.player.PirateArenaPlayer;
   import train.map.player.RandomBossMonster;
   import train.map.player.TownTeamBossMonster;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MapMaster extends MapReader implements IModulePart
   {
      
      public var overThing:IThing;
      
      public var overNpc:NpcRole;
      
      public var showHero:Boolean = true;
      
      public var cameraW:int;
      
      private var _oi:uint;
      
      private var _depthNum:int;
      
      private var _depthKeyCount:int = 8;
      
      private var _heartbeatKey:uint;
      
      private var _isMouseOn:Boolean;
      
      private var _cRect:Rectangle;
      
      private var _randomBossCooling:Sprite;
      
      private var _randomBossCoolingText:Label;
      
      private const fightingTime:int = 3000;
      
      private var _isPirateArenaNone:Boolean = false;
      
      public var showHandle:Function;
      
      public function MapMaster()
      {
         super();
         this._cRect = new Rectangle();
         SceneVars.talkMc = AssetManager.getMc("MCNPCSpeak");
         SceneVars.talkMc.stop();
         SceneVars.shadowImg = AssetManager.getImgData("shadow");
         SceneVars.scene = this;
         StatusType.init();
         this.init();
      }
      
      public function get isLive() : Boolean
      {
         return true;
      }
      
      public function set isLive(param1:Boolean) : void
      {
      }
      
      private function init() : void
      {
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown_Map);
         this.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
         this.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         this.addEventListener(Event.REMOVED_FROM_STAGE,this.removeFromStage);
      }
      
      private function checkShow() : void
      {
         var _loc1_:Rectangle = this.getCameraRect();
         this.testShow(this.dic_Npc,_loc1_,true);
         this.testShow(this.dic_roles,_loc1_,this.showHero);
         this.testShow(this.dic_townTeamElements,_loc1_,true);
         this.testShow(this.dic_guildDefendBoss,_loc1_,true);
         this.testShow(this.dic_exit,_loc1_,true);
      }
      
      private function runHeartbeat(param1:Event) : void
      {
         if(this._oi % 15 == 0)
         {
            this.checkNpcTalk();
         }
         if(this._oi % 7 == 0)
         {
            this._isMouseOn && this.mouseMoveTest();
         }
         if(this._oi % 9 == 0)
         {
            this.checkShow();
         }
         if(this._oi % 2 == 0)
         {
            SceneVars.me.moveByKey(MapKey.instance.keyStatus);
         }
         if(this._depthNum >= this._depthKeyCount)
         {
            this.sortDepth();
            this._depthNum = 0;
         }
         ++this._depthNum;
         ++this._oi;
         SceneVars.camera.run();
      }
      
      private function getCameraRect() : Rectangle
      {
         this._cRect.x = this.x * -1;
         this._cRect.y = this.y * -1;
         this._cRect.width = Core.stgW;
         this._cRect.height = Core.stgH;
         this._cRect.inflate(this.cameraW,0);
         return this._cRect;
      }
      
      private function checkNpcTalk() : void
      {
         var _loc2_:NpcRole = null;
         var _loc3_:NpcRole = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.dic_Npc)
         {
            _loc2_.distance = SceneTools.getPathDistance(SceneVars.me.tx,SceneVars.me.ty,_loc2_.tx,_loc2_.ty);
            _loc1_.push(_loc2_);
         }
         _loc1_.sortOn(["distance"],Array.NUMERIC);
         _loc3_ = _loc1_[0] as NpcRole;
         if(Boolean(_loc3_) && _loc3_.distance > SceneTools.npcTalkLen)
         {
            _loc3_ = null;
         }
         if(!_loc3_)
         {
            if(this.overNpc)
            {
               this.overNpc.showTalkTip(false);
               this.overNpc = null;
            }
         }
         else if(_loc3_ != this.overNpc)
         {
            this.overNpc && this.overNpc.showTalkTip(false);
            this.overNpc = _loc3_;
            this.overNpc.showTalkTip(true);
         }
      }
      
      private function checkShowSingle(param1:IThing, param2:Boolean) : Boolean
      {
         var _loc3_:Rectangle = this.getCameraRect();
         if(param2)
         {
            if(_loc3_.contains(param1.x,param1.y))
            {
               param1.inView = true;
               return true;
            }
            param1.inView = false;
            return false;
         }
         if(!param1.allowHide && _loc3_.contains(param1.x,param1.y))
         {
            param1.inView = true;
            return true;
         }
         param1.inView = false;
         return false;
      }
      
      private function testShow(param1:Object, param2:Rectangle, param3:Boolean) : void
      {
         var _loc4_:IThing = null;
         var _loc5_:IThing = null;
         if(param3)
         {
            for each(_loc4_ in param1)
            {
               if(param2.contains(_loc4_.x,_loc4_.y))
               {
                  if(!_loc4_.inView)
                  {
                     _loc4_.inView = true;
                     this.s_act.addChild(_loc4_ as DisplayObject);
                  }
               }
               else if(_loc4_.inView)
               {
                  this.s_act.removeChild(_loc4_ as DisplayObject);
                  _loc4_.inView = false;
               }
            }
         }
         else
         {
            for each(_loc5_ in param1)
            {
               if(!_loc5_.allowHide && param2.contains(_loc5_.x,_loc5_.y))
               {
                  if(!_loc5_.inView)
                  {
                     _loc5_.inView = true;
                     this.s_act.addChild(_loc5_ as DisplayObject);
                  }
               }
               else if(_loc5_.inView)
               {
                  this.s_act.removeChild(_loc5_ as DisplayObject);
                  _loc5_.inView = false;
               }
            }
         }
      }
      
      private function clickRoleTest() : Boolean
      {
         return this.mouseMoveTest(true);
      }
      
      private function mouseMoveTest(param1:Boolean = false) : Boolean
      {
         var _loc3_:IThing = null;
         var _loc2_:* = int(this.s_act.numChildren - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = this.s_act.getChildAt(_loc2_) as IThing;
            if(_loc3_.hoverTest())
            {
               if(this.overThing != _loc3_)
               {
                  this.overThing && this.overThing.mouseOutHandler();
                  _loc3_.mouseOverHandler();
               }
               this.overThing = _loc3_;
               param1 && this.overThing.mouseClickHandler();
               return true;
            }
            _loc2_--;
         }
         if(this.overThing)
         {
            this.overThing.mouseOutHandler();
            this.overThing = null;
         }
         return false;
      }
      
      private function removeFromStage(param1:Event) : void
      {
         MouseManager.ins.setState(MouseManager.state_none);
      }
      
      private function mouseOut(param1:Event) : void
      {
         this._isMouseOn = false;
         if(this.overThing)
         {
            this.overThing.mouseOutHandler();
            this.overThing = null;
         }
      }
      
      private function mouseOver(param1:Event) : void
      {
         this._isMouseOn = true;
      }
      
      private function mouseDown_Map(param1:MouseEvent) : void
      {
         if(this.locked || SceneVars.me.isLock)
         {
            return;
         }
         var _loc2_:DisplayObject = param1.target as DisplayObject;
         while(true)
         {
            _loc2_ = _loc2_.parent;
            if(_loc2_ == null)
            {
               break;
            }
            if(_loc2_ == this.s_staticUi1)
            {
               return;
            }
         }
         if(this.clickRoleTest())
         {
            return;
         }
         SceneVars.iconClick.play(param1.localX,param1.localY);
         var _loc3_:Point = this.absToTile(param1.localX,param1.localY);
         SceneVars.me.clearState();
         SceneVars.me.moveData.clearCall();
         SceneVars.control.goCheck(_loc3_);
         SceneVars.me.heroWalk(_loc3_.x,_loc3_.y);
      }
      
      private function displayBoss(param1:PlayerInfo) : void
      {
         var _loc2_:int = int(param1.townTeamBossId);
         AppFacade.instance.sendNotification(NoticeConst.TOWN_TEAM_BOX_VIEW_FIGHTING_END,false);
         var _loc3_:String = "townTeamElement_" + PlayerType.teamTownBoss + "_" + _loc2_;
         var _loc4_:String = "townTeamElement_" + PlayerType.teamTownFighting + "_" + _loc2_;
         var _loc5_:TownTeamBossMonster = this.dic_townTeamElements[_loc3_];
         if(_loc5_)
         {
            _loc5_.visible = true;
         }
         var _loc6_:HeroRole = this.dic_roles[param1.townTeamBossFighter.toString()];
         if(_loc6_)
         {
            _loc6_.visible = true;
         }
         this.delOthPlayer(_loc4_);
      }
      
      private function keyUpFps(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.F && Boolean(FPSInfoPanel.curPanel))
         {
            FPSInfoPanel.curPanel.contentTxt = this.getTotalTxt();
         }
      }
      
      private function getTotalTxt() : String
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.dic_exit)
         {
            _loc1_++;
         }
         for each(_loc3_ in this.dic_Npc)
         {
            _loc1_++;
         }
         for each(_loc4_ in this.dic_roles)
         {
            _loc1_++;
         }
         return "NUM:" + _loc1_ + "\nCUR:" + this.s_act.numChildren;
      }
      
      public function show(param1:Object) : void
      {
         if(AppFacade.instance.hasMediator(TownMediator.NAME))
         {
            AppFacade.instance.sendNotification(NoticeConst.TOWM_UNLOCKMOVE);
            return;
         }
         AppFacade.instance.registerMediator(new TownMediator(null,this));
         AppFacade.instance.registerMediator(new TownImageMediator());
         AppFacade.instance.sendNotification(NoticeConst.TOWM_UNLOCKMOVE);
         SceneVars.townId = param1.townId;
         this.initMyRole(param1.townId);
         this.loadMap(param1.townId,param1.tx,param1.ty);
         this.showHandle && this.showHandle(param1);
      }
      
      override protected function loadedComplete() : void
      {
         super.loadedComplete();
         SceneVars.control.enterMap();
         AppFacade.instance.sendNotification(NoticeConst.TOWN_IN);
         SceneVars.me.refreshMyHp();
         SceneVars.me.flyTo(this.logX,this.logY);
         this.addTeleports();
         if(MapLine.instance.isRun)
         {
            MapLine.instance.walkNext();
         }
         if(!SceneVars.me.moving)
         {
            SceneVars.me.correctPoint();
         }
      }
      
      public function initMyRole(param1:int) : void
      {
         var _loc2_:UserData = null;
         var _loc3_:int = 0;
         var _loc4_:MyRole = null;
         var _loc5_:int = 0;
         if(!SceneVars.me)
         {
            GlobalDataManager.instance.heroInfo.uniqueId = GlobalDataManager.instance.heroInfo.uid.toString();
            _loc2_ = MainData.getInstance().userData;
            _loc3_ = _loc2_.show_vip != 1 ? 0 : int(_loc2_.vip);
            GlobalDataManager.instance.heroInfo.vip = _loc3_;
            _loc4_ = new MyRole();
            _loc4_.canHide = false;
            _loc4_.head.setTxtColor(HeadPane.MyNameColor);
            _loc4_.info = GlobalDataManager.instance.heroInfo as PlayerInfo;
            if(param1 == MapId.pirateArenaMapId)
            {
               _loc4_.initHpBar();
               _loc4_.initArrow();
               MapId.curMapId = param1;
               _loc4_.initRole(_loc4_.info.typeid,_loc4_.info.roleTemplateID,_loc4_.info.dress,-1,-1);
            }
            else
            {
               _loc4_.initRole(_loc4_.info.typeid,_loc4_.info.roleTemplateID,_loc4_.info.dress,-1,-1,_loc4_.info.horseId);
               _loc5_ = int(MainData.getInstance().userData.elvesinfo.elveTid);
               this.initOtherAvatar(_loc4_,null,false,_loc5_);
            }
            SceneVars.me = _loc4_;
            this.s_act.addChild(SceneVars.me);
         }
      }
      
      protected function sortDepth() : void
      {
         var _loc2_:Object = null;
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         for each(_loc2_ in willSort)
         {
            if(++_loc1_ > 1)
            {
               break;
            }
         }
         if(!_loc1_)
         {
            return;
         }
         this.sortArr.sortOn(["inx"],Array.NUMERIC);
         if(_loc1_ == 1)
         {
            _loc4_ = this.sortArr.indexOf(_loc2_);
            if(this.s_act.getChildAt(_loc4_) != _loc2_)
            {
               this.s_act.setChildIndex(_loc2_ as DisplayObject,_loc4_);
            }
         }
         else
         {
            _loc5_ = 0;
            while(_loc5_ < this.sortArr.length)
            {
               _loc3_ = this.sortArr[_loc5_];
               if(this.willSort[_loc3_])
               {
                  if(this.s_act.getChildAt(_loc5_) != _loc3_)
                  {
                     this.s_act.setChildIndex(_loc3_,_loc5_);
                  }
               }
               _loc5_++;
            }
         }
         this.willSort = new Dictionary();
      }
      
      public function addDepthChange(param1:DisplayObject) : void
      {
         willSort[param1] = param1;
      }
      
      public function nowSortDepth() : void
      {
         this._depthNum = this._depthKeyCount;
      }
      
      public function addSort(param1:DisplayObject) : void
      {
         this.sortArr.push(param1);
         willSort[param1] = param1;
      }
      
      public function delSort(param1:DisplayObject) : void
      {
         this.sortArr.splice(sortArr.indexOf(param1),1);
         delete willSort[param1];
      }
      
      override public function runHandler() : void
      {
         Core.frameCenter.frameSource.addEventListener(Event.ENTER_FRAME,this.runHeartbeat,false,-1);
         this._oi = 1;
         this._depthNum = 0;
         MapKey.instance.init(Core.stg);
         Core.stg.addEventListener(KeyboardEvent.KEY_UP,this.keyUpFps);
      }
      
      override public function stopHandler() : void
      {
         this.overThing = null;
         this.overNpc = null;
         Core.frameCenter.frameSource.removeEventListener(Event.ENTER_FRAME,this.runHeartbeat);
         MapKey.instance.clear();
         Core.stg.removeEventListener(KeyboardEvent.KEY_UP,this.keyUpFps);
      }
      
      public function tryTalkNpc() : void
      {
         if(!this.overNpc)
         {
            return;
         }
         if(this.overNpc.inView)
         {
            if(SceneTools.chkPathDistance(SceneVars.me.tx,SceneVars.me.ty,this.overNpc.tx,this.overNpc.ty,SceneTools.npcTalkLen))
            {
               SceneVars.me.findNpc(this.overNpc.npcid);
            }
         }
      }
      
      public function addedAvatar(param1:PlayerInfo) : void
      {
         if(Boolean(this.dic_roles[param1.uniqueId]) || Boolean(this.dic_Npc[param1.uniqueId]) || Boolean(this.dic_townTeamElements[param1.uniqueId]) || Boolean(this.dic_guildDefendBoss[param1.uniqueId]))
         {
            return;
         }
         switch(param1.type)
         {
            case PlayerType.human:
               this.addOtherRole(param1);
               break;
            case PlayerType.pet:
               this.addPetRole(param1);
               break;
            case PlayerType.npc:
               this.addNpc(param1);
               break;
            case PlayerType.boss:
               this.addBoss(param1);
               break;
            case PlayerType.bottle:
            case PlayerType.box:
            case PlayerType.teamTownBoss:
            case PlayerType.teamTownTeleport:
            case PlayerType.teamTownFighting:
               this.addElement(param1);
               break;
            case PlayerType.randomBoss:
               this.addRandomBoss(param1);
               break;
            case PlayerType.PIRATE_ARENA:
               this.addPirateArenaOtherRole(param1);
               break;
            case PlayerType.GUILD_DEFEND_BOSS:
               this.addGuildDefendMonster(param1);
         }
      }
      
      public function updateAvatar(param1:Object, param2:Object) : void
      {
         var _loc3_:String = null;
         for(_loc3_ in param2)
         {
            param1.setAvatar(int(_loc3_),param2[_loc3_]);
         }
      }
      
      public function initOtherAvatar(param1:Object, param2:PlayerInfo = null, param3:Boolean = false, param4:int = 0) : void
      {
         param2 = param1.info;
         !param2 && (param2);
         if(param2.horseId != -1)
         {
            (param1 as HeroRole).setAvatar(PartType.horseHead,param2.horseId,param2.dress,param2.roleTemplateID);
         }
         if(param4 > 0)
         {
            (param1 as HeroRole).setAvatar(PartType.spiritId,param2.horseId,param2.dress,param2.roleTemplateID,param4);
         }
      }
      
      public function addStatus(param1:String, param2:int) : void
      {
         var _loc3_:HeroRole = this.getPlayerById(param1);
         if(!_loc3_)
         {
            return;
         }
         if(_loc3_.hasStatus(param2))
         {
            return;
         }
         var _loc4_:AutoLoadMovie = new AutoLoadMovie();
         var _loc5_:EffectData = StatusType.getEffectData(param2);
         _loc4_.setUrl(_loc5_.url);
         _loc3_.addEffect(_loc4_,_loc5_.seatType,param2);
         _loc4_.play();
      }
      
      public function delStatus(param1:String, param2:int) : void
      {
         var _loc3_:HeroRole = this.getPlayerById(param1);
         if(!_loc3_)
         {
            return;
         }
         _loc3_.delEffect(null,param2);
      }
      
      public function addTips(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:HeroRole = this.getPlayerById(param1);
         if(!_loc4_)
         {
            return;
         }
         TipsManager.showTips(_loc4_,param2,param3);
      }
      
      public function addNpc(param1:PlayerInfo) : void
      {
         var _loc2_:NpcRole = new NpcRole();
         _loc2_.info = param1;
         _loc2_.init();
         _loc2_.flyTo(param1.tx,param1.ty);
         _loc2_.y -= 6;
         this.dic_Npc[param1.uniqueId] = _loc2_;
         this.dic_NpcData[param1.tx + "," + param1.ty] = param1.uid;
         if(this.checkShowSingle(_loc2_,true))
         {
            this.s_act.addChild(_loc2_);
         }
      }
      
      public function addOtherRole(param1:PlayerInfo) : void
      {
         var _loc2_:OthRole = new OthRole();
         _loc2_.info = param1;
         _loc2_.head.setTxtColor(HeadPane.OthNameColor);
         _loc2_.initRole(param1.typeid,param1.roleTemplateID,param1.dress);
         this.dic_roles[param1.uniqueId] = _loc2_;
         _loc2_.flyTo(param1.tx,param1.ty);
         if(this.checkShowSingle(_loc2_,this.showHero))
         {
            this.s_act.addChild(_loc2_);
         }
         if(SceneVars.isFeast)
         {
            this.addStatus(param1.uniqueId,StatusType.sit);
         }
         if(param1.horseId != -1)
         {
            _loc2_.setAvatar(PartType.horseHead,param1.horseId,param1.dress,param1.roleTemplateID);
         }
         if(param1.spiritId > 0)
         {
            _loc2_.setAvatar(PartType.spiritId,param1.horseId,param1.dress,param1.roleTemplateID,param1.spiritId);
         }
      }
      
      public function addPetRole(param1:PlayerInfo) : void
      {
         var _loc2_:PetRole = null;
         if(param1.ownerId == SceneVars.me.info.uid)
         {
            _loc2_ = new MyPetRole();
            _loc2_.canHide = false;
            _loc2_.head.setTxtColor(HeadPane.MyPetColor);
            _loc2_.info = param1;
            MyPetRole(_loc2_).followMinLen = SceneTools.myFollowMinLen * param1.petDistance;
            MyPetRole(_loc2_).followMaxLen = SceneTools.followLen * param1.petDistance;
            _loc2_.startFollow(SceneVars.me);
            SceneVars.mypetId = param1.uniqueId;
            _loc2_.initPet(param1.typeid);
            _loc2_.isDead = SceneVars.me.isDead;
            SceneVars.me.noticeFollowSpeed(SceneVars.me.moveSpeed);
         }
         else
         {
            _loc2_ = new PetRole();
            _loc2_.head.setTxtColor(HeadPane.OthPetColor);
            _loc2_.info = param1;
            _loc2_.initPet(param1.typeid);
         }
         this.dic_roles[param1.uniqueId] = _loc2_;
         _loc2_.flyTo(param1.tx,param1.ty);
         if(this.checkShowSingle(_loc2_,this.showHero))
         {
            this.s_act.addChild(_loc2_);
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
      
      public function addBoss(param1:PlayerInfo) : void
      {
         var _loc2_:BossMonster = new BossMonster();
         _loc2_.info = param1;
         _loc2_.canHide = false;
         _loc2_.initRole(param1.typeid,param1.roleTemplateID,param1.dress);
         this.dic_roles[param1.uniqueId] = _loc2_;
         _loc2_.flyTo(param1.tx,param1.ty);
         if(this.checkShowSingle(_loc2_,this.showHero))
         {
            this.s_act.addChild(_loc2_);
         }
         if(SceneVars.isFeast)
         {
            this.addStatus(param1.uniqueId,StatusType.sit);
         }
      }
      
      public function addElement(param1:PlayerInfo) : void
      {
         var _loc3_:BaseRole = null;
         var _loc4_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         var _loc8_:XML = null;
         var _loc9_:String = null;
         var _loc10_:TownTeamBossMonster = null;
         var _loc11_:HeroRole = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:LoopTimeMovieClip = null;
         var _loc17_:Point = null;
         var _loc2_:int = int(param1.type);
         var _loc5_:int = DirType.left;
         switch(_loc2_)
         {
            case PlayerType.bottle:
               _loc3_ = new BottleMonster();
               _loc4_ = ActionType.stop;
               break;
            case PlayerType.box:
               _loc6_ = XmlManager.abyss_triggerHash[param1.townTeamBoxId];
               _loc3_ = new BoxMonster(param1.townTeamBoxId,true,_loc6_.@name);
               _loc4_ = ActionType.action3;
               (_loc3_ as BoxMonster).clickState = param1.elementState;
               break;
            case PlayerType.teamTownBoss:
               _loc7_ = XmlManager.abyss_enemyanchorHash[param1.townTeamBossId];
               _loc3_ = new TownTeamBossMonster(param1.townTeamBossId,true,_loc7_.@armyName);
               (_loc3_ as TownTeamBossMonster).bitState = param1.elementState;
               _loc4_ = ActionType.action4;
               break;
            case PlayerType.teamTownTeleport:
               _loc8_ = XmlManager.abyss_TeleportHash[param1.townTeamTeleportId];
               _loc3_ = new TownTeamFightTeleportRole();
               (_loc3_ as TownTeamFightTeleportRole).typeid = param1.typeid;
               (_loc3_ as TownTeamFightTeleportRole).teleportId = param1.townTeamTeleportId.toString();
               _loc5_ = DirType.right;
               break;
            case PlayerType.teamTownFighting:
               _loc3_ = new TownTeamBossMonster(param1.townTeamBossId,false,"");
               _loc3_.typeid = 200;
               param1.typeid = 200;
               param1.type = PlayerType.teamTownFighting;
               _loc4_ = ActionType.action5;
               _loc5_ = DirType.right;
               _loc9_ = "townTeamElement_" + PlayerType.teamTownBoss + "_" + param1.townTeamBossId;
               _loc10_ = this.dic_townTeamElements[_loc9_];
               if(_loc10_)
               {
                  _loc10_.visible = false;
               }
               _loc11_ = this.dic_roles[param1.townTeamBossFighter.toString()];
               if(_loc11_)
               {
                  _loc11_.visible = false;
               }
               setTimeout(this.displayBoss,this.fightingTime,param1);
         }
         _loc3_.canHide = false;
         if(_loc3_ is OthRole)
         {
            (_loc3_ as OthRole).info = param1;
            (_loc3_ as OthRole).initRole(param1.typeid,param1.roleTemplateID,param1.dress,_loc4_,_loc5_);
         }
         else if(_loc3_ is TownTeamFightTeleportRole)
         {
            (_loc3_ as TownTeamFightTeleportRole).init();
         }
         if(_loc2_ == PlayerType.teamTownTeleport)
         {
            _loc12_ = 3 >> 1;
            _loc13_ = param1.tx - _loc12_;
            _loc14_ = param1.tx - _loc12_;
            while(_loc14_ <= param1.tx + _loc12_)
            {
               _loc15_ = param1.ty - _loc12_;
               while(_loc15_ <= param1.ty + _loc12_)
               {
                  this.dic_hitTownTeamTeleportExit[_loc14_ + "," + _loc15_] = param1.townTeamTeleportId;
                  _loc15_++;
               }
               _loc14_++;
            }
         }
         this.dic_townTeamElements[param1.uniqueId] = _loc3_;
         if(this.chechkMsgObj(_loc3_))
         {
            townTeamMsgObj.push(_loc3_);
         }
         _loc3_.flyTo(param1.tx,param1.ty);
         if(this.checkShowSingle(_loc3_,this.showHero))
         {
            this.s_act.addChild(_loc3_);
         }
         if(SceneVars.isFeast)
         {
            this.addStatus(param1.uniqueId,StatusType.sit);
         }
         this.nowSortDepth();
         if(false && Boolean(param1.bornPlayEffect))
         {
            _loc3_.visible = false;
            _loc16_ = new LoopTimeMovieClip(AssetManager.getMc("role_transform_animation"),"TownTeamBossBorn");
            _loc16_.para = _loc3_;
            _loc17_ = MapUtil.os_tileToAbs(param1.tx,param1.ty);
            this.x = _loc17_.x;
            this.y = _loc17_.y;
            _loc16_.x = _loc17_.x;
            _loc16_.y = _loc17_.y;
            _loc16_.mouseChildren = false;
            _loc16_.mouseEnabled = false;
            _loc16_.addEventListener("TownTeamBossBorn",this.onTownTeamBossBornEnd);
            this.s_act.addChild(_loc16_);
         }
      }
      
      public function addRandomBoss(param1:PlayerInfo) : void
      {
         var _loc2_:BaseRole = null;
         var _loc3_:int = 0;
         if(this.dic_townTeamElements[param1.uid])
         {
            return;
         }
         var _loc4_:int = DirType.left;
         var _loc5_:String = param1.name;
         param1.name = "";
         _loc2_ = new RandomBossMonster(param1.randomBossId,false,_loc5_);
         _loc3_ = ActionType.action4;
         _loc2_.canHide = false;
         (_loc2_ as OthRole).info = param1;
         (_loc2_ as OthRole).initRole(param1.typeid,param1.roleTemplateID,param1.dress,_loc3_,_loc4_);
         this.dic_townTeamElements[param1.uid] = _loc2_;
         if(this.chechkMsgObj(_loc2_))
         {
            townTeamMsgObj.push(_loc2_);
         }
         _loc2_.flyTo(param1.tx,param1.ty);
         if(this.checkShowSingle(_loc2_,this.showHero))
         {
            this.s_act.addChild(_loc2_);
         }
         if(SceneVars.isFeast)
         {
            this.addStatus(param1.uniqueId,StatusType.sit);
         }
         this.nowSortDepth();
      }
      
      public function addPirateArenaOtherRole(param1:PlayerInfo) : void
      {
         var _loc2_:PirateArenaPlayer = new PirateArenaPlayer();
         _loc2_.info = param1;
         _loc2_.head.setTxtColor(HeadPane.OthNameColor);
         _loc2_.initRole(param1.typeid,param1.roleTemplateID,param1.dress);
         this.dic_roles[param1.uniqueId] = _loc2_;
         _loc2_.flyTo(param1.tx,param1.ty);
         if(this.checkShowSingle(_loc2_,this.showHero))
         {
            this.s_act.addChild(_loc2_);
         }
         if(SceneVars.isFeast)
         {
            this.addStatus(param1.uniqueId,StatusType.sit);
         }
         _loc2_.refHp();
      }
      
      public function addGuildDefendMonster(param1:PlayerInfo) : void
      {
         if(MainData.getInstance().guildDefendData.isAutoState)
         {
            return;
         }
         if(MapId.curMapId != MapId.clubMapId)
         {
            return;
         }
         if(this.dic_guildDefendBoss[param1.uniqueId])
         {
            return;
         }
         if(param1.townTeamBossHp <= 0)
         {
            return;
         }
         var _loc2_:GuildDefendMonster = new GuildDefendMonster();
         _loc2_.info = param1;
         _loc2_.canHide = false;
         var _loc3_:int = ActionType.action4;
         _loc2_.initRole(param1.typeid,param1.roleTemplateID,param1.dress,_loc3_,DirType.left);
         _loc2_.flyTo(param1.tx,param1.ty);
         _loc2_.updateHp();
         this.dic_guildDefendBoss[param1.uniqueId] = _loc2_;
         if(this.checkShowSingle(_loc2_,this.showHero))
         {
            this.s_act.addChild(_loc2_);
         }
         if(SceneVars.isFeast)
         {
            this.addStatus(param1.uniqueId,StatusType.sit);
         }
         this.nowSortDepth();
      }
      
      public function delAllRandomBoss() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this.dic_townTeamElements)
         {
            this.delOthPlayer(_loc1_);
         }
      }
      
      protected function onTownTeamBossBornEnd(param1:Event) : void
      {
         (param1.currentTarget as LoopTimeMovieClip).removeEventListener("TownTeamBossBorn",this.onTownTeamBossBornEnd);
         ((param1.currentTarget as LoopTimeMovieClip).para as BaseRole).visible = true;
      }
      
      private function chechkMsgObj(param1:*) : Boolean
      {
         if(!(param1 is BoxAndBossMonsterBoss))
         {
            return false;
         }
         if((param1 as BoxAndBossMonsterBoss).info.type == PlayerType.teamTownFighting)
         {
            return false;
         }
         if(param1 is BoxMonster && (param1 as BoxMonster).clickState > 2)
         {
            return false;
         }
         return true;
      }
      
      public function showElementTalk() : void
      {
         var _loc1_:int = 0;
         var _loc2_:* = undefined;
      }
      
      public function changeTownTeamBossState(param1:String, param2:int) : void
      {
         var _loc3_:TownTeamBossMonster = this.dic_townTeamElements[param1];
         if(!_loc3_)
         {
            return;
         }
         _loc3_.info.townTeamBossHp = param2;
         _loc3_.refHp();
      }
      
      public function changeTownTeamBossView(param1:String, param2:Boolean) : void
      {
         var _loc3_:TownTeamBossMonster = this.dic_townTeamElements[param1];
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:int = param2 ? ActionType.action5 : ActionType.action4;
         _loc3_.setAction(_loc4_);
      }
      
      public function changeTownTeamBoxState(param1:String, param2:int) : void
      {
         var _loc3_:BoxMonster = this.dic_townTeamElements[param1];
         if(!_loc3_)
         {
            return;
         }
         _loc3_.clickState = param2;
      }
      
      public function changeTownTeamBoxView(param1:String, param2:Boolean) : void
      {
         var _loc3_:BoxMonster = this.dic_townTeamElements[param1];
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:int = param2 ? ActionType.action2 : ActionType.action3;
         _loc3_.setAction(_loc4_);
      }
      
      public function addTeleports() : void
      {
         var item:XML = null;
         var teleport:TeleportRole = null;
         var sx:int = 0;
         var sy:int = 0;
         var radius:int = 0;
         var startX:int = 0;
         var i:int = 0;
         var j:int = 0;
         for each(item in XmlManager.teleportConf.elements().(@mapid == this.mapId))
         {
            if(!(int(item.@type) == 3 && !MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step47)))
            {
               if(!this.dic_exit[int(item.@id)])
               {
                  teleport = new TeleportRole();
                  teleport.teleportId = item.@id;
                  teleport.typeid = int(item.@typeid);
                  teleport.init();
                  teleport.flyTo(item.@tx,item.@ty);
                  if(this.checkShowSingle(teleport,true))
                  {
                     this.s_act.addChild(teleport);
                  }
                  this.dic_exit[teleport.teleportId] = teleport;
                  sx = int(item.@tx);
                  sy = int(item.@ty);
                  radius = 3 >> 1;
                  startX = sx - radius;
                  i = sx - radius;
                  while(i <= sx + radius)
                  {
                     j = sy - radius;
                     while(j <= sy + radius)
                     {
                        this.dic_hitexit[i + "," + j] = item.@id;
                        j++;
                     }
                     i++;
                  }
               }
            }
         }
      }
      
      public function addTownTeamFightTeleports(param1:int) : void
      {
         var item:XML = null;
         var teleport:TownTeamFightTeleportRole = null;
         var sx:int = 0;
         var sy:int = 0;
         var radius:int = 0;
         var startX:int = 0;
         var i:int = 0;
         var j:int = 0;
         var id:int = param1;
         item = XmlManager.abyss_Teleport.elements().(@id == id)[0];
         teleport = new TownTeamFightTeleportRole();
         teleport.teleportId = item.@id;
         teleport.typeid = int(item.@typeid);
         teleport.init();
         teleport.flyTo(item.@tx,item.@ty);
         if(this.checkShowSingle(teleport,true))
         {
            this.s_act.addChild(teleport);
         }
         this.dic_exit[teleport.typeid] = teleport;
         sx = int(item.@tx);
         sy = int(item.@ty);
         radius = 3 >> 1;
         startX = sx - radius;
         i = sx - radius;
         while(i <= sx + radius)
         {
            j = sy - radius;
            while(j <= sy + radius)
            {
               this.dic_hitexit[i + "," + j] = item.@id;
               j++;
            }
            i++;
         }
      }
      
      public function absToTile(param1:int, param2:int) : Point
      {
         return MapUtil.os_absTotile(param1,param2);
      }
      
      public function tileToAbs(param1:int, param2:int) : Point
      {
         return MapUtil.os_tileToAbs(param1,param2);
      }
      
      public function updateNPCHeader(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:NpcRole = null;
         for(_loc2_ in param1)
         {
            _loc3_ = this.dic_Npc[_loc2_] as NpcRole;
            if(_loc3_)
            {
               _loc3_.updateHeader();
            }
         }
      }
      
      public function othMove(param1:String, param2:Array) : void
      {
         if(param1 == SceneVars.me.info.uniqueId)
         {
            return;
         }
         var _loc3_:HeroRole = SceneVars.scene.getPlayerById(param1);
         if(!_loc3_)
         {
            return;
         }
         _loc3_.goToLine(param2);
      }
      
      public function getNPCForId(param1:String) : NpcRole
      {
         return this.dic_Npc[param1];
      }
      
      public function getPlayerById(param1:String) : HeroRole
      {
         return this.dic_roles[param1];
      }
      
      public function flyTo(param1:String, param2:int, param3:int) : void
      {
         if(param1 == SceneVars.me.info.uniqueId)
         {
            SceneVars.me.flyTo(param2,param3);
            SceneVars.me.correctPoint();
            SceneVars.me.clearState();
            return;
         }
         var _loc4_:HeroRole = this.dic_roles[param1];
         if(_loc4_)
         {
            _loc4_.flyTo(param2,param3);
         }
      }
      
      public function delOthPlayer(param1:String) : void
      {
         var _loc6_:int = 0;
         var _loc2_:HeroRole = this.dic_roles[param1];
         if(_loc2_)
         {
            _loc2_.parent && this.s_act.removeChild(_loc2_);
            delete this.dic_roles[param1];
            _loc2_.dispose();
            return;
         }
         var _loc3_:NpcRole = this.dic_Npc[param1];
         if(_loc3_)
         {
            delete this.dic_NpcCache[param1];
            _loc3_.parent && this.s_act.removeChild(_loc3_);
            delete this.dic_Npc[param1];
            _loc3_.dispose();
            return;
         }
         var _loc4_:BaseRole = this.dic_townTeamElements[param1];
         if(_loc4_)
         {
            _loc4_.parent && this.s_act.removeChild(_loc4_);
            delete this.dic_townTeamElements[param1];
            _loc6_ = townTeamMsgObj.indexOf(_loc4_);
            _loc6_ != -1 && townTeamMsgObj.splice(_loc6_,1);
            _loc4_.dispose();
            return;
         }
         var _loc5_:BaseRole = this.dic_guildDefendBoss[param1];
         if(_loc5_)
         {
            _loc5_.parent && this.s_act.removeChild(_loc5_);
            delete this.dic_guildDefendBoss[param1];
            _loc5_.dispose();
            return;
         }
      }
      
      public function showRandomBossCooling(param1:Boolean, param2:int) : void
      {
         var _cdBtn:ImgButton = null;
         var ifShow:Boolean = param1;
         var time:int = param2;
         if(!ifShow || time <= 0)
         {
            this._randomBossCooling && this._randomBossCooling.parent && this._randomBossCooling.parent.removeChild(this._randomBossCooling);
            this._randomBossCooling = null;
            this._randomBossCoolingText = null;
            return;
         }
         if(ifShow && !this._randomBossCooling)
         {
            this.s_staticUi1.addChild(this._randomBossCooling = new Sprite());
            this._randomBossCooling.addChild(this._randomBossCoolingText = new Label("",new TextFormat("Verdana",12,ColorLib.color_48B0F0)));
            this._randomBossCooling.x = (Core.stgW >> 1) - 40;
            this._randomBossCooling.y = (Core.stgW >> 1) - 450;
            _cdBtn = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
            this._randomBossCooling.addChild(_cdBtn);
            _cdBtn.x = 90;
            _cdBtn.y = 3;
            _cdBtn.addEventListener(MouseEvent.CLICK,function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.RANDOM_BOSS_CLEAR_CD);
            });
         }
         this._randomBossCoolingText.text = StringUtil.substitute(Globalization.getString("randomBoss.2"),time);
      }
      
      public function updatePirateAttack(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:PirateArenaPlayer = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = int(PirateArenaManager.instance.pirateArenaUid);
            if(_loc2_.uid == _loc3_)
            {
               SceneVars.me.refreshMyHp();
               SceneVars.control.attackPiratePlayerCd(SceneVars.me.info.cdReviveTime);
            }
            else
            {
               _loc4_ = dic_roles[_loc2_.uid];
               if(_loc4_)
               {
                  _loc4_.info.townTeamBossHp = _loc2_.curHp;
                  _loc4_.info.townTeamBossMaxHp = _loc2_.maxHp;
                  _loc4_.info.cdEndTime = TimeManager.setTimezoneOffset(_loc2_.attackCd * 1000).time;
                  _loc4_.info.cdReviveTime = TimeManager.setTimezoneOffset(_loc2_.deathCd * 1000).time;
                  _loc4_.refHp();
               }
            }
         }
         if(SceneVars.isHideCdPlayer)
         {
            this.hidePiratePlayerByCd();
         }
         else
         {
            this.showPiratePlayerByCd();
         }
      }
      
      public function showPiratePlayerByCd() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:HeroRole = null;
         for(_loc1_ in this.dic_roles)
         {
            _loc2_ = dic_roles[_loc1_];
            if(_loc2_)
            {
               if(!_loc2_.visible)
               {
                  if(!(_loc2_ as PirateArenaPlayer).isShow)
                  {
                     (_loc2_ as PirateArenaPlayer).isShow = true;
                     _loc2_.visible = true;
                  }
               }
            }
         }
      }
      
      public function hidePiratePlayerByCd() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:HeroRole = null;
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         for(_loc2_ in this.dic_roles)
         {
            _loc3_ = dic_roles[_loc2_];
            if(SceneVars.me.info.uid != _loc3_.info.uid)
            {
               if(_loc3_.info.cdReviveTime - _loc1_ <= 0)
               {
                  if(_loc3_.info.cdEndTime - _loc1_ > 0)
                  {
                     _loc3_.visible = false;
                     (_loc3_ as PirateArenaPlayer).isShow = false;
                  }
               }
            }
         }
      }
      
      public function pirateOtherPlayerClearCd(param1:int) : void
      {
         var _loc2_:PirateArenaPlayer = dic_roles[param1];
         if(!_loc2_)
         {
            return;
         }
         _loc2_.onReviveCountTimerHandler(null);
      }
      
      public function pirateInspireBlood(param1:Object) : void
      {
         var _loc3_:PirateArenaPlayer = null;
         var _loc2_:int = int(PirateArenaManager.instance.pirateArenaUid);
         if(_loc2_ == param1.uid)
         {
            GlobalDataManager.instance.heroInfo.townTeamBossHp = param1.curHp;
            GlobalDataManager.instance.heroInfo.townTeamBossMaxHp = param1.maxHp;
         }
         else
         {
            _loc3_ = dic_roles[param1.uid];
            if(!_loc3_)
            {
               return;
            }
            _loc3_.info.townTeamBossHp = param1.curHp;
            _loc3_.info.townTeamBossMaxHp = param1.maxHp;
         }
      }
      
      public function resetPiratePlayerCdTime(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:PirateArenaPlayer = null;
         var _loc5_:Object = null;
         var _loc2_:int = int(PirateArenaManager.instance.pirateArenaUid);
         for(_loc3_ in param1)
         {
            if(_loc2_ == int(_loc3_))
            {
               GlobalDataManager.instance.heroInfo.townTeamBossHp = param1.curHp;
               GlobalDataManager.instance.heroInfo.townTeamBossMaxHp = param1.maxHp;
               GlobalDataManager.instance.heroInfo.cdEndTime = TimeManager.setTimezoneOffset(param1.attackCd * 1000).time;
               GlobalDataManager.instance.heroInfo.cdReviveTime = TimeManager.setTimezoneOffset(param1.deathCd * 1000).time;
               SceneVars.me.refreshMyHp();
            }
            else
            {
               _loc4_ = dic_roles[_loc3_];
               if(_loc4_)
               {
                  _loc5_ = param1[_loc3_];
                  _loc4_.info.townTeamBossHp = _loc5_.curHp;
                  _loc4_.info.townTeamBossMaxHp = _loc5_.maxHp;
                  _loc4_.info.cdEndTime = TimeManager.setTimezoneOffset(_loc5_.attackCd * 1000).time;
                  _loc4_.info.cdReviveTime = TimeManager.setTimezoneOffset(_loc5_.deathCd * 1000).time;
                  _loc4_.refHp();
               }
            }
         }
      }
      
      public function assginAttactPlayer(param1:int) : void
      {
         if(SceneVars.me.info.uid == param1)
         {
            return;
         }
         var _loc2_:int = int(PirateArenaManager.instance.pirateArenaUid);
         if(_loc2_ == param1)
         {
            return;
         }
         var _loc3_:PirateArenaPlayer = dic_roles[param1];
         if(!_loc3_ || !_loc3_.visible)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pirateArena.9"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc4_:Boolean = _loc3_.isCanAttack();
         if(_loc4_)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PIRATE_ARENA_PLAYER_ATTACK,{"id":_loc3_.info.uid});
         }
      }
      
      public function findRoleAutoAttack() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:HeroRole = null;
         if(!PirateArenaManager.isAutoAttack)
         {
            return;
         }
         if(!SceneVars.me.isCanAttackPirateArena())
         {
            return;
         }
         var _loc1_:int = int(PirateArenaManager.instance.pirateArenaUid);
         for(_loc2_ in this.dic_roles)
         {
            _loc3_ = dic_roles[_loc2_];
            if(_loc3_ is MyRole)
            {
               this._isPirateArenaNone = true;
            }
            else if(_loc1_ == _loc3_.info.uid)
            {
               this._isPirateArenaNone = true;
            }
            else if(SceneVars.me.info.uid == _loc3_.info.uid)
            {
               this._isPirateArenaNone = true;
            }
            else
            {
               if(PirateArenaPlayer(_loc3_).isCanAutoAttack())
               {
                  this.assginAttactPlayer(_loc3_.info.uid);
                  this._isPirateArenaNone = false;
                  break;
               }
               this._isPirateArenaNone = true;
            }
         }
         if(this._isPirateArenaNone)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PIRATE_ARENA_AUTO_TIMER,true);
         }
      }
      
      public function updateGuildDefendMyState() : void
      {
         var _loc1_:Number = Number(MainData.getInstance().guildData.fight_cd_time);
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Number = Number(TimeManager.getDiffTime(_loc2_,_loc1_));
         SceneVars.me.isDead = _loc3_ > 0;
      }
      
      public function updateGuildDefendMonster(param1:String, param2:int, param3:int) : void
      {
         var _loc4_:GuildDefendMonster = dic_guildDefendBoss[param1];
         if(!_loc4_)
         {
            return;
         }
         if(param2 > _loc4_.info.townTeamBossHp || param3 > _loc4_.info.townTeamBossMaxHp)
         {
            return;
         }
         _loc4_.info.townTeamBossHp = param2;
         _loc4_.info.townTeamBossMaxHp = param3;
         _loc4_.updateHp();
         if(param2 <= 0)
         {
            this.delOthPlayer(param1);
         }
      }
      
      public function delAllGuildDefendBoss() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this.dic_guildDefendBoss)
         {
            this.delOthPlayer(_loc1_);
         }
      }
      
      public function stageResize() : void
      {
         SceneVars.camera.stageResize();
      }
      
      public function checkCloseWin() : void
      {
         ModuleUtil.checkAutoCloseWin();
      }
      
      public function close() : void
      {
         SceneVars.control.close();
         AppFacade.instance.sendNotification(NoticeConst.TOWN_UPDATEPOS,{
            "mapid":this.mapId,
            "tx":SceneVars.me.tx,
            "ty":SceneVars.me.ty
         });
         SceneVars.isFeast = false;
         this._isPirateArenaNone = false;
         AppFacade.instance.removeMediator(TownMediator.NAME);
         AppFacade.instance.removeMediator(TownPirateArenaMediator.NAME);
         AppFacade.instance.removeMediator(TownImageMediator.NAME);
         this.clearMap();
         this.clearMe();
         FrameArray.freeIdle();
      }
      
      public function dispose() : void
      {
      }
   }
}

