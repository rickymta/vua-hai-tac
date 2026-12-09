package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol96")]
   public dynamic class BombExplode extends MovieClip
   {
      
      public function BombExplode()
      {
         super();
         addFrameScript(6,this.frame7);
      }
      
      internal function frame7() : *
      {
         this.dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

