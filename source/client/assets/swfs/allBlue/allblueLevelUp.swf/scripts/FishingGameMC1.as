package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol24")]
   public dynamic class FishingGameMC1 extends MovieClip
   {
      
      public function FishingGameMC1()
      {
         super();
         addFrameScript(26,this.frame27);
      }
      
      internal function frame27() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

