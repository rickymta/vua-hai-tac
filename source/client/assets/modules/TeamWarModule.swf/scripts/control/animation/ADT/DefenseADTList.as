package control.animation.ADT
{
   public class DefenseADTList
   {
      
      private var _list:Vector.<DefenseADT>;
      
      private var _skillId:uint;
      
      private var _data:Object;
      
      private var _skillStartTargetID:uint;
      
      private var _rage:int;
      
      private var _subDenfseCommand:Vector.<DefenseADTList>;
      
      private const TAG:String = "arrReaction";
      
      private const SKILL_TAG:String = "action";
      
      private const SKILL_START_ID:String = "defender";
      
      private const BUFF_ADD_TAGE_NAME:String = "arrEnBuffer";
      
      private const BUFF_REMOVE_TAGE_NAME:String = "arrDebuffer";
      
      private const RAGE_TAGE_NAME:String = "rage";
      
      private const TAG_SUB_SKILL:String = "arrChild";
      
      public function DefenseADTList()
      {
         super();
      }
      
      private function reset() : void
      {
         this._list = new Vector.<DefenseADT>();
      }
      
      private function parse() : void
      {
         var _loc1_:Array = null;
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:DefenseADT = null;
         var _loc5_:Array = null;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:DefenseADTList = null;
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
            this._skillStartTargetID;
            if(this._data.hasOwnProperty(this.TAG))
            {
               _loc1_ = this._data[this.TAG] as Array;
               _loc2_ = _loc1_.length;
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  _loc4_ = new DefenseADT();
                  _loc4_.setDefenseData(_loc1_[_loc3_],this._skillId);
                  this._list.push(_loc4_);
                  _loc3_++;
               }
            }
            if(this._data.hasOwnProperty(this.RAGE_TAGE_NAME))
            {
               this._rage = int(this._data[this.RAGE_TAGE_NAME]);
            }
            else
            {
               this._rage = 0;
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
               _loc5_ = this._data[this.TAG_SUB_SKILL];
               if((Boolean(_loc5_)) && _loc5_.length > 0)
               {
                  _loc6_ = _loc5_.length;
                  _loc7_ = 0;
                  while(_loc7_ < _loc6_)
                  {
                     _loc8_ = new DefenseADTList();
                     _loc8_.data = _loc5_[_loc7_];
                     this._subDenfseCommand.push(_loc8_);
                     _loc7_++;
                  }
               }
            }
         }
      }
      
      public function get hasDefenseAction() : Boolean
      {
         return this._data.hasOwnProperty(this.TAG);
      }
      
      public function get data() : Object
      {
         return this._data;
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
      
      public function get beAttackList() : Vector.<DefenseADT>
      {
         var _loc1_:uint = this._list.length;
         var _loc2_:Vector.<DefenseADT> = new Vector.<DefenseADT>();
         var _loc3_:uint = 0;
         while(_loc3_ < _loc1_)
         {
            if(this._list[_loc3_].haveSkillDamageInfo)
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
   }
}

