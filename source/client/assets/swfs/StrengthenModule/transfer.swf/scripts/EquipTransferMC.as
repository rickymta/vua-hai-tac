package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol73")]
   public dynamic class EquipTransferMC extends MovieClip
   {
      
      public function EquipTransferMC()
      {
         super();
         addFrameScript(30,this.frame31,67,this.frame68);
      }
      
      internal function frame31() : *
      {
         dispatchEvent(new Event("overEffect"));
      }
      
      internal function frame68() : *
      {
         dispatchEvent(new Event("over"));
      }
   }
}

