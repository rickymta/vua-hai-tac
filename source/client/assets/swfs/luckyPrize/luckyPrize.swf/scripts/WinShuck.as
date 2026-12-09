package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3")]
   public dynamic class WinShuck extends MovieClip
   {
      
      public var ring:MovieClip;
      
      public function WinShuck()
      {
         super();
         addFrameScript(39,this.frame40);
      }
      
      internal function frame40() : *
      {
         gotoAndStop(1);
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

