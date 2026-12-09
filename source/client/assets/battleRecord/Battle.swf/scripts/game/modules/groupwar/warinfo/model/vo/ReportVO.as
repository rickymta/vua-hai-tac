package game.modules.groupwar.warinfo.model.vo
{
   public class ReportVO
   {
      
      private var _winnerId:int;
      
      private var _winnerName:String;
      
      private var _winnerType:int;
      
      private var _loserId:int;
      
      private var _loserName:String;
      
      private var _loserType:int;
      
      private var _brid:int;
      
      private var _winStreak:int;
      
      private var _terminalStreak:int;
      
      public function ReportVO()
      {
         super();
      }
      
      public function get winnerId() : int
      {
         return this._winnerId;
      }
      
      public function set winnerId(param1:int) : void
      {
         this._winnerId = param1;
      }
      
      public function get winnerName() : String
      {
         return this._winnerName;
      }
      
      public function set winnerName(param1:String) : void
      {
         this._winnerName = param1;
      }
      
      public function get winnerType() : int
      {
         return this._winnerType;
      }
      
      public function set winnerType(param1:int) : void
      {
         this._winnerType = param1;
      }
      
      public function get loserId() : int
      {
         return this._loserId;
      }
      
      public function set loserId(param1:int) : void
      {
         this._loserId = param1;
      }
      
      public function get loserName() : String
      {
         return this._loserName;
      }
      
      public function set loserName(param1:String) : void
      {
         this._loserName = param1;
      }
      
      public function get loserType() : int
      {
         return this._loserType;
      }
      
      public function set loserType(param1:int) : void
      {
         this._loserType = param1;
      }
      
      public function get brid() : int
      {
         return this._brid;
      }
      
      public function set brid(param1:int) : void
      {
         this._brid = param1;
      }
      
      public function get winStreak() : int
      {
         return this._winStreak;
      }
      
      public function set winStreak(param1:int) : void
      {
         this._winStreak = param1;
      }
      
      public function get terminalStreak() : int
      {
         return this._terminalStreak;
      }
      
      public function set terminalStreak(param1:int) : void
      {
         this._terminalStreak = param1;
      }
   }
}

