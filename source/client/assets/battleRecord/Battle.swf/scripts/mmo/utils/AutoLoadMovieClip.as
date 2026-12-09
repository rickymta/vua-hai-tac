package mmo.utils
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import game.manager.AssetManager;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class AutoLoadMovieClip extends UISprite
   {
      
      public static const event_playComplete:String = "event_playComplete";
      
      public static const event_loadComplete:String = "event_loadComplete";
      
      private var mc:MovieClip;
      
      private var classKey:String;
      
      private var isPlaying:Boolean;
      
      private var startFrame:int = 1;
      
      private var isLoops:Boolean = false;
      
      private var isGc:Boolean = false;
      
      private var delayKey:uint;
      
      public function AutoLoadMovieClip()
      {
         super();
      }
      
      public function setData(param1:String, param2:String) : void
      {
         this.classKey = param1;
         if(param2 == null || Core.dataLib.chkData(param2))
         {
            this.onComplete();
         }
         else
         {
            Core.dataLib.load([param2],this.onComplete,null,null,0,this.onError);
         }
      }
      
      private function onError() : void
      {
         if(this.hasEventListener(IOErrorEvent.IO_ERROR))
         {
            dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
         }
      }
      
      private function onComplete() : void
      {
         if(this.isGc)
         {
            return;
         }
         this.dispatchEvent(new Event(event_loadComplete));
         this.mc = AssetManager.getMc(this.classKey);
         this.mc.stop();
         addChild(this.mc);
         if(this.isPlaying)
         {
            this.play(this.startFrame,this.isLoops);
         }
      }
      
      public function get loaded() : Boolean
      {
         return this.mc != null;
      }
      
      public function play(param1:int = 1, param2:Boolean = false) : void
      {
         this.isPlaying = true;
         this.startFrame = param1;
         this.isLoops = param2;
         if(this.mc)
         {
            Core.frameAdv.clearForId(this.delayKey);
            this.mc.gotoAndPlay(param1);
            this.delayKey = Core.frameAdv.delayedCall(this.mc.totalFrames - param1,this.playEnd);
         }
      }
      
      private function playEnd() : void
      {
         if(!this.isLoops)
         {
            this.mc.stop();
            this.dispatchEvent(new Event(event_playComplete));
         }
      }
      
      override public function dispose() : void
      {
         this.isGc = true;
         if(this.mc)
         {
            this.removeChild(this.mc);
            this.mc.stop();
            this.mc = null;
         }
         Core.frameAdv.clearForId(this.delayKey);
         super.dispose();
      }
      
      public function stop() : void
      {
         this.isPlaying = false;
         if(this.mc)
         {
            this.mc.stop();
         }
      }
   }
}

