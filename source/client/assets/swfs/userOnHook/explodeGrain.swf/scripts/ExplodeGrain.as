package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol25")]
   public dynamic class ExplodeGrain extends MovieClip
   {
      
      public function ExplodeGrain()
      {
         super();
         addFrameScript(24,this.frame25);
      }
      
      internal function frame25() : *
      {
         stop();
         this.parent && this.parent.removeChild(this);
      }
   }
}

