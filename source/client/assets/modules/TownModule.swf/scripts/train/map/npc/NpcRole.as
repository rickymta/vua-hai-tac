package train.map.npc
{
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.MouseManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.modules.task.enum.NpcTaskState;
   import game.modules.task.model.TaskStateUtil;
   import mmo.Core;
   import mmo.ext.filter.TransFormLib;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.dataLoader.model.FixBitmapData;
   import mmo.utils.dataLoader.model.FrameArray;
   import train.SceneVars;
   import train.com.extra.AutoLoadMovie;
   import train.map.IThing;
   import train.map.avatar.ActionType;
   import train.map.avatar.AvatarPart;
   import train.map.player.BaseRole;
   
   public class NpcRole extends BaseRole implements IThing
   {
      
      private var _bodyPane:Sprite;
      
      private var _body:AvatarPart;
      
      private var _imgLoading:Bitmap;
      
      private var _taskFlag:Bitmap;
      
      private var _isLoader:Boolean = false;
      
      private var _isTalkTip:Boolean;
      
      private var _shadowImg:Bitmap;
      
      private var _isLoaded:Boolean;
      
      private var _taskState:int;
      
      private var _headMovie:AutoLoadMovie;
      
      private var _pathKey:String;
      
      public var npcid:String;
      
      public var info:PlayerInfo;
      
      public var headFunBmp:AutoLoadBmp;
      
      public var conf:XML;
      
      public var distance:Number;
      
      public function NpcRole()
      {
         super();
         this.showInx = 9;
      }
      
      public static function isSpecialNpc(param1:int) : Boolean
      {
         return param1 == 9001;
      }
      
      public function init() : void
      {
         var isSpecial:Boolean;
         this.npcid = this.info.uniqueId;
         this.conf = XmlManager.npcConf[this.npcid] as XML;
         this.typeid = this.info.typeid;
         if(!this.conf)
         {
            throw new Error("npc不存在" + this.npcid + "," + this.info.uid);
         }
         isSpecial = isSpecialNpc(int(this.npcid));
         if(!isSpecial)
         {
            this.typeid = this.conf.@typeid;
            this.info.name = this.conf.@npcName;
            this._pathKey = UrlManager.getNpcUrl(this.typeid);
         }
         else
         {
            this._pathKey = UrlManager.getBodyUrl(this.typeid,ActionType.stop);
         }
         this.info.tx = this.conf.@tx;
         this.info.ty = this.conf.@ty;
         this._headMovie = new AutoLoadMovie();
         this._headMovie.fx = 15;
         this._shadowImg = new Bitmap(SceneVars.shadowImg);
         this._shadowImg.x = this._shadowImg.width / -2 + 15 >> 0;
         this._shadowImg.y = this._shadowImg.height / -2 + 15 >> 0;
         this.addChild(this._shadowImg);
         this._body = new AvatarPart(1);
         this._body.setAction(ActionType.stop,false);
         this._body.setDir(0,false);
         this._bodyPane = new Sprite();
         this._bodyPane.mouseChildren = false;
         this._bodyPane.addChild(this._body);
         this.addChild(this._bodyPane);
         this._bodyPane.x = 15;
         this._bodyPane.y = 15;
         setHead(this.info.name);
         this.checkNpcAbility();
         if(!Core.dataLib.chkData(this._pathKey))
         {
            showLoading();
            this.updateHeadTagPos(this.loadingBmp.y);
            this.updateNpcAbilityPos();
            this.updateHeadMoviePos();
            if(this._isTalkTip)
            {
               this.updateTalkPos();
            }
            Core.dataLib.load([this._pathKey],function():void
            {
               createBody();
            });
         }
         else
         {
            this.createBody();
         }
      }
      
      override protected function getLoadingContainer() : DisplayObjectContainer
      {
         return this._bodyPane;
      }
      
      override protected function getLoading() : Bitmap
      {
         return AssetManager.getGlobal_Img("town_roleLoading");
      }
      
      private function checkNpcAbility() : void
      {
         var _loc1_:int = int(this.conf.@abilityid);
         if(!_loc1_)
         {
            return;
         }
         this.headFunBmp = new AutoLoadBmp();
         this._bodyPane.addChild(this.headFunBmp);
         this.headFunBmp.setUrl(UrlManager.getNPCAbilityBmp(_loc1_),this.updateNpcAbilityPos);
      }
      
      private function updateNpcAbilityPos() : void
      {
         if(!this.headFunBmp)
         {
            return;
         }
         this.headFunBmp.x = this.headFunBmp.width / -2 >> 0;
         this.headFunBmp.y = headTag.y - headTag.height - 13 - this.headFunBmp.height;
      }
      
      private function updateHeadTagPos(param1:int) : void
      {
         this.headTag.y = param1 + 8;
      }
      
      private function updateHeadMoviePos() : void
      {
         this._headMovie.fy = this.headTag.y - this.headTag.height - 10;
      }
      
      private function updateTalkPos() : void
      {
         SceneVars.talkMc.x = 40;
         SceneVars.talkMc.y = this.headTag.y + SceneVars.talkMc.height;
      }
      
      private function createBody() : void
      {
         hideLoading();
         if(!this._body)
         {
            return;
         }
         var _loc1_:FrameArray = Core.dataLib.getArray(this._pathKey) as FrameArray;
         this._body.initData_Part(ActionType.stop,_loc1_,_loc1_.speed,_loc1_.maxFrame);
         this._body.refresh();
         inView && this._body.play();
         this._isLoaded = true;
         this.updateHeadTagPos(FixBitmapData(_loc1_[0]).fy);
         this.updateNpcAbilityPos();
         this.updateHeadMoviePos();
         if(this._isTalkTip)
         {
            this.updateTalkPos();
         }
         this.updateHeader();
      }
      
      override public function set inView(param1:Boolean) : void
      {
         if(this.inView == param1)
         {
            return;
         }
         if(param1 && this._isLoaded)
         {
            this._body.play();
            this._headMovie.play();
         }
         else
         {
            this._body.stop();
            this._headMovie.stop();
         }
         super.inView = param1;
      }
      
      public function showTalkTip(param1:Boolean) : void
      {
         this._isTalkTip = param1;
         if(param1)
         {
            SceneVars.talkMc.play();
            this.addChild(SceneVars.talkMc);
            this.updateTalkPos();
         }
         else
         {
            this.contains(SceneVars.talkMc) && this.removeChild(SceneVars.talkMc);
            SceneVars.talkMc.stop();
         }
      }
      
      override public function hoverTest() : Boolean
      {
         if(Boolean(this._headMovie.parent) && Boolean(this._headMovie.bitmapData))
         {
            if(this._headMovie.bitmapData.getPixel32(this._headMovie.mouseX,this._headMovie.mouseY) > 0)
            {
               return true;
            }
         }
         if(Boolean(this.loadingBmp) && Boolean(this.loadingBmp.bitmapData.getPixel32(loadingBmp.mouseX,loadingBmp.mouseY)))
         {
            return true;
         }
         if(Boolean(this._body.bitmapData) && this._body.bitmapData.getPixel32(this._body.mouseX,this._body.mouseY) > 0)
         {
            return true;
         }
         if(Boolean(this.headFunBmp) && Boolean(this.headFunBmp.bitmapData) && Boolean(this.headFunBmp.visible))
         {
            return this.headFunBmp.bitmapData.getPixel32(this.headFunBmp.mouseX,this.headFunBmp.mouseY) > 0;
         }
         return false;
      }
      
      override public function mouseOverHandler() : void
      {
         this._bodyPane.transform.colorTransform = TransFormLib.light;
         MouseManager.ins.setState(MouseManager.state_talk);
      }
      
      override public function mouseOutHandler() : void
      {
         this._bodyPane.transform.colorTransform = TransFormLib.normal;
         MouseManager.ins.setState(MouseManager.state_none);
      }
      
      override public function mouseClickHandler() : void
      {
         SceneVars.me.findNpc(this.npcid);
      }
      
      public function clone() : AvatarPart
      {
         return this._body.clone(-1);
      }
      
      public function updateHeader() : void
      {
         var _loc1_:int = int(TaskStateUtil.getNpcTaskState(int(this.npcid)));
         if(_loc1_ == this._taskState)
         {
            return;
         }
         this._taskState = _loc1_;
         switch(this._taskState)
         {
            case NpcTaskState.canAccept:
               this._headMovie.setUrl(UrlManager.getNPCHeaderState_accept());
               addChild(this._headMovie);
               this.inView && this._headMovie.play();
               this.headFunBmp && (this.headFunBmp.visible = false);
               break;
            case NpcTaskState.execute:
               this._headMovie.setUrl(UrlManager.getNPCHeaderState_excute());
               addChild(this._headMovie);
               this.inView && this._headMovie.play();
               this.headFunBmp && (this.headFunBmp.visible = false);
               break;
            case NpcTaskState.finish:
               this._headMovie.setUrl(UrlManager.getNPCHeaderState_finish());
               addChild(this._headMovie);
               this.inView && this._headMovie.play();
               this.headFunBmp && (this.headFunBmp.visible = false);
               break;
            case NpcTaskState.noAccept:
               this._headMovie.setUrl(UrlManager.getNPCHeaderState_noAccept());
               addChild(this._headMovie);
               this.inView && this._headMovie.play();
               this.headFunBmp && (this.headFunBmp.visible = false);
               break;
            case NpcTaskState.none:
               this._headMovie.stop();
               this._headMovie.parent && this._headMovie.parent.removeChild(this._headMovie);
               this.headFunBmp && (this.headFunBmp.visible = true);
         }
      }
      
      override public function dispose() : void
      {
         if(this._isTalkTip)
         {
            this.showTalkTip(false);
         }
         super.inView = false;
         this.headTag.dispose();
         this.removeChild(this.headTag);
         this._shadowImg.bitmapData = null;
         this._body.dispose();
         this._body = null;
         this._headMovie.parent && this._headMovie.parent.removeChild(this._headMovie);
         this._headMovie.dispose();
         this.headFunBmp && (this.headFunBmp.bitmapData = null);
         this.headFunBmp = null;
         this.conf = null;
      }
   }
}

