package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol11")]
   public dynamic class GoldBox extends MovieClip
   {
      
      public function GoldBox()
      {
         super();
         addFrameScript(77,this.frame78);
      }
      
      internal function frame78() : *
      {
         gotoAndPlay(3);
      }
   }
}

