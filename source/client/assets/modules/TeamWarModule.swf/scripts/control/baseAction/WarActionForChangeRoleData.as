package control.baseAction
{
   import display.RoleModelOfTW;
   
   public class WarActionForChangeRoleData extends AbWarBattleAction
   {
      
      private var _hpChange:int;
      
      private var _rageChange:int;
      
      private var _model:RoleModelOfTW;
      
      public function WarActionForChangeRoleData()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this.model == null)
         {
         }
         this.model.hpChange = this.hpChange;
         this.model.rageCurrentChange = this.rageChange;
         this.dispatchEndEvt();
      }
      
      override public function reset() : void
      {
         super.reset();
         this._model = null;
         this._hpChange = 0;
         this._rageChange = 0;
      }
      
      override public function dispose() : void
      {
         this.reset();
         super.dispose();
      }
      
      public function set model(param1:RoleModelOfTW) : void
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            _loc2_ = 1 + 1;
         }
         this._model = param1;
      }
      
      public function set hpChange(param1:int) : void
      {
         this._hpChange = param1;
      }
      
      public function set rageChange(param1:int) : void
      {
         this._rageChange = param1;
      }
      
      public function get model() : RoleModelOfTW
      {
         return this._model;
      }
      
      public function get hpChange() : int
      {
         return this._hpChange;
      }
      
      public function get rageChange() : int
      {
         return this._rageChange;
      }
   }
}

