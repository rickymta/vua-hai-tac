package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol77")]
   public dynamic class gemCancelEffect extends MovieClip
   {
      
      public function gemCancelEffect()
      {
         super();
         addFrameScript(10,this.frame11,14,this.frame15);
      }
      
      internal function frame11() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
      
      internal function frame15() : *
      {
         stop();
      }
   }
}

