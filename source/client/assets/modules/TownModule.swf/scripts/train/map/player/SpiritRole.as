package train.map.player
{
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.ParaEvent;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.filter.TransFormLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.utils.dataLoader.model.FixBitmapData;
   import mmo.utils.dataLoader.model.FrameArray;
   import mx.utils.StringUtil;
   import train.SceneVars;
   import train.com.extra.MapUtil;
   import train.com.extra.SceneTools;
   import train.com.extra.moveUtils.MoveMax;
   import train.map.astarHelp.Node;
   import train.map.avatar.ActionType;
   import train.map.avatar.AvatarPart;
   import train.map.avatar.DirType;
   
   public class SpiritRole extends HeroRole
   {
      
      public static var bodyConfig:Object = {};
      
      private static var _actArr:Array = [0,1];
      
      protected var avatarBody:AvatarPart;
      
      public var distance:int;
      
      protected var isBodyLoaded:Boolean;
      
      public var followMinLen:int;
      
      public var followMaxLen:int;
      
      public var spiritName:Label;
      
      public function SpiritRole()
      {
         super();
         this.spiritName = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.spiritName.x = -15;
         this.spiritName.y = -170;
         this.bodyPanel.addChild(this.spiritName);
      }
      
      public function initSpirit(param1:int, param2:Boolean = true, param3:int = 1) : void
      {
         var colorStr:String = null;
         var filesArr:Array = null;
         var actiontype:int = 0;
         var typeId:int = param1;
         var isHasName:Boolean = param2;
         var quality:int = param3;
         this.moveSpeed = SceneTools.moveSpeed;
         this.typeid = typeId;
         this.avatarBody = new AvatarPart(2);
         this.avatarBody.setActionAndDir(ActionType.stop,DirType.right,false);
         this.bodyPanel.addChild(this.avatarBody);
         this.bodyPanel.x = -18;
         this.bodyPanel.y = 15;
         if(isHasName)
         {
            this.spiritName.text = "";
            this.setHead(info.name);
         }
         else
         {
            this.setHead("");
            colorStr = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(quality));
            this.spiritName.htmlText = StringUtil.substitute("<font color=\'{0}\'>{1}</font>",colorStr,info.name);
         }
         if(!bodyConfig[typeId])
         {
            showLoading();
            filesArr = [];
            for each(actiontype in _actArr)
            {
               filesArr.push(UrlManager.getBodyUrl(this.typeid,actiontype));
            }
            Core.dataLib.load(filesArr,function():void
            {
               bodyConfig[typeId] = true;
               createBody();
            });
         }
         else
         {
            this.createBody();
         }
      }
      
      override public function set info(param1:PlayerInfo) : void
      {
         super.info = param1;
      }
      
      override protected function getLoadingContainer() : DisplayObjectContainer
      {
         return this.bodyPanel;
      }
      
      override protected function getLoading() : Bitmap
      {
         return AssetManager.getGlobal_Img("town_petLoading");
      }
      
      override public function set isDead(param1:Boolean) : void
      {
         if(this._isDead == param1)
         {
            return;
         }
         this._isDead = param1;
         if(this._isDead)
         {
            this.avatarBody.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this.avatarBody.filters = [];
         }
      }
      
      override public function set inView(param1:Boolean) : void
      {
         super.inView = param1;
         this.avatarBody.isRender = param1;
      }
      
      override public function mouseOverHandler() : void
      {
         this.bodyPanel.transform.colorTransform = TransFormLib.light;
      }
      
      override public function mouseOutHandler() : void
      {
         this.bodyPanel.transform.colorTransform = TransFormLib.normal;
      }
      
      private function refreshNameY() : void
      {
         var _loc1_:FixBitmapData = null;
         if(this.isBodyLoaded)
         {
            _loc1_ = this.avatarBody.getOffsetImg(0);
            if(_loc1_)
            {
               super.updateNameY(_loc1_.fy);
            }
         }
      }
      
      private function createBody() : void
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         var _loc3_:FrameArray = null;
         var _loc4_:FixBitmapData = null;
         hideLoading();
         if(!this.avatarBody)
         {
            return;
         }
         for each(_loc1_ in _actArr)
         {
            _loc2_ = UrlManager.getBodyUrl(this.typeid,_loc1_);
            _loc3_ = Core.dataLib.getArray(_loc2_) as FrameArray;
            this.avatarBody.initData_Part(_loc1_,_loc3_,_loc3_.speed,_loc3_.maxFrame,_loc3_.isLoop);
         }
         this.isBodyLoaded = true;
         this.avatarBody.refresh();
         this.avatarBody.play();
         this.refreshNameY();
         if(this.isBodyLoaded)
         {
            _loc4_ = this.avatarBody.getOffsetImg(0);
            if(_loc4_)
            {
               this.dispatchEvent(new ParaEvent(NoticeConst.SPIRIT_ROLE_UPDATE_NAME_Y,{"fy":_loc4_.fy}));
            }
         }
      }
      
      override public function hoverTest() : Boolean
      {
         if(this.loadingBmp)
         {
            return Boolean(this.loadingBmp.bitmapData.getPixel32(this.loadingBmp.mouseX,this.loadingBmp.mouseY));
         }
         if(this.avatarBody.bitmapData)
         {
            return this.avatarBody.bitmapData.getPixel32(this.avatarBody.mouseX,this.avatarBody.mouseY) > 0;
         }
         return false;
      }
      
      override public function setAction(param1:int, param2:Boolean = true) : void
      {
         clearDelayAct();
         if(param1 == this.avatarBody.action)
         {
            return;
         }
         this.avatarBody.setAction(param1,param2 && this.isBodyLoaded);
         this.refreshNameY();
         this.resetHeadTagX();
      }
      
      override public function setActionAndDir(param1:int, param2:int, param3:Boolean = true) : void
      {
         clearDelayAct();
         if(param1 == this.avatarBody.action && param2 == this.avatarBody.dir)
         {
            return;
         }
         this.avatarBody.setActionAndDir(param1,param2,param3 && this.isBodyLoaded);
         this.refreshNameY();
         this.resetHeadTagX();
      }
      
      override public function resetHeadTagX() : void
      {
         var spiritId:int;
         var spiritXML:XML = null;
         var correctHeadX:int = 0;
         if(this.avatarBody == null)
         {
            return;
         }
         if(!this.followTarget)
         {
            return;
         }
         spiritId = int(this.info.tid);
         spiritXML = XmlManager.getXml("genius").children().(@id == spiritId)[0];
         if(!spiritXML)
         {
            headTag.x = defaultHeadX;
            return;
         }
         correctHeadX = int(spiritXML.@nameoffset);
         correctHeadX = this.followTarget.curDir == DirType.right ? -55 : 55;
         this.setActionAndDir(ActionType.move,this.followTarget.curDir);
         bodyPanel && (bodyPanel.x = defaultHeadX + correctHeadX);
      }
      
      override public function setDir(param1:int, param2:Boolean = true) : void
      {
         clearDelayAct();
         if(param1 == this.avatarBody.dir)
         {
            return;
         }
         this.avatarBody.setDir(param1,param2 && this.isBodyLoaded);
         this.refreshNameY();
      }
      
      override public function goTo(param1:int, param2:int) : void
      {
         this.resetHeadTagX();
         if(param1 == this.tx && param2 == this.ty)
         {
            return;
         }
         if(!SceneVars.scene.astarTools.findPath(this.tx,this.ty,param1,param2))
         {
            return;
         }
         this.path = SceneVars.scene.astarTools.Path;
         if(this.moving)
         {
            return;
         }
         this.moving = true;
         this.walk();
      }
      
      override public function onTargetMove() : void
      {
         var _loc1_:Node = this.walkEndNode;
         if(!this.moving && SceneTools.chkPathDistance(this.tx,this.ty,this.followTarget.tx,this.followTarget.ty,this.followMaxLen))
         {
            return;
         }
         if(SceneTools.chkPathDistance(_loc1_.x,_loc1_.y,this.followTarget.tx,this.followTarget.ty,this.followMinLen))
         {
            return;
         }
         this.goTo(this.followTarget.tx,this.followTarget.ty);
      }
      
      override public function get walkEndNode() : Node
      {
         if(this.path.length)
         {
            return this.path[this.path.length - 1];
         }
         return new Node(tx,ty);
      }
      
      override protected function walk() : void
      {
         if(!this.path.length)
         {
            this.delayStopWalk();
            return;
         }
         var _loc1_:Node = this.path.shift();
         var _loc2_:int = this.getDir(_loc1_.x,_loc1_.y);
         this.setActionAndDir(ActionType.move,_loc2_);
         var _loc3_:int = SceneTools.getMoveTime(_loc1_.x - this.tx,_loc1_.y - this.ty,this.moveSpeed);
         this.resetTilePos(_loc1_.x,_loc1_.y);
         var _loc4_:Point = MapUtil.os_tileToAbs(_loc1_.x,_loc1_.y,moveHelpPoint);
         MoveMax.to(this,_loc3_,_loc4_.x,_loc4_.y,null,this.check);
      }
      
      private function check() : void
      {
         if(Boolean(this.followTarget) && SceneTools.chkPathDistance(this.tx,this.ty,followTarget.tx,followTarget.ty,this.followMinLen))
         {
            this.path.length = 0;
         }
         this.walk();
      }
      
      override public function dispose() : void
      {
         this.clearDelayAct();
         super.inView = false;
         this.overFollow();
         MoveMax.killTweensOf(this);
         this.headTag.dispose();
         this.removeChild(this.headTag);
         this.avatarBody.dispose();
         this.headTag = null;
         this.avatarBody = null;
         this.shadowImg = null;
      }
   }
}

