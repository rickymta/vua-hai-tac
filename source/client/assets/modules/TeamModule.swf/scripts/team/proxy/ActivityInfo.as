package team.proxy
{
   public class ActivityInfo
   {
      
      private var _armyId:int;
      
      private var _hitTimes:int;
      
      public function ActivityInfo(param1:int, param2:int)
      {
         super();
         this._armyId = param1;
         this._hitTimes = param2;
      }
      
      public function get armyId() : int
      {
         return this._armyId;
      }
      
      public function set armyId(param1:int) : void
      {
         this._armyId = param1;
      }
      
      public function get hitTimes() : int
      {
         return this._hitTimes;
      }
      
      public function set hitTimes(param1:int) : void
      {
         this._hitTimes = param1;
      }
   }
}

