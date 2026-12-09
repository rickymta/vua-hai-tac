package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol31")]
   public dynamic class BattleValue extends MovieClip
   {
      
      public var num:MovieClip;
      
      public function BattleValue()
      {
         super();
         addFrameScript(7,this.frame8);
      }
      
      internal function frame8() : *
      {
         stop();
      }
   }
}

