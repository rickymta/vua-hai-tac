package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol11")]
   public dynamic class SilverBox extends MovieClip
   {
      
      public function SilverBox()
      {
         super();
         addFrameScript(78,this.frame79);
      }
      
      internal function frame79() : *
      {
         gotoAndPlay(3);
      }
   }
}

