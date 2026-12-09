package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol81")]
   public dynamic class FuseGem extends MovieClip
   {
      
      public function FuseGem()
      {
         super();
         addFrameScript(26,this.frame27);
      }
      
      internal function frame27() : *
      {
         stop();
         this.parent && this.parent.removeChild(this);
      }
   }
}

