package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol66")]
   public dynamic class CatchFishNoNet extends MovieClip
   {
      
      public function CatchFishNoNet()
      {
         super();
         addFrameScript(31,this.frame32);
      }
      
      internal function frame32() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

