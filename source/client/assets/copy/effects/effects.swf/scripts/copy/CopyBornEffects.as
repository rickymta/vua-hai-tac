package copy
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol83")]
   public dynamic class CopyBornEffects extends MovieClip
   {
      
      public function CopyBornEffects()
      {
         super();
         addFrameScript(18,this.frame19);
      }
      
      internal function frame19() : *
      {
         parent && parent.removeChild(this);
      }
   }
}

