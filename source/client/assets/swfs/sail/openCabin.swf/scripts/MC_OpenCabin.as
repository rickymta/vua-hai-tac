package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol61")]
   public dynamic class MC_OpenCabin extends MovieClip
   {
      
      public function MC_OpenCabin()
      {
         super();
         addFrameScript(38,this.frame39);
      }
      
      internal function frame39() : *
      {
         dispatchEvent(new Event("over"));
      }
   }
}

