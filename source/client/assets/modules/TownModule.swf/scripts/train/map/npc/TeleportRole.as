package train.map.npc
{
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UrlManager;
   import game.modules.task.autoway.MapLine;
   import mmo.Core;
   import mmo.ext.filter.TransFormLib;
   import mmo.utils.dataLoader.model.FrameArray;
   import mmo.utils.dataLoader.model.LoadDataItem;
   import train.SceneVars;
   import train.com.extra.BitmapMovie;
   import train.map.player.BaseRole;
   
   public class TeleportRole extends BaseRole
   {
      
      private var _body:BitmapMovie;
      
      private var _isLoaded:Boolean;
      
      private var _bodyPanel:Sprite;
      
      public var teleportId:String;
      
      public function TeleportRole()
      {
         super();
      }
      
      public function init() : void
      {
         var pathKey:String;
         this._body = new BitmapMovie();
         this._bodyPanel = new Sprite();
         addChild(this._bodyPanel);
         this._bodyPanel.addChild(this._body);
         this._bodyPanel.x = 15;
         this._bodyPanel.y = 15;
         pathKey = UrlManager.getEffectUrl(this.typeid);
         if(!Core.dataLib.chkData(pathKey))
         {
            showLoading();
            Core.dataLib.load([pathKey],function():void
            {
               createBody();
            },null,null,LoadDataItem.pri_low);
         }
         else
         {
            this.createBody();
         }
      }
      
      override protected function getLoadingContainer() : DisplayObjectContainer
      {
         return this._bodyPanel;
      }
      
      override protected function getLoading() : Bitmap
      {
         return AssetManager.getGlobal_Img("town_roleLoading");
      }
      
      override public function hoverTest() : Boolean
      {
         if(Boolean(this.loadingBmp) && Boolean(this.loadingBmp.bitmapData.getPixel32(loadingBmp.mouseX,loadingBmp.mouseY)))
         {
            return true;
         }
         if(this._body.bitmapData)
         {
            return this._body.bitmapData.getPixel32(this._body.mouseX,this._body.mouseY) > 0;
         }
         return false;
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
         }
         else
         {
            this._body.stop();
         }
         super.inView = param1;
      }
      
      override public function mouseOverHandler() : void
      {
         this._bodyPanel.transform.colorTransform = TransFormLib.light;
      }
      
      override public function mouseOutHandler() : void
      {
         this._bodyPanel.transform.colorTransform = TransFormLib.normal;
      }
      
      override public function mouseClickHandler() : void
      {
         MapLine.instance.targetData = null;
         SceneVars.me.findTeleportRole(this.teleportId,this.tx,this.ty);
      }
      
      private function createBody() : void
      {
         hideLoading();
         if(!this._body)
         {
            return;
         }
         var _loc1_:FrameArray = Core.dataLib.getArray(UrlManager.getEffectUrl(this.typeid)) as FrameArray;
         this._body.initData(_loc1_,_loc1_.speed,0);
         this._isLoaded = true;
         inView && this._body.play();
      }
      
      override public function dispose() : void
      {
         super.inView = false;
         this._body.dispose();
         this._body = null;
         super.dispose();
      }
   }
}

