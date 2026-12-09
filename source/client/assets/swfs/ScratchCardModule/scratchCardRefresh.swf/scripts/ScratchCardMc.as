package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol36")]
   public dynamic class ScratchCardMc extends MovieClip
   {
      
      public function ScratchCardMc()
      {
         super();
         addFrameScript(18,this.frame19);
      }
      
      internal function frame19() : *
      {
         dispatchEvent(new Event("over"));
      }
   }
}

