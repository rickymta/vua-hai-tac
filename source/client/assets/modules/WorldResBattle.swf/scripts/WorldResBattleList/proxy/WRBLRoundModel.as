package WorldResBattleList.proxy
{
   public class WRBLRoundModel
   {
      
      private var _attackForce:WRBLGuildModel;
      
      private var _defendForce:WRBLGuildModel;
      
      private var _isAttackForceWin:Boolean = false;
      
      private var _replay:int = 0;
      
      public function WRBLRoundModel()
      {
         super();
         this._attackForce = new WRBLGuildModel();
         this._defendForce = new WRBLGuildModel();
      }
      
      public function get attackForce() : WRBLGuildModel
      {
         return this._attackForce;
      }
      
      public function set attackForce(param1:WRBLGuildModel) : void
      {
         this._attackForce = param1;
      }
      
      public function get defendForce() : WRBLGuildModel
      {
         return this._defendForce;
      }
      
      public function set defendForce(param1:WRBLGuildModel) : void
      {
         this._defendForce = param1;
      }
      
      public function get isAttackForceWin() : Boolean
      {
         return this._isAttackForceWin;
      }
      
      public function set isAttackForceWin(param1:Boolean) : void
      {
         this._isAttackForceWin = param1;
      }
      
      public function get replay() : int
      {
         return this._replay;
      }
      
      public function set replay(param1:int) : void
      {
         this._replay = param1;
      }
   }
}

