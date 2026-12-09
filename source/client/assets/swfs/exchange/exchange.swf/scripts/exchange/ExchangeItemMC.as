package exchange
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol56")]
   public dynamic class ExchangeItemMC extends MovieClip
   {
      
      public function ExchangeItemMC()
      {
         super();
         addFrameScript(42,this.frame43);
      }
      
      internal function frame43() : *
      {
         stop();
         dispatchEvent(new Event("over"));
      }
   }
}

