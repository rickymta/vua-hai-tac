package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol41")]
   public dynamic class gemInlayEffect extends MovieClip
   {
      
      public function gemInlayEffect()
      {
         super();
         addFrameScript(40,this.frame41);
      }
      
      internal function frame41() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
         stop();
      }
   }
}

