package game.modules.groupwar.waroperation.model.vo
{
   public class NoteVO
   {
      
      private var _refresh:String;
      
      private var _fightResult:String;
      
      private var _join:String;
      
      private var _reJoin:String;
      
      public function NoteVO()
      {
         super();
      }
      
      public function get refresh() : String
      {
         return this._refresh;
      }
      
      public function set refresh(param1:String) : void
      {
         this._refresh = param1;
      }
      
      public function get fightResult() : String
      {
         return this._fightResult;
      }
      
      public function set fightResult(param1:String) : void
      {
         this._fightResult = param1;
      }
      
      public function get join() : String
      {
         return this._join;
      }
      
      public function set join(param1:String) : void
      {
         this._join = param1;
      }
      
      public function get reJoin() : String
      {
         return this._reJoin;
      }
      
      public function set reJoin(param1:String) : void
      {
         this._reJoin = param1;
      }
   }
}

