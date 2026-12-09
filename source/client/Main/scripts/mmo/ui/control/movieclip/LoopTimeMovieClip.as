package mmo.ui.control.movieclip
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.mvc.AppFacade;
   import mmo.Core;
   
   public class LoopTimeMovieClip extends Sprite
   {
      
      private var _loop:int = 0;
      
      private var frame:int = 1;
      
      private var _mc:MovieClip;
      
      private var _loopCount:int = 0;
      
      private var total:int = 0;
      
      private var eventName:String;
      
      private var autoRemove:Boolean;
      
      private var _para:Object;
      
      private var _notice:Boolean;
      
      public function LoopTimeMovieClip(param1:MovieClip, param2:String = null, param3:int = 1, param4:Boolean = true, param5:Object = null, param6:Boolean = false)
      {
         super();
         if(param1 == null)
         {
            throw new Error("LoopTimeMovieClip`s MovieClip is null!");
         }
         this._loopCount = param3;
         this._mc = param1;
         this.eventName = param2;
         this.autoRemove = param4;
         this.frame = 1;
         this.total = param1.totalFrames;
         param1.gotoAndStop(this.frame);
         this.addChild(param1);
         this._para = param5;
         this._notice = param6;
         Core.frameCenter.addFrame(this.enter);
      }
      
      public function get para() : Object
      {
         return this._para;
      }
      
      public function set para(param1:Object) : void
      {
         this._para = param1;
      }
      
      private function enter() : void
      {
         ++this.frame;
         if(this.frame > this.total)
         {
            ++this._loop;
            this.frame = 1;
            if(this._loop == this._loopCount)
            {
               this.end();
               return;
            }
         }
         this._mc.gotoAndStop(this.frame);
      }
      
      private function end() : void
      {
         this._loop = 0;
         Core.frameCenter.removeFrame(this.enter);
         if(this.eventName != null)
         {
            if(this._notice)
            {
               AppFacade.instance.sendNotification(this.eventName,this._para);
            }
            else
            {
               this.dispatchEvent(new Event(this.eventName));
            }
         }
         if(this.autoRemove)
         {
            parent && parent.removeChild(this);
         }
      }
   }
}

