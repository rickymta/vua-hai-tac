package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol50")]
   public dynamic class cleanBg extends MovieClip
   {
      
      public function cleanBg()
      {
         super();
         addFrameScript(22,this.frame23);
      }
      
      internal function frame23() : *
      {
         dispatchEvent(new Event("over"));
         stop();
      }
   }
}

