package com.worlize.gif.events
{
   import flash.events.Event;
   
   public class GIFPlayerEvent extends Event
   {
      
      public static const COMPLETE:String = "complete";
      
      public static const FRAME_RENDERED:String = "frameRendered";
      
      public var frameIndex:uint;
      
      public function GIFPlayerEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

