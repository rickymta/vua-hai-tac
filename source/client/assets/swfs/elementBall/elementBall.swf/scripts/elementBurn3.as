package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol123")]
   public dynamic class elementBurn3 extends MovieClip
   {
      
      public function elementBurn3()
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

