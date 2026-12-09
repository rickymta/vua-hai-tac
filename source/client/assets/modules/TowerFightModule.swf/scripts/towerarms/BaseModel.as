package towerarms
{
   import fl.motion.Color;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import game.clientTrace;
   import mmo.Config;
   import mmo.ui.control.UISprite;
   
   public class BaseModel extends UISprite
   {
      
      public var id:String;
      
      private var _color:Color;
      
      protected var $ldr:Loader;
      
      protected var disposed:Boolean;
      
      private var _defaultModelURL:String;
      
      private var _modelURL:String;
      
      public function BaseModel(param1:String = "")
      {
         super();
         mouseChildren = false;
         this._color = new Color();
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.$ldr = new Loader();
         this.$ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onModelComplete);
         addChild(this.$ldr);
         this._defaultModelURL = param1;
      }
      
      public function get modelWidth() : Number
      {
         if(this.$ldr.content)
         {
            return this.$ldr.content.width;
         }
         return 0;
      }
      
      public function get modelHeight() : Number
      {
         if(this.$ldr.content)
         {
            return this.$ldr.content.height;
         }
         return 0;
      }
      
      private function onModelComplete(param1:Event) : void
      {
         if(Boolean(!this.disposed) && Boolean(this.$ldr) && Boolean(this.$ldr.content))
         {
            MovieClip(this.$ldr.content).play();
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         var _loc2_:Color = new Color();
         _loc2_.brightness = 0.5;
         transform.colorTransform = _loc2_;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOver);
         transform.colorTransform = this._color;
      }
      
      public function get modelURL() : String
      {
         return this._modelURL;
      }
      
      public function set modelURL(param1:String) : void
      {
         if(this._modelURL == param1)
         {
            return;
         }
         this._modelURL = param1;
      }
      
      public function refreshModelAsset() : void
      {
         if(this.$ldr.contentLoaderInfo)
         {
            this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onComplete);
            this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onModelComplete);
         }
         this.$ldr.unloadAndStop();
         var _loc1_:String = Config.mainAssetsPath + this._modelURL;
         var _loc2_:LoaderContext = new LoaderContext(false,new ApplicationDomain());
         this.$ldr.load(new URLRequest(_loc1_),_loc2_);
         this.$ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onComplete);
      }
      
      protected function onComplete(param1:Event) : void
      {
         this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onComplete);
         this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onModelComplete);
         clientTrace(param1);
      }
      
      public function showDefaultModelAsset() : void
      {
         this.$ldr.unloadAndStop();
         this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onComplete);
         this.$ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onComplete);
         this.$ldr.load(new URLRequest(Config.mainAssetsPath + this._defaultModelURL));
      }
      
      override public function dispose() : void
      {
         this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onComplete);
         this.$ldr.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onModelComplete);
         this.$ldr.unloadAndStop();
         this.$ldr = null;
         this.disposed = true;
      }
   }
}

