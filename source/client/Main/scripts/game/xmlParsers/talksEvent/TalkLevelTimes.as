package game.xmlParsers.talksEvent
{
   public class TalkLevelTimes
   {
      
      private var _level:uint = 0;
      
      private var _times:uint = 0;
      
      public function TalkLevelTimes()
      {
         super();
      }
      
      public function get level() : uint
      {
         return this._level;
      }
      
      public function set level(param1:uint) : void
      {
         this._level = param1;
      }
      
      public function get times() : uint
      {
         return this._times;
      }
      
      public function set times(param1:uint) : void
      {
         this._times = param1;
      }
   }
}

