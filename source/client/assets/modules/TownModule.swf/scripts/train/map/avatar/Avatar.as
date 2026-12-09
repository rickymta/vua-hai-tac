package train.map.avatar
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerType;
   import mmo.Core;
   import mmo.utils.dataLoader.model.FixBitmapData;
   import mmo.utils.dataLoader.model.FrameArray;
   
   public class Avatar extends Sprite
   {
      
      private static var _bodyLoadedDic:Object = {};
      
      private static var _avatarCofig:Object = {};
      
      private static var _bodyActCofig:Object = {};
      
      private static const actArr:Array = [[0,1],[0,1],[0,1],[0,1],[2,3],[0],[4],[0],[5],[4],[0,1],[4]];
      
      private var _bodyMain:AvatarMain;
      
      private var _filesArr:Array;
      
      private var _typeId:int;
      
      private var typeId:int;
      
      private var _playerType:int;
      
      private var _dic_avatar:Object;
      
      private var _dic_avatarId:Object;
      
      private var _isBodyLoaded:Boolean;
      
      private var _offsetYForEffect:int;
      
      private var _horseId:int;
      
      private var _isWaitGC:Boolean = false;
      
      public var _isDead:Boolean;
      
      public var updateActionOnComplete:Boolean = false;
      
      public var bmpLoading:Bitmap;
      
      public var fnUpdateBody:Function;
      
      public var showLoading:Function;
      
      public var hideLoading:Function;
      
      public function Avatar()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this._bodyMain = new AvatarMain();
         this.addChild(this._bodyMain);
         this._bodyMain.setActionAndDir(ActionType.stop,DirType.right,false);
      }
      
      private function createBody() : void
      {
         var currentActArr:Array;
         var actiontype:int = 0;
         var key:String = null;
         var arr:FrameArray = null;
         this.hideLoading && this.hideLoading();
         if(this._isWaitGC || !_bodyLoadedDic[this._typeId])
         {
            return;
         }
         currentActArr = actArr[this._playerType];
         for each(actiontype in currentActArr)
         {
            key = UrlManager.getBodyUrl(this._typeId,actiontype);
            arr = Core.dataLib.getArray(key) as FrameArray;
            if(!arr)
            {
               this.showLoading && this.showLoading();
               this._filesArr = [];
               this.typeId = this._typeId;
               this._filesArr.push(UrlManager.getBodyUrl(this._typeId,actiontype));
               Core.dataLib.load(this._filesArr,function():void
               {
                  bodyLoadComplete(typeId);
               });
               this._filesArr = null;
               return;
            }
            this._bodyMain.initData_Part(actiontype,arr,arr.speed,arr.maxFrame,arr.isLoop);
         }
         this._isBodyLoaded = true;
         this._bodyMain.refresh();
         this._bodyMain.play();
         this._bodyMain.refreshAll();
         this.refreshNameY();
      }
      
      private function bodyLoadComplete(param1:int) : void
      {
         _bodyLoadedDic[param1] = true;
         if(param1 != this._typeId)
         {
            return;
         }
         this.bmpLoading = null;
         this.createBody();
      }
      
      private function createAvatar(param1:int, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:FrameArray = null;
         if(param2 != this._dic_avatarId[param1])
         {
            return;
         }
         var _loc3_:AvatarPart = this._dic_avatar[param1];
         if(_loc3_)
         {
            _loc3_ && this._bodyMain.removeParts(_loc3_);
            delete this._dic_avatar[param1];
         }
         _loc3_ = new AvatarPart();
         _loc3_.type = param1;
         _loc3_.fy = this._offsetYForEffect;
         var _loc4_:Array = actArr[this._playerType];
         for each(_loc5_ in _loc4_)
         {
            _loc6_ = UrlManager.getBodyUrl(this.getAvatarPath(_loc5_,param2,param1),_loc5_);
            _loc7_ = Core.dataLib.getArray(_loc6_) as FrameArray;
            _loc3_.initData_Part(_loc5_,_loc7_,_loc7_.speed,_loc7_.maxFrame,_loc7_.isLoop);
         }
         this._dic_avatar[param1] = _loc3_;
         this._bodyMain.addParts(_loc3_);
         this.addChild(_loc3_);
         _loc3_.refresh();
         _loc3_.play();
         _loc3_.setActionAndDir(this._bodyMain.action,this._bodyMain.dir,true);
         this._isBodyLoaded && this._bodyMain.refreshChild();
         this.updateAvatar();
      }
      
      private function getAvatarPath(param1:int, param2:int, param3:int) : int
      {
         var _loc5_:XML = null;
         var _loc4_:Object = XmlManager.mountsRidingHash;
         switch(param3)
         {
            case PartType.horseHead:
               return int(_loc4_[param2.toString()].@headId);
            case PartType.horseBody:
               return int(_loc4_[param2.toString()].@bodyId);
            default:
               return 0;
         }
      }
      
      private function refreshNameY() : void
      {
         var _loc1_:FixBitmapData = null;
         if(this._isBodyLoaded && this.fnUpdateBody != null)
         {
            _loc1_ = this._bodyMain.getOffsetImg(0);
            _loc1_ && this.fnUpdateBody(_loc1_.fy);
         }
      }
      
      public function init(param1:int, param2:int = -1, param3:int = -1, param4:int = -1) : void
      {
         this._dic_avatar = {};
         this._dic_avatarId = {};
         this._playerType = PlayerType.human;
         if(param2 >= 0)
         {
            this._playerType = param2;
         }
         if(param3 >= 0)
         {
            this.setAction(param3);
         }
         if(param4 >= 0)
         {
            this._bodyMain.setDir(param4,false);
         }
         this.updateBody(param1);
      }
      
      public function updateBody(param1:int) : void
      {
         var currentActArr:Array = null;
         var actiontype:int = 0;
         var typeid:int = param1;
         this._typeId = typeid;
         this._bodyMain.stop();
         this._bodyMain.clearRender();
         this._isBodyLoaded = false;
         if(!_bodyLoadedDic[typeid])
         {
            this.showLoading && this.showLoading();
            this._filesArr = [];
            currentActArr = actArr[this._playerType];
            for each(actiontype in currentActArr)
            {
               this._filesArr.push(UrlManager.getBodyUrl(this._typeId,actiontype));
            }
            Core.dataLib.load(this._filesArr,function():void
            {
               bodyLoadComplete(typeid);
            });
            this._filesArr = null;
         }
         else
         {
            this.createBody();
         }
      }
      
      public function setAvatar(param1:int, param2:int = -1) : void
      {
         var tmp:AvatarPart = null;
         var item:XML = null;
         var type:int = param1;
         var avatarId:int = param2;
         if(avatarId == -1)
         {
            tmp = this._dic_avatar[type];
            tmp && this._bodyMain.removeParts(tmp);
            delete this._dic_avatar[type];
            delete this._dic_avatarId[type];
            return;
         }
         this._dic_avatarId[type] = avatarId;
         if(!_avatarCofig[avatarId + "_" + type])
         {
            this._filesArr = [];
            for each(item in _bodyActCofig[this._typeId].action)
            {
               this._filesArr.push(this.getAvatarPath(int(item.@actionType),avatarId,type));
            }
            Core.dataLib.load(this._filesArr,function():void
            {
               _avatarCofig[avatarId + "_" + type] = true;
               if(_isWaitGC)
               {
                  return;
               }
               createAvatar(type,avatarId);
            });
            this._filesArr = null;
         }
         else
         {
            this.createAvatar(type,avatarId);
         }
      }
      
      public function setHorse(param1:int = -1) : void
      {
         var tmp:AvatarPart = null;
         var currentActArr:Array = null;
         var actiontype:int = 0;
         var avatarId:int = param1;
         this._horseId = avatarId;
         if(avatarId == -1)
         {
            tmp = this._dic_avatar[PartType.horseHead];
            if(tmp)
            {
               this._bodyMain.removeParts(tmp);
               tmp.parent && tmp.parent.removeChild(tmp);
               tmp.dispose();
            }
            delete this._dic_avatar[PartType.horseHead];
            delete this._dic_avatarId[PartType.horseHead];
            tmp = this._dic_avatar[PartType.horseBody];
            if(tmp)
            {
               this._bodyMain.removeParts(tmp);
               tmp.parent && tmp.parent.removeChild(tmp);
               tmp.dispose();
            }
            delete this._dic_avatar[PartType.horseBody];
            delete this._dic_avatarId[PartType.horseBody];
            return;
         }
         this._dic_avatarId[PartType.horseHead] = avatarId;
         this._dic_avatarId[PartType.horseBody] = avatarId;
         if(!_avatarCofig[avatarId + "_" + PartType.horseHead])
         {
            this._filesArr = [];
            currentActArr = actArr[this._playerType];
            for each(actiontype in currentActArr)
            {
               this._filesArr.push(UrlManager.getBodyUrl(this.getAvatarPath(actiontype,avatarId,PartType.horseHead),actiontype));
               this._filesArr.push(UrlManager.getBodyUrl(this.getAvatarPath(actiontype,avatarId,PartType.horseBody),actiontype));
            }
            Core.dataLib.load(this._filesArr,function():void
            {
               _avatarCofig[avatarId + "_" + PartType.horseHead] = true;
               _avatarCofig[avatarId + "_" + PartType.horseBody] = true;
               if(_isWaitGC)
               {
                  return;
               }
               createAvatar(PartType.horseHead,avatarId);
               createAvatar(PartType.horseBody,avatarId);
            });
            this._filesArr = null;
         }
         else
         {
            this.createAvatar(PartType.horseHead,avatarId);
            this.createAvatar(PartType.horseBody,avatarId);
         }
         this.setBodyOffset(avatarId);
      }
      
      public function setAction(param1:int, param2:Boolean = true) : void
      {
         if(this._bodyMain.action == param1)
         {
            return;
         }
         if(this.updateActionOnComplete)
         {
            this._bodyMain.loopFnComplete = this.doSetAction;
            this._bodyMain.loopFnParams = [param1,param2];
         }
         else
         {
            this.doSetAction(param1,param2);
         }
      }
      
      public function doSetAction(param1:int, param2:Boolean = true) : void
      {
         this._bodyMain.loopFnComplete = null;
         this._bodyMain.setAction(param1,param2 && this._isBodyLoaded);
         this.refreshNameY();
      }
      
      public function get action() : int
      {
         return this._bodyMain ? this._bodyMain.action : -1;
      }
      
      public function setActionAndDir(param1:int, param2:int, param3:Boolean = true) : void
      {
         if(this._bodyMain.dir == param2 && this._bodyMain.action == param1)
         {
            return;
         }
         this._bodyMain.loopFnComplete = null;
         this._bodyMain.setActionAndDir(param1,param2,param3 && this._isBodyLoaded);
         this.refreshNameY();
         if(this.ifAvatarExist(PartType.horseHead))
         {
            this.setBodyOffset(this._horseId);
         }
      }
      
      public function setDir(param1:int, param2:Boolean = true) : void
      {
         if(this._bodyMain.dir == param1)
         {
            return;
         }
         this._bodyMain.loopFnComplete = null;
         this._bodyMain.setDir(param1,param2 && this._isBodyLoaded);
         this.refreshNameY();
      }
      
      public function get dir() : int
      {
         return this._bodyMain ? this._bodyMain.dir : -1;
      }
      
      public function updateAvatar() : void
      {
         this._dic_avatar[PartType.horseBody] && this.addChild(this._dic_avatar[PartType.horseBody]);
         this.addChild(this._bodyMain);
         if(this._dic_avatar[PartType.horseHead])
         {
            this.addChild(this._dic_avatar[PartType.horseHead]);
         }
         this._dic_avatar[PartType.cloth] && this.addChild(this._dic_avatar[PartType.cloth]);
         this._dic_avatar[PartType.weapon] && this.addChild(this._dic_avatar[PartType.weapon]);
         this._dic_avatar[PartType.light] && this.addChild(this._dic_avatar[PartType.light]);
      }
      
      public function ifAvatarExist(param1:int) : Boolean
      {
         return this._dic_avatarId[param1];
      }
      
      public function showHuman(param1:Boolean) : void
      {
         this._bodyMain && (this._bodyMain.visible = param1);
      }
      
      public function set inView(param1:Boolean) : void
      {
         this._bodyMain.isRender = param1;
      }
      
      public function clone() : AvatarPart
      {
         return this._bodyMain.clone();
      }
      
      public function get curAction() : int
      {
         return this._bodyMain.curAction;
      }
      
      public function get curDir() : int
      {
         return this._bodyMain.dir;
      }
      
      public function dispose() : void
      {
         this._isWaitGC = true;
         this._bodyMain.dispose();
      }
      
      public function hoverTest() : Boolean
      {
         var _loc1_:* = undefined;
         var _loc2_:AvatarPart = null;
         if(Boolean(this._bodyMain.bitmapData) && this._bodyMain.bitmapData.getPixel32(this._bodyMain.mouseX,this._bodyMain.mouseY) > 0)
         {
            return true;
         }
         for(_loc1_ in this._dic_avatar)
         {
            _loc2_ = this._dic_avatar[_loc1_];
            if(!(_loc1_ == PartType.horseHead || _loc1_ == PartType.horseBody))
            {
               if(Boolean(_loc2_.bitmapData) && _loc2_.bitmapData.getPixel32(_loc2_.mouseX,_loc2_.mouseY) > 0)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function setBodyOffset(param1:int) : void
      {
         var _loc2_:XML = XmlManager.mountsRidingHash[param1];
         var _loc3_:int = int(_loc2_.@modelOffsetX);
         var _loc4_:int = int(_loc2_.@modelOffsetY);
         this._bodyMain.fx = this.dir == 0 ? _loc3_ : int(-_loc3_);
         this._bodyMain.fy = _loc4_;
      }
   }
}

