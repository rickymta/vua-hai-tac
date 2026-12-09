package game.modules.mainUI.data
{
   public class StateInfo
   {
      
      private var _stateID:int;
      
      private var _stateName:String;
      
      private var _cdOverTime:int;
      
      private var _freeze:Boolean;
      
      private var _open:Boolean;
      
      public var buildID:int;
      
      public function StateInfo()
      {
         super();
         this.buildID = 0;
      }
      
      public function get open() : Boolean
      {
         return this._open;
      }
      
      public function set open(param1:Boolean) : void
      {
         this._open = param1;
      }
      
      public function get stateName() : String
      {
         return this._stateName;
      }
      
      public function get stateID() : int
      {
         return this._stateID;
      }
      
      public function get cdOverTime() : int
      {
         return this._cdOverTime;
      }
      
      public function set stateID(param1:int) : void
      {
         this._stateID = param1;
      }
      
      public function set stateName(param1:String) : void
      {
         this._stateName = param1;
      }
      
      public function set cdOverTime(param1:int) : void
      {
         this._cdOverTime = param1;
      }
      
      public function get freeze() : Boolean
      {
         return this._freeze;
      }
      
      public function set freeze(param1:Boolean) : void
      {
         this._freeze = param1;
      }
   }
}

