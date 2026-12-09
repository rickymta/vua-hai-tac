package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol300")]
   public dynamic class comboMC7 extends MovieClip
   {
      
      public function comboMC7()
      {
         super();
         addFrameScript(30,this.frame31);
      }
      
      internal function frame31() : *
      {
         dispatchEvent(new Event("over"));
      }
   }
}

