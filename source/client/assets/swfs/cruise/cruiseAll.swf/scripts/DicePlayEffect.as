package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol65")]
   public dynamic class DicePlayEffect extends MovieClip
   {
      
      public function DicePlayEffect()
      {
         super();
         addFrameScript(29,this.frame30);
      }
      
      internal function frame30() : *
      {
         stop();
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

