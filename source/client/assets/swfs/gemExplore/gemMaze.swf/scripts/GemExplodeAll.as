package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol121")]
   public dynamic class GemExplodeAll extends MovieClip
   {
      
      public function GemExplodeAll()
      {
         super();
         addFrameScript(23,this.frame24);
      }
      
      internal function frame24() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

