package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol221")]
   public dynamic class elementBurn4 extends MovieClip
   {
      
      public function elementBurn4()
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

