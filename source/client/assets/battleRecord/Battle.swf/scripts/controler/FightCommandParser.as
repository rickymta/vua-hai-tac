package controler
{
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADTList;
   import flash.utils.Dictionary;
   
   public final class FightCommandParser
   {
      
      private var _next:uint;
      
      private var _battleData:Array;
      
      private var _attADT:AttackADT;
      
      private var _defenseDataList:DefenseADTList;
      
      private var _round:int;
      
      public function FightCommandParser()
      {
         super();
      }
      
      public function startParse() : void
      {
         var _loc1_:uint = this._battleData.length;
         if(this._next >= _loc1_)
         {
            return;
         }
         if(!this._defenseDataList)
         {
            this._defenseDataList = new DefenseADTList();
         }
         this._defenseDataList.data = this._battleData[this._next];
         var _loc2_:AttackADT = new AttackADT();
         _loc2_.attackData = this._battleData[this._next];
         this._attADT = _loc2_;
         if(this._battleData[this._next].hasOwnProperty("round"))
         {
            this._round = int(this._battleData[this._next]["round"]);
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
         return this._next >= this._battleData.length;
      }
      
      public function dispose() : void
      {
         this._defenseDataList = null;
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
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc2_:Object = param1[0];
         var _loc3_:Array = [];
         _loc3_.push(_loc2_);
         var _loc4_:Array = _loc2_.arrReaction;
         if(_loc2_.round == 0)
         {
            _loc5_ = int(param1.length);
            _loc6_ = 1;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = param1[_loc6_];
               if(_loc7_.round == 0)
               {
                  _loc8_ = _loc7_.arrReaction[0];
                  _loc4_.push(_loc8_);
               }
               else
               {
                  _loc3_.push(_loc7_);
               }
               _loc6_++;
            }
            this._battleData = _loc3_;
         }
         else
         {
            this._battleData = param1;
         }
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
      
      public function findDeathSkillData(param1:int) : Object
      {
         var _loc4_:Object = null;
         if(param1 == 0)
         {
            return null;
         }
         var _loc2_:int = int(this._battleData.length);
         var _loc3_:int = int(this._next);
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._battleData[_loc3_];
            if(_loc4_.attacker == param1)
            {
               this._battleData.splice(_loc3_,1);
               return _loc4_;
            }
            _loc3_++;
         }
         return null;
      }
      
      private function addSecondPlayer(param1:Array, param2:Dictionary) : void
      {
         var _loc3_:Object = null;
         for each(_loc3_ in param1)
         {
            param2[_loc3_.id] = _loc3_;
         }
      }
      
      public function getBenchInfo() : Array
      {
         var _loc3_:Dictionary = null;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:AttackADT = null;
         var _loc7_:Array = null;
         var _loc8_:Object = null;
         var _loc1_:Boolean = false;
         var _loc2_:Array = this._attADT.benchInfoArr;
         if(Boolean(_loc2_) && _loc2_.length > 0)
         {
            _loc1_ = true;
            _loc3_ ||= new Dictionary();
            this.addSecondPlayer(_loc2_,_loc3_);
         }
         if(this._defenseDataList.hasComplexSkill && this._defenseDataList.isHasBench())
         {
            _loc1_ = true;
            _loc4_ = this._defenseDataList.subDenfseCommand.length;
            _loc3_ ||= new Dictionary();
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = new AttackADT();
               _loc6_.attackData = this._defenseDataList.subDenfseCommand[_loc5_].data;
               _loc2_ = _loc6_.benchInfoArr;
               if(Boolean(_loc2_) && _loc2_.length > 0)
               {
                  this.addSecondPlayer(_loc2_,_loc3_);
               }
               _loc5_++;
            }
         }
         if(_loc1_)
         {
            _loc7_ = [];
            for each(_loc8_ in _loc3_)
            {
               _loc7_.push(_loc8_);
            }
            return _loc7_;
         }
         return null;
      }
      
      public function getRebornInfo() : Array
      {
         var _loc3_:Dictionary = null;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:AttackADT = null;
         var _loc7_:Array = null;
         var _loc8_:Object = null;
         var _loc1_:Boolean = false;
         var _loc2_:Array = this._attADT.rebornInfoArr;
         if(Boolean(_loc2_) && _loc2_.length > 0)
         {
            _loc1_ = true;
            _loc3_ ||= new Dictionary();
            this.addSecondPlayer(_loc2_,_loc3_);
         }
         if(this._defenseDataList.hasComplexSkill && this._defenseDataList.isHasReborn())
         {
            _loc1_ = true;
            _loc4_ = this._defenseDataList.subDenfseCommand.length;
            _loc3_ ||= new Dictionary();
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = new AttackADT();
               _loc6_.attackData = this._defenseDataList.subDenfseCommand[_loc5_].data;
               _loc2_ = _loc6_.rebornInfoArr;
               if(Boolean(_loc2_) && _loc2_.length > 0)
               {
                  this.addSecondPlayer(_loc2_,_loc3_);
               }
               _loc5_++;
            }
         }
         if(_loc1_)
         {
            _loc7_ = [];
            for each(_loc8_ in _loc3_)
            {
               _loc7_.push(_loc8_);
            }
            return _loc7_;
         }
         return null;
      }
   }
}

