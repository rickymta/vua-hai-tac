package mmo.utils
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class FrameCenter extends Shape
   {
      
      private var dic:Dictionary;
      
      public var frameKey:uint;
      
      public function FrameCenter()
      {
         super();
         this.start();
      }
      
      public function get frameSource() : EventDispatcher
      {
         return this;
      }
      
      public function addFrame(param1:Function) : void
      {
         if(!this.hasFrame(param1))
         {
            this.dic[param1] = param1;
         }
      }
      
      public function hasFrame(param1:Function) : Boolean
      {
         return this.dic[param1];
      }
      
      public function removeFrame(param1:Function) : void
      {
         if(this.hasFrame(param1))
         {
            delete this.dic[param1];
         }
      }
      
      public function start() : void
      {
         this.dic = new Dictionary(true);
         this.frameKey = 0;
         if(!this.hasEventListener(Event.ENTER_FRAME))
         {
            this.addEventListener(Event.ENTER_FRAME,this.run);
         }
      }
      
      public function stop() : void
      {
         this.dic = null;
         this.removeEventListener(Event.ENTER_FRAME,this.run);
      }
      
      public function run(param1:Event) : void
      {
         var _loc2_:Function = null;
         ++this.frameKey;
         for each(_loc2_ in this.dic)
         {
            _loc2_.call();
         }
      }
   }
}

