package controler.animation.ADT
{
   import controler.FightCommandParser;
   import sourceManager.SourceManager;
   
   public class DefenseADTList
   {
      
      private var _data:Object;
      
      private var _list:Vector.<DefenseADT>;
      
      private var _skillId:uint;
      
      private var _skillStartTargetID:uint;
      
      private var _rage:int;
      
      private var _subDenfseCommand:Vector.<DefenseADTList>;
      
      private const RECATION_TAG:String = "arrReaction";
      
      private const SKILL_TAG:String = "action";
      
      private const SKILL_START_ID:String = "defender";
      
      private const BUFF_ADD_TAGE_NAME:String = "arrEnBuffer";
      
      private const BUFF_REMOVE_TAGE_NAME:String = "arrDebuffer";
      
      private const RAGE_TAGE_NAME:String = "rage";
      
      private const TAG_SUB_SKILL:String = "arrChild";
      
      private const DEATH_SKILL:String = "deathSkill";
      
      public function DefenseADTList()
      {
         super();
      }
      
      private function reset() : void
      {
         this._list = new Vector.<DefenseADT>();
         this._data = null;
         if(this._subDenfseCommand)
         {
            this._subDenfseCommand.length = 0;
         }
      }
      
      private function parse() : void
      {
         var _loc2_:Array = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:DefenseADT = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:Object = null;
         var _loc10_:DefenseADTList = null;
         var _loc11_:uint = 0;
         var _loc12_:uint = 0;
         var _loc13_:DefenseADTList = null;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:Object = null;
         var _loc17_:DefenseADTList = null;
         var _loc1_:FightCommandParser = SourceManager.instance.commandData;
         if(this._data)
         {
            if(this._data.hasOwnProperty(this.SKILL_START_ID))
            {
               this._skillStartTargetID = uint(this._data[this.SKILL_START_ID]);
            }
            if(this._data.hasOwnProperty(this.SKILL_TAG))
            {
               this._skillId = uint(this._data[this.SKILL_TAG]);
            }
            if(this._data.hasOwnProperty(this.RAGE_TAGE_NAME))
            {
               this._rage = int(this._data[this.RAGE_TAGE_NAME]);
            }
            else
            {
               this._rage = 0;
            }
            if(this._data.hasOwnProperty(this.RECATION_TAG))
            {
               _loc2_ = this._data[this.RECATION_TAG] as Array;
               _loc3_ = _loc2_.length;
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  _loc5_ = new DefenseADT();
                  _loc5_.setDefenseData(_loc2_[_loc4_],this._skillId);
                  this._list.push(_loc5_);
                  _loc4_++;
               }
            }
            if(this.hasComplexSkill)
            {
               if(this._subDenfseCommand)
               {
                  this._subDenfseCommand.length = 0;
               }
               else
               {
                  this._subDenfseCommand = new Vector.<DefenseADTList>();
               }
               _loc6_ = this.deathSkillIds();
               for each(_loc7_ in _loc6_)
               {
                  _loc9_ = _loc1_.findDeathSkillData(_loc7_);
                  if(_loc9_)
                  {
                     _loc10_ = new DefenseADTList();
                     _loc10_.data = _loc9_;
                     this._subDenfseCommand.push(_loc10_);
                  }
               }
               _loc8_ = this._data[this.TAG_SUB_SKILL];
               if((Boolean(_loc8_)) && _loc8_.length > 0)
               {
                  _loc11_ = _loc8_.length;
                  _loc12_ = 0;
                  while(_loc12_ < _loc11_)
                  {
                     _loc13_ = new DefenseADTList();
                     _loc13_.data = _loc8_[_loc12_];
                     this._subDenfseCommand.push(_loc13_);
                     _loc14_ = _loc13_.deathSkillIds();
                     for each(_loc15_ in _loc14_)
                     {
                        _loc16_ = _loc1_.findDeathSkillData(_loc15_);
                        if(_loc16_)
                        {
                           _loc17_ = new DefenseADTList();
                           _loc17_.data = _loc16_;
                           this._subDenfseCommand.push(_loc17_);
                        }
                     }
                     _loc12_++;
                  }
               }
            }
         }
      }
      
      public function get hasDefenseAction() : Boolean
      {
         return this._data.hasOwnProperty(this.RECATION_TAG);
      }
      
      public function get hasComplexSkill() : Boolean
      {
         return Boolean(this._data) && this._data.hasOwnProperty(this.TAG_SUB_SKILL);
      }
      
      public function set data(param1:Object) : void
      {
         this.reset();
         this._data = param1;
         this.parse();
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function get list() : Vector.<DefenseADT>
      {
         var _loc1_:uint = this._list.length;
         var _loc2_:Vector.<DefenseADT> = new Vector.<DefenseADT>();
         var _loc3_:uint = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_.push(this._list[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getCurrentLevelPersonList() : Object
      {
         var _loc4_:int = 0;
         var _loc1_:Object = new Object();
         var _loc2_:int = int(this._list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = 0;
            if(_loc1_[this._list[_loc3_].uid] != null)
            {
               _loc4_ = int(_loc1_[this._list[_loc3_].uid]);
            }
            _loc1_[this._list[_loc3_].uid] = _loc4_ + this._list[_loc3_].allDamage;
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getAllChildrenSkillList() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc1_:Array = [];
         if(this.currentLevelSkill > 0)
         {
            _loc1_.push(this.currentLevelSkill);
         }
         if(Boolean(this.subDenfseCommand) && this.subDenfseCommand.length > 0)
         {
            _loc2_ = int(this.subDenfseCommand.length);
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc5_ = this.subDenfseCommand[_loc4_].getAllChildrenSkillList();
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  _loc3_ = int(_loc5_[_loc6_]);
                  if(_loc3_ > 0 && _loc1_.indexOf(_loc3_) < 0)
                  {
                     _loc1_.push(_loc3_);
                  }
                  _loc6_++;
               }
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      public function getAllChildrenPersonList() : Object
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc1_:Object = new Object();
         var _loc2_:int = int(this._list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = 0;
            if(_loc1_[this._list[_loc3_].uid] != null)
            {
               _loc4_ = int(_loc1_[this._list[_loc3_].uid]);
            }
            _loc1_[this._list[_loc3_].uid] = _loc4_ + this._list[_loc3_].allDamage;
            _loc4_ = 0;
            _loc3_++;
         }
         if(Boolean(this.subDenfseCommand) && this.subDenfseCommand.length >= 1)
         {
            _loc2_ = int(this.subDenfseCommand.length);
            _loc5_ = 0;
            while(_loc5_ < _loc2_)
            {
               _loc6_ = this.subDenfseCommand[_loc5_].getCurrentLevelPersonList();
               for(_loc7_ in _loc6_)
               {
                  if(_loc1_[_loc7_] != null)
                  {
                     _loc4_ = int(_loc1_[_loc7_]);
                  }
                  _loc1_[_loc7_] = _loc4_ + _loc6_[_loc7_];
                  _loc4_ = 0;
               }
               _loc5_++;
            }
         }
         return _loc1_;
      }
      
      public function get beAttackList() : Vector.<DefenseADT>
      {
         var _loc1_:uint = this._list.length;
         var _loc2_:Vector.<DefenseADT> = new Vector.<DefenseADT>();
         var _loc3_:uint = 0;
         while(_loc3_ < _loc1_)
         {
            if(this._list[_loc3_].haveSkillDamageInfo || this._list[_loc3_].actionType == 2)
            {
               _loc2_.push(this._list[_loc3_]);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get skillStartTargetID() : uint
      {
         return this._skillStartTargetID;
      }
      
      public function get rage() : int
      {
         return this._rage;
      }
      
      public function get subDenfseCommand() : Vector.<DefenseADTList>
      {
         return this._subDenfseCommand;
      }
      
      public function get currentLevelSkill() : int
      {
         return this._skillId;
      }
      
      public function deathSkillIds() : Array
      {
         var _loc4_:DefenseADT = null;
         var _loc1_:int = int(this._list.length);
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = this._list[_loc3_] as DefenseADT;
            if(_loc4_.deathSkillId != 0)
            {
               _loc2_.push(_loc4_.uid);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function isHasBench() : Boolean
      {
         var _loc3_:AttackADT = null;
         var _loc4_:Array = null;
         var _loc1_:uint = this._subDenfseCommand.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = new AttackADT();
            _loc3_.attackData = this._subDenfseCommand[_loc2_].data;
            _loc4_ = _loc3_.benchInfoArr;
            if((Boolean(_loc4_)) && _loc4_.length > 0)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function isHasReborn() : Boolean
      {
         var _loc3_:AttackADT = null;
         var _loc4_:Array = null;
         var _loc1_:uint = this._subDenfseCommand.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = new AttackADT();
            _loc3_.attackData = this._subDenfseCommand[_loc2_].data;
            _loc4_ = _loc3_.rebornInfoArr;
            if((Boolean(_loc4_)) && _loc4_.length > 0)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
   }
}

