package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol54")]
   public dynamic class FishingGameMC3 extends MovieClip
   {
      
      public function FishingGameMC3()
      {
         super();
         addFrameScript(25,this.frame26);
      }
      
      internal function frame26() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

