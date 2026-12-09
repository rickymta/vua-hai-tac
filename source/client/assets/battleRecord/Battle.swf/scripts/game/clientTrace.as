package game
{
   import mmo.Config;
   
   public function clientTrace(... rest) : void
   {
      Config.noTrace || trace.apply(null,rest);
   }
}

