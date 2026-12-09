package exchange
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol13")]
   public dynamic class ExchangeMC extends MovieClip
   {
      
      public function ExchangeMC()
      {
         super();
         addFrameScript(13,this.frame14);
      }
      
      internal function frame14() : *
      {
         stop();
         dispatchEvent(new Event("over"));
      }
   }
}

