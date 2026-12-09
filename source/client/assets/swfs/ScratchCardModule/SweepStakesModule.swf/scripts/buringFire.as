package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol69")]
   public dynamic class buringFire extends MovieClip
   {
      
      public function buringFire()
      {
         super();
         addFrameScript(16,this.frame17);
      }
      
      internal function frame17() : *
      {
         dispatchEvent(new Event("over"));
      }
   }
}

