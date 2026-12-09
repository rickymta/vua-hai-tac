package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol25")]
   public dynamic class bossCleanBg extends MovieClip
   {
      
      public function bossCleanBg()
      {
         super();
         addFrameScript(22,this.frame23);
      }
      
      internal function frame23() : *
      {
         dispatchEvent(new Event("over"));
      }
   }
}

