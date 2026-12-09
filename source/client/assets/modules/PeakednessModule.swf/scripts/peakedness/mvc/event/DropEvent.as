package peakedness.mvc.event
{
   import flash.events.Event;
   import game.data.group.HeroDetailData;
   
   public class DropEvent extends Event
   {
      
      public static const REPLACEHERO:String = "PEAKEDNESS.MVC.EVENT.DROPEVENT.REPLACEHERO";
      
      public var hero:HeroDetailData;
      
      public function DropEvent(param1:String, param2:HeroDetailData)
      {
         super(param1,bubbles,cancelable);
         this.hero = param2;
      }
   }
}

