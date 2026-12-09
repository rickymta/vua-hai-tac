package train.map.player
{
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import game.data.town.MountInfo;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.modules.town.MapId;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.filter.TransFormLib;
   import mmo.ui.control.UISprite;
   import train.SceneVars;
   import train.com.extra.BitmapMovie;
   import train.com.extra.SceneTools;
   import train.com.extra.moveUtils.MoveMax;
   import train.map.IFollower;
   import train.map.MapReader;
   import train.map.astarHelp.Node;
   import train.map.avatar.ActionType;
   import train.map.avatar.Avatar;
   import train.map.avatar.DirType;
   import train.map.avatar.PartType;
   import train.map.enum.SeatType;
   
   public class HeroRole extends BaseRole implements IFollower
   {
      
      public static var moveHelpPoint:Point = new Point();
      
      public var inGroup:Boolean;
      
      public var isHeader:Boolean;
      
      public var followTarget:HeroRole;
      
      public var followerDic:Object;
      
      public var moving:Boolean = false;
      
      public var bodyPanel:Sprite;
      
      protected var body:Avatar;
      
      protected var path:Array;
      
      protected var _isShadow:Boolean;
      
      protected var shadowImg:Bitmap;
      
      protected var delayActKey:uint;
      
      protected var dic_status:Dictionary;
      
      protected var delayStopFrame:int = SceneTools.delayFrmStop;
      
      protected var _isDead:Boolean;
      
      protected var _radius:int = 0;
      
      private var _moveSpeed:int;
      
      private var _info:PlayerInfo;
      
      private var sp:UISprite;
      
      private var spirit:SpiritRole;
      
      public function HeroRole()
      {
         super();
         this.path = [];
         this.dic_status = new Dictionary();
         this.followerDic = {};
         this.sp = new UISprite();
         this.addChild(this.sp);
         this.bodyPanel = new Sprite();
         this.bodyPanel.mouseEnabled = false;
         this.bodyPanel.mouseChildren = false;
         this.addChildAt(this.bodyPanel,0);
      }
      
      public function get radius() : int
      {
         return this._radius;
      }
      
      public function set radius(param1:int) : void
      {
         this._radius = param1;
      }
      
      public function get moveSpeed() : int
      {
         return this._moveSpeed;
      }
      
      public function set moveSpeed(param1:int) : void
      {
         this._moveSpeed = param1;
      }
      
      public function showHuman(param1:Boolean) : void
      {
         this.body && this.body.showHuman(param1);
      }
      
      public function showHeadTag(param1:Boolean) : void
      {
         this.headTag && (this.headTag.visible = param1);
      }
      
      public function set info(param1:PlayerInfo) : void
      {
         this._info = param1;
         this.head.setInfo(param1);
      }
      
      public function get info() : PlayerInfo
      {
         return this._info;
      }
      
      protected function updateNameY(param1:int) : void
      {
         this.headTag.y = param1 + 4;
         if(this._info.horseId == 26 && MapId.curMapId != MapId.pirateArenaMapId)
         {
            this.headTag.y = -356;
         }
      }
      
      override public function hoverTest() : Boolean
      {
         if(this.loadingBmp)
         {
            return Boolean(this.loadingBmp.bitmapData.getPixel32(this.loadingBmp.mouseX,this.loadingBmp.mouseY));
         }
         return this.body.hoverTest();
      }
      
      override public function mouseOverHandler() : void
      {
         this.bodyPanel.transform.colorTransform = TransFormLib.light;
      }
      
      override public function mouseOutHandler() : void
      {
         this.bodyPanel.transform.colorTransform = TransFormLib.normal;
      }
      
      override public function mouseClickHandler() : void
      {
      }
      
      public function addFollower(param1:HeroRole) : void
      {
         if(this.followerDic[param1.info.uniqueId])
         {
            return;
         }
         this.followerDic[param1.info.uniqueId] = param1;
      }
      
      public function delFollower(param1:HeroRole) : void
      {
         if(!this.followerDic[param1.info.uniqueId])
         {
            return;
         }
         delete this.followerDic[param1.info.uniqueId];
      }
      
      public function onTargetMove() : void
      {
      }
      
      public function noticeFollow() : void
      {
         var _loc1_:HeroRole = null;
         for each(_loc1_ in this.followerDic)
         {
            _loc1_.onTargetMove();
         }
      }
      
      public function startFollow(param1:HeroRole) : void
      {
         this.overFollow();
         this.followTarget = param1;
         this.followTarget.addFollower(this);
      }
      
      public function overFollow() : void
      {
         this.followTarget && this.followTarget.delFollower(this);
         this.followTarget = null;
      }
      
      override protected function getLoadingContainer() : DisplayObjectContainer
      {
         return this.bodyPanel;
      }
      
      override protected function getLoading() : Bitmap
      {
         return AssetManager.getGlobal_Img("town_roleLoading");
      }
      
      override public function showLoading() : void
      {
         super.showLoading();
         this.updateNameY(this.loadingBmp.y);
      }
      
      public function initRole(param1:int, param2:int = -1, param3:Array = null, param4:int = -1, param5:int = -1, param6:int = -1) : void
      {
         this.moveSpeed = SceneTools.moveSpeed;
         if(SceneVars.townId == MapId.pirateArenaMapId)
         {
            this.setHead(this.info.name);
         }
         else
         {
            this.setHead(this.info.name,this.info.guildName,this.info.guildIcon,this.info.titleId,this.info.vip);
         }
         this.body = new Avatar();
         this.body.fnUpdateBody = this.updateNameY;
         this.body.showLoading = this.showLoading;
         this.body.hideLoading = hideLoading;
         var _loc7_:int = this.findImgId(param1,param3,param2,param6);
         this.body.init(_loc7_,this.info.type,param4,param5);
         this.bodyPanel.addChild(this.body);
         this.bodyPanel.x = MapReader.tileW / 2 >> 0;
         this.bodyPanel.y = MapReader.tileH / 2 >> 0;
         this.shadowImg = new Bitmap(SceneVars.shadowImg);
         this.shadowImg.x = this.shadowImg.width / -2 + 15 >> 0;
         this.shadowImg.y = this.shadowImg.height / -2 + 15 >> 0;
         this.addChildAt(this.shadowImg,0);
      }
      
      override public function set inView(param1:Boolean) : void
      {
         var _loc2_:BitmapMovie = null;
         super.inView = param1;
         for each(_loc2_ in this.dic_status)
         {
            _loc2_.isRender = param1;
         }
      }
      
      public function setAvatar(param1:int, param2:int = -1, param3:Array = null, param4:int = -1, param5:int = 0) : void
      {
         var imgId:int = 0;
         var ridePet:XML = null;
         var num:int = 0;
         var xml:XML = null;
         var infoData:PlayerInfo = null;
         var type:int = param1;
         var avatarId:int = param2;
         var dress:Array = param3;
         var roleTemplateID:int = param4;
         var spiritId:int = param5;
         if(type == PartType.horseHead || type == PartType.horseBody)
         {
            imgId = this.findImgId(this.info.typeid,dress,roleTemplateID,avatarId);
            if(avatarId > 0)
            {
               this.moveSpeed = SceneTools.moveSpeed >> 1;
            }
            else
            {
               this.moveSpeed = SceneTools.moveSpeed;
            }
            this.body.setHorse(avatarId);
            this.body.updateBody(imgId);
            if(avatarId > 0)
            {
               if(this.sp)
               {
                  this.sp.y = 0;
               }
               ridePet = XmlManager.mountsRidingHash[avatarId];
               num = int(ridePet.@guinesOffset);
               this.sp && (this.sp.y = this.sp.y - num);
            }
            else if(this.sp)
            {
               this.sp.y = 0;
            }
         }
         else if(type == PartType.cloth)
         {
            imgId = this.findImgId(this.info.typeid,dress,roleTemplateID,this.info.horseId);
            if(MapId.curMapId == MapId.pirateArenaMapId)
            {
               imgId = this.findImgId(this.info.typeid,dress,roleTemplateID,-1);
            }
            this.body.updateBody(imgId);
         }
         else if(type == PartType.spiritId)
         {
            this.spirit = null;
            while(this.sp.numChildren > 0)
            {
               this.sp.removeChildAt(0);
            }
            if(spiritId == 0)
            {
               return;
            }
            xml = XmlManager.geniusXml.elements().(@id == spiritId)[0];
            this.spirit = new SpiritRole();
            infoData = new PlayerInfo();
            infoData.name = String(xml.@name);
            infoData.tid = spiritId;
            this.spirit.info = infoData;
            SpiritRole(this.spirit).followMinLen = SceneTools.myFollowMinLen * this.info.petDistance;
            SpiritRole(this.spirit).followMaxLen = SceneTools.followLen * this.info.petDistance;
            this.spirit.startFollow(this);
            this.spirit.initSpirit(int(xml.@action_tempID),false,int(xml.@quality));
            this.noticeFollowSpeed(this.moveSpeed);
            this.sp.addChild(this.spirit);
         }
         else
         {
            this.body.setAvatar(type,avatarId);
         }
         this._radius = this.body.ifAvatarExist(PartType.horseHead) ? int(XmlManager.mountsRidingHash[this.info.horseId.toString()].@modelOffset) : 0;
         this.noticeFollowSpeed(this.moveSpeed);
         this.shadowImg.visible = !this.body.ifAvatarExist(PartType.horseHead);
         this.resetHeadTagX();
      }
      
      public function setSpiritData(param1:int) : void
      {
         var xml:XML;
         var infoData:PlayerInfo = null;
         var id:int = param1;
         this.spirit = null;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         if(id == 0)
         {
            return;
         }
         xml = XmlManager.geniusXml.elements().(@id == id)[0];
         this.spirit = new SpiritRole();
         infoData = new PlayerInfo();
         infoData.name = String(xml.@name);
         infoData.tid = id;
         this.spirit.info = infoData;
         SpiritRole(this.spirit).followMinLen = SceneTools.myFollowMinLen * this.info.petDistance;
         SpiritRole(this.spirit).followMaxLen = SceneTools.followLen * this.info.petDistance;
         this.spirit.startFollow(this);
         this.spirit.initSpirit(int(xml.@action_tempID),false,int(xml.@quality));
         this.noticeFollowSpeed(this.moveSpeed);
         this.sp.addChild(this.spirit);
         this._radius = this.body.ifAvatarExist(PartType.horseHead) ? int(XmlManager.mountsRidingHash[this.info.horseId.toString()].@modelOffset) : 0;
         this.noticeFollowSpeed(this.moveSpeed);
         this.shadowImg.visible = !this.body.ifAvatarExist(PartType.horseHead);
         this.resetHeadTagX();
      }
      
      public function noticeFollowSpeed(param1:int) : void
      {
         var _loc2_:HeroRole = null;
         for each(_loc2_ in this.followerDic)
         {
            _loc2_.onTargetChangeSpeed(param1);
         }
      }
      
      public function correctPoint() : void
      {
         var _loc1_:Point = SceneVars.scene.astarTools.correct(this.tx,this.ty,this._radius);
         if(_loc1_ == null)
         {
            return;
         }
         this.flyTo(_loc1_.x,_loc1_.y);
      }
      
      public function goToLine(param1:Array) : void
      {
         var _loc2_:Node = param1.shift();
         var _loc3_:Node = param1[0] as Node;
         if(!_loc3_ || _loc3_.x != this.tx || _loc3_.y != this.ty)
         {
            if(this.tx != _loc2_.x || this.ty != _loc2_.y)
            {
               this.flyTo(_loc2_.x,_loc2_.y);
               MoveMax.killTweensOf(this);
               this.moving = false;
            }
         }
         else
         {
            param1.shift();
         }
         this.clearDelayAct();
         this.path = param1;
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      protected function walk() : void
      {
      }
      
      public function goTo(param1:int, param2:int) : void
      {
      }
      
      public function groupGoTo(param1:int, param2:int) : void
      {
      }
      
      public function get curAction() : int
      {
         return this.body.curAction;
      }
      
      public function get curDir() : int
      {
         return this.body.curDir;
      }
      
      public function setAction(param1:int, param2:Boolean = true) : void
      {
         this.body.setAction(param1,param2);
      }
      
      public function setActionAndDir(param1:int, param2:int, param3:Boolean = true) : void
      {
         this.body.setActionAndDir(param1,param2,param3);
         this.resetHeadTagX();
      }
      
      public function setDir(param1:int, param2:Boolean = true) : void
      {
         this.body.setDir(param1,param2);
         this.resetHeadTagX();
      }
      
      override public function setHead(param1:String, param2:String = null, param3:int = 0, param4:int = 0, param5:int = 0) : void
      {
         super.setHead(param1,param2,param3,param4,param5);
         this.resetHeadTagX();
      }
      
      public function resetHeadTagX() : void
      {
         if(this.body == null)
         {
            return;
         }
         if(!this.body.ifAvatarExist(PartType.horseHead))
         {
            headTag.x = defaultHeadX;
            return;
         }
         var _loc1_:int = int(XmlManager.mountsRidingHash[this.info.horseId].@titleOffset);
         _loc1_ = this.body.dir == DirType.right ? _loc1_ : int(-_loc1_);
         headTag && (headTag.x = defaultHeadX + _loc1_);
         if(this.spirit)
         {
            this.spirit.setActionAndDir(ActionType.move,this.body.dir);
            if(this.body.dir == DirType.right)
            {
               this.sp.x = headTag.x - 15;
            }
            else
            {
               this.sp.x = headTag.x + 15;
            }
         }
      }
      
      protected function getLenByPoint(param1:int, param2:int, param3:int) : Boolean
      {
         return SceneTools.chkPathDistance(this.tx,this.ty,param1,param2,param3);
      }
      
      protected function chkDistance(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         return Math.sqrt(Math.pow(param3 - param1,2) + Math.pow(param4 - param2,2)) <= param5;
      }
      
      protected function chkLenXorY(param1:int, param2:int, param3:int) : Boolean
      {
         return Math.abs(param1 - this.tx) >= param3 || Math.abs(param2 - this.ty) >= param3;
      }
      
      public function getDir(param1:int, param2:int, param3:Boolean = false) : int
      {
         return param3 ? SceneTools.getDirForAngle(this.x,this.y,param1,param2) : SceneTools.getDir(tx,ty,param1,param2);
      }
      
      public function hasStatus(param1:int) : Boolean
      {
         return this.dic_status[param1];
      }
      
      public function addEffect(param1:BitmapMovie, param2:int, param3:int = 0) : void
      {
         switch(param2)
         {
            case SeatType.inCore:
               param1.fy = this.firePointY;
               break;
            case SeatType.inFoot:
         }
         this.bodyPanel.addChild(param1);
         param1.isRender = this.inView;
         if(param3)
         {
            this.dic_status[param3] = param1;
         }
         else
         {
            this.dic_status[param1] = param1;
         }
      }
      
      public function set isDead(param1:Boolean) : void
      {
         if(this._isDead == param1)
         {
            return;
         }
         this._isDead = param1;
         if(this._isDead)
         {
            this.body.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this.body.filters = [];
         }
      }
      
      public function get isDead() : Boolean
      {
         return this._isDead;
      }
      
      public function get firePointY() : int
      {
         return -70;
      }
      
      public function delEffect(param1:BitmapMovie, param2:int = 0) : void
      {
         var _loc3_:BitmapMovie = param1;
         if(_loc3_)
         {
            delete this.dic_status[_loc3_];
         }
         else
         {
            _loc3_ = this.dic_status[param2];
            delete this.dic_status[param2];
         }
         if(_loc3_)
         {
            if(_loc3_.parent)
            {
               this.bodyPanel.removeChild(_loc3_);
            }
            _loc3_.dispose();
         }
      }
      
      public function clearAllEffect() : void
      {
         var _loc1_:BitmapMovie = null;
         for each(_loc1_ in this.dic_status)
         {
            this.bodyPanel.removeChild(_loc1_);
            _loc1_.dispose();
         }
         this.dic_status = new Dictionary();
      }
      
      override public function flyTo(param1:int, param2:int) : void
      {
         super.flyTo(param1,param2);
         if(this.surPlaceTime == 0)
         {
            this.stopWalk();
         }
         else
         {
            setTimeout(this.stopWalk,this.surPlaceTime);
         }
         this.clearDelayAct();
      }
      
      public function stopWalk() : void
      {
         if(!this.moving)
         {
            return;
         }
         MoveMax.killTweensOf(this);
         this.moving = false;
         this.setAction(ActionType.stop);
         this.path && (this.path.length = 0);
      }
      
      public function delayStopWalk() : void
      {
         if(!this.moving)
         {
            return;
         }
         MoveMax.killTweensOf(this);
         this.moving = false;
         this.clearDelayAct();
         this.delayActKey = Core.frameAdv.delayedCall(this.delayStopFrame,this.stand);
         this.path && (this.path.length = 0);
      }
      
      protected function clearDelayAct() : void
      {
         if(!this.delayActKey)
         {
            return;
         }
         Core.frameAdv.clearForId(this.delayActKey);
         this.delayActKey = 0;
      }
      
      protected function stand() : void
      {
         this.delayActKey = 0;
         this.setAction(ActionType.stop);
      }
      
      override public function dispose() : void
      {
         this.clearDelayAct();
         this.clearAllEffect();
         super.inView = false;
         this.overFollow();
         MoveMax.killTweensOf(this);
         this.removeChild(this.headTag);
         if(this.shadowImg)
         {
            this.shadowImg.bitmapData = null;
            this.removeChild(this.shadowImg);
            this.shadowImg = null;
         }
         this.headTag.dispose();
         this.body.dispose();
      }
      
      private function findImgId(param1:int, param2:Array, param3:int, param4:int = -1) : int
      {
         var _loc7_:int = 0;
         var _loc5_:MountInfo = XmlManager.mountsInfo;
         var _loc6_:int = param1;
         if(param4 > 0 && Boolean(_loc5_.mounts[param3][param4]))
         {
            _loc6_ = int(_loc5_.mounts[param3][param4]);
         }
         if(Boolean(param2) && param2.length > 0)
         {
            _loc7_ = int(param2[0].template_id);
            if(param4 > 0)
            {
               if(Boolean(_loc5_.mounts[_loc7_]) && Boolean(_loc5_.mounts[_loc7_][param4]))
               {
                  _loc6_ = int(_loc5_.mounts[_loc7_][param4]);
               }
            }
            else if(XmlManager.avatarInfo.avatars[_loc7_])
            {
               _loc6_ = int(XmlManager.avatarInfo.avatars[_loc7_]);
            }
         }
         return _loc6_;
      }
      
      public function get surPlaceTime() : int
      {
         return 0;
      }
      
      public function onTargetChangeSpeed(param1:int) : void
      {
         this.moveSpeed = param1;
      }
   }
}

