package modelOfTW
{
   import control.animation.ADT.AttackADT;
   import control.animation.ADT.DefenseADTList;
   
   public class BattleAnimationModel
   {
      
      private var _parsedCommandList:Vector.<Object>;
      
      private var _defenseDataList:DefenseADTList;
      
      private var _next:uint = 0;
      
      private var _battleData:Array;
      
      private var _attADT:AttackADT;
      
      private var _round:int;
      
      public function BattleAnimationModel()
      {
         super();
      }
      
      public function startParse() : void
      {
         if(!this._defenseDataList)
         {
            this._defenseDataList = new DefenseADTList();
         }
         var _loc1_:uint = this.battleData.length;
         if(this._next >= _loc1_)
         {
            return;
         }
         var _loc2_:AttackADT = new AttackADT();
         _loc2_.attackData = this.battleData[this._next];
         this._attADT = _loc2_;
         this._defenseDataList.data = this.battleData[this._next];
         if(this.battleData[this._next].hasOwnProperty("round"))
         {
            this._round = int(this.battleData[this._next]["round"]);
         }
         if(_loc2_.hasSkill)
         {
            if(Boolean(this._defenseDataList) && Boolean(this._defenseDataList.beAttackList) && this._defenseDataList.beAttackList.length > 0)
            {
               this._attADT.fatal = this._defenseDataList.beAttackList[0].fatal;
            }
         }
         ++this._next;
      }
      
      public function get finished() : Boolean
      {
         return this._next >= this.battleData.length;
      }
      
      public function get parsedCommandList() : Vector.<Object>
      {
         return this._parsedCommandList;
      }
      
      public function dispose() : void
      {
         this._defenseDataList = null;
         this._parsedCommandList = null;
      }
      
      public function get attADT() : AttackADT
      {
         return this._attADT;
      }
      
      public function get defenseADTList() : DefenseADTList
      {
         return this._defenseDataList;
      }
      
      public function get battleData() : Array
      {
         return this._battleData;
      }
      
      public function set battleData(param1:Array) : void
      {
         this._battleData = param1;
         this._next = 0;
      }
      
      public function get next() : uint
      {
         return this._next;
      }
      
      public function set defenseDataList(param1:DefenseADTList) : void
      {
         this._defenseDataList = param1;
      }
      
      public function get round() : int
      {
         return this._round;
      }
   }
}

