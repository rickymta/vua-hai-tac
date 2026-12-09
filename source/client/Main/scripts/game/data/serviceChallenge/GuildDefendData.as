package game.data.serviceChallenge
{
   public class GuildDefendData
   {
      
      private var _data:Object;
      
      public function GuildDefendData()
      {
         super();
      }
      
      public function get isAutoState() : Boolean
      {
         return Boolean(this._data.isAutoAttend);
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
      }
   }
}

