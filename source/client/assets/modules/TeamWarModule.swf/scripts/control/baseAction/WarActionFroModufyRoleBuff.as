package control.baseAction
{
   import display.RoleModelOfTW;
   
   public class WarActionFroModufyRoleBuff extends AbWarBattleAction
   {
      
      private var _model:RoleModelOfTW;
      
      private var _isAdd:Boolean;
      
      private var _buffid:uint;
      
      public function WarActionFroModufyRoleBuff()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this.model)
         {
            if(this._isAdd)
            {
               this._model.addBuff(this._buffid);
            }
            else
            {
               this._model.removeBuff(this._buffid);
            }
            this.dispatchEndEvt();
            return;
         }
         throw new Error("WarActionFroModufyRoleBuff::model = null");
      }
      
      override public function reset() : void
      {
         this._model = null;
         this._buffid = 0;
         super.reset();
      }
      
      public function get buffid() : uint
      {
         return this._buffid;
      }
      
      public function set buffid(param1:uint) : void
      {
         this._buffid = param1;
      }
      
      public function get isAdd() : Boolean
      {
         return this._isAdd;
      }
      
      public function set isAdd(param1:Boolean) : void
      {
         this._isAdd = param1;
      }
      
      public function get model() : RoleModelOfTW
      {
         return this._model;
      }
      
      public function set model(param1:RoleModelOfTW) : void
      {
         this._model = param1;
      }
   }
}

