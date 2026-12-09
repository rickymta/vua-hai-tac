package game.xmlParsers.talksEvent
{
   public class TalkEventManager
   {
      
      public function TalkEventManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         TalkEvent.init(param1);
      }
      
      public static function getTalkEvent(param1:uint) : TalkEvent
      {
         return TalkEvent.getTalkEvent(param1);
      }
   }
}

