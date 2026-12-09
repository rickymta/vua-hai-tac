package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol90")]
   public dynamic class elementBurn1 extends MovieClip
   {
      
      public function elementBurn1()
      {
         super();
         addFrameScript(15,this.frame16);
      }
      
      internal function frame16() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

