package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol51")]
   public dynamic class CatchFishNet extends MovieClip
   {
      
      public function CatchFishNet()
      {
         super();
         addFrameScript(39,this.frame40);
      }
      
      internal function frame40() : *
      {
         stop();
         this.parent && this.parent.removeChild(this);
      }
   }
}

