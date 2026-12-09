package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol13")]
   public dynamic class FishingGameMC2 extends MovieClip
   {
      
      public function FishingGameMC2()
      {
         super();
         addFrameScript(21,this.frame22);
      }
      
      internal function frame22() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

