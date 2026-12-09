package WorldResBattleList.proxy
{
   public class BFModel
   {
      
      private var _attackForce:BFForceModel = null;
      
      private var _defendForce:BFForceModel = null;
      
      private var _flags:Array = null;
      
      public var isMyForceIsAttacker:Boolean = false;
      
      private var _attackLevel:uint = 0;
      
      private var _defendLevel:uint = 0;
      
      private var _challengeWinTimes:uint = 0;
      
      private var _lastInspireTime:Number;
      
      private var _nextChallengeTime:Number;
      
      public function BFModel()
      {
         super();
         this._attackForce = new BFForceModel();
         this._attackForce.belongForce = BFForceModel.ATTACKFORCE;
         this._defendForce = new BFForceModel();
         this._defendForce.belongForce = BFForceModel.DEFENDFORCE;
      }
      
      public function get attackForce() : BFForceModel
      {
         return this._attackForce;
      }
      
      public function set attackForce(param1:BFForceModel) : void
      {
         this._attackForce = param1;
      }
      
      public function get defendForce() : BFForceModel
      {
         return this._defendForce;
      }
      
      public function set defendForce(param1:BFForceModel) : void
      {
         this._defendForce = param1;
      }
      
      public function get myselfForce() : BFForceModel
      {
         if(this.isMyForceIsAttacker)
         {
            return this._attackForce;
         }
         return this._defendForce;
      }
      
      public function get flags() : Array
      {
         return this._flags;
      }
      
      public function set flags(param1:Array) : void
      {
         this._flags = param1;
      }
      
      public function get attackLevel() : uint
      {
         return this._attackLevel;
      }
      
      public function set attackLevel(param1:uint) : void
      {
         this._attackLevel = param1;
      }
      
      public function get defendLevel() : uint
      {
         return this._defendLevel;
      }
      
      public function set defendLevel(param1:uint) : void
      {
         this._defendLevel = param1;
      }
      
      public function get challengeWinTimes() : uint
      {
         return this._challengeWinTimes;
      }
      
      public function set challengeWinTimes(param1:uint) : void
      {
         this._challengeWinTimes = param1;
      }
      
      public function get lastInspireTime() : Number
      {
         return this._lastInspireTime;
      }
      
      public function set lastInspireTime(param1:Number) : void
      {
         this._lastInspireTime = param1;
      }
      
      public function get nextChallengeTime() : Number
      {
         return this._nextChallengeTime;
      }
      
      public function set nextChallengeTime(param1:Number) : void
      {
         this._nextChallengeTime = param1;
      }
   }
}

