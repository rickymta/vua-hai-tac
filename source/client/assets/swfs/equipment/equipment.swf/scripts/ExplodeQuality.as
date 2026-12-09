package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol20")]
   public dynamic class ExplodeQuality extends MovieClip
   {
      
      public function ExplodeQuality()
      {
         super();
         addFrameScript(16,this.frame17);
      }
      
      internal function frame17() : *
      {
         stop();
         this.parent && this.parent.removeChild(this);
      }
   }
}

