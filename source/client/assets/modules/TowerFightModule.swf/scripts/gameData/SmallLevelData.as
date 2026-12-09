package gameData
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.CopyManager;
   import mmo.ui.control.slot.SlotTemplete;
   import util.XMLTool;
   import util.time.TimeManager;
   
   public class SmallLevelData
   {
      
      public var standName:String;
      
      public var playerUsedFromationid:String;
      
      public var levelIndex:uint;
      
      public var nextLevelid:uint;
      
      public var npcList:Array;
      
      public var npcDataList:Vector.<NPCHeroData>;
      
      public var npcTime:uint;
      
      public var npcMaxUse:uint;
      
      public var treasureBoxIconName:String;
      
      public var canGetBelly:uint;
      
      public var canGetExperience:uint;
      
      public var mustGetItemsIDList:Array;
      
      public var mustGetItemsList:Vector.<SlotTemplete>;
      
      public var mustGetItemDes:Vector.<String>;
      
      public var hasGetItems:Array;
      
      public var isSpecialArmy:Boolean;
      
      public var isNPCMode:Boolean;
      
      public var bigLevelid:String;
      
      public var id:String;
      
      public var isHasSpecalGift:Boolean;
      
      public var chooseNPCList:Array;
      
      public var name:String;
      
      public var canSkipMovie:Boolean;
      
      public var isPassed:Boolean;
      
      public var canJumpBattleAnimation:Boolean;
      
      public var arymid:String;
      
      protected var _armyData:Army;
      
      protected var formationHistory:Object;
      
      private var _formationNum:uint = 0;
      
      public var level:String;
      
      protected var xml:XMLList;
      
      private var _rewardEnergyStone:uint;
      
      private var _rewardElementStone:uint;
      
      private var _rewardDemonKernel:uint;
      
      public const TAG_ID:String = "id";
      
      public const TAG_NAME:String = "name";
      
      public const TAG_NIG_LEVEL_ID:String = "parentid";
      
      public const TAG_DES:String = "des";
      
      public const TAG_NEXT:String = "next";
      
      public const TAG_NPC:String = "NPCMode";
      
      public const TAG_LIST:String = "NPCList";
      
      public const TAG_NPC_MAX_USE:String = "maxNPCNum";
      
      public const TAG_AYMY_ID:String = "armyid";
      
      public const TAG_IS_SPECIAL_ARMY:String = "isSpecialArmy";
      
      public const TAG_GIFT_BOX_ICON:String = "smallBoxIcon";
      
      public const TAG_BELLY:String = "belly";
      
      public const TAG_EXP:String = "exp";
      
      public const TAG_MUST_GET_ITEM_LIST:String = "passGetList";
      
      public const TAG_MODLE_NAME:String = "modleName";
      
      public const TAG_LEVELINDEX:String = "Levelindex";
      
      public const TAG_REWARDENERGYSTONE:String = "rewardEnergyStone";
      
      public const TAG_REWARDELEMENTSTONE:String = "rewardElementStone";
      
      public const TAG_REWARDDEMONKERNEL:String = "rewardDemonKernel";
      
      public var npcData:Object;
      
      private var timeRefresh:uint = 86400000;
      
      public function SmallLevelData()
      {
         super();
      }
      
      public function praseNCPData(param1:Object) : void
      {
      }
      
      public function dispose() : void
      {
         this.xml = null;
         this.formationHistory = null;
         this._armyData = null;
         this.hasGetItems = [];
         this.mustGetItemsList = new Vector.<SlotTemplete>();
         this.mustGetItemsIDList = [];
         this.npcDataList = new Vector.<NPCHeroData>();
      }
      
      public function ini(param1:XMLList) : void
      {
         var _loc3_:SlotTemplete = null;
         var _loc4_:Array = null;
         this.xml = param1;
         this.id = XMLTool.getXMLListfProperty(this.xml,this.TAG_ID);
         this.bigLevelid = XMLTool.getXMLListfProperty(this.xml,this.TAG_NIG_LEVEL_ID);
         if(XMLTool.getXMLListfProperty(this.xml,this.TAG_NEXT) == "")
         {
            this.nextLevelid = 0;
         }
         else
         {
            this.nextLevelid = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_NEXT));
         }
         this.isNPCMode = XMLTool.getXMLListfProperty(this.xml,this.TAG_NPC) == "1";
         this.npcList = XMLTool.getXMLListfProperty(this.xml,this.TAG_LIST).split(",");
         this.npcDataList = new Vector.<NPCHeroData>();
         this.npcMaxUse = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_NPC_MAX_USE));
         this.arymid = XMLTool.getXMLListfProperty(this.xml,this.TAG_AYMY_ID);
         this.name = XMLTool.getXMLListfProperty(this.xml,this.TAG_NAME);
         this.isHasSpecalGift = XMLTool.getXMLListfProperty(this.xml,this.TAG_IS_SPECIAL_ARMY) == "1";
         this.treasureBoxIconName = XMLTool.getXMLListfProperty(this.xml,this.TAG_GIFT_BOX_ICON);
         this.canGetBelly = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_BELLY));
         this.canGetExperience = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_EXP));
         this.levelIndex = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_LEVELINDEX));
         this.standName = XMLTool.getXMLListfProperty(this.xml,this.TAG_MODLE_NAME);
         this._rewardEnergyStone = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_REWARDENERGYSTONE));
         this._rewardElementStone = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_REWARDELEMENTSTONE));
         this._rewardDemonKernel = uint(XMLTool.getXMLListfProperty(this.xml,this.TAG_REWARDDEMONKERNEL));
         var _loc2_:int = 0;
         this.mustGetItemsIDList = XMLTool.getXMLListfProperty(this.xml,this.TAG_MUST_GET_ITEM_LIST).split(",");
         this.mustGetItemsList = new Vector.<SlotTemplete>();
         this.mustGetItemDes = new Vector.<String>();
         if(this.mustGetItemsIDList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.mustGetItemsIDList.length)
            {
               if(this.mustGetItemsIDList[_loc2_] != "")
               {
                  _loc4_ = this.mustGetItemsIDList[_loc2_].split("|");
                  _loc3_ = new SlotTemplete();
                  _loc3_.tempID = _loc4_[0];
                  _loc3_.num = 1;
                  this.mustGetItemsList.push(_loc3_);
                  this.mustGetItemDes.push(_loc4_[1]);
               }
               _loc2_++;
            }
         }
      }
      
      public function iniNPCData() : void
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         var _loc3_:NPCHeroData = null;
         if(Boolean(this.npcData) && this.npcDataList.length == 0)
         {
            this.npcDataList = new Vector.<NPCHeroData>();
            this.npcTime = this.npcData.npc_time;
            _loc1_ = this.npcData.npc_list;
            for(_loc2_ in _loc1_)
            {
               _loc3_ = new NPCHeroData();
               _loc3_.ini(uint(_loc2_));
               this.npcDataList.push(_loc3_);
            }
         }
      }
      
      public function refreshNPCList() : void
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         var _loc3_:NPCHeroData = null;
         if(this.npcData)
         {
            this.npcDataList = new Vector.<NPCHeroData>();
            this.npcTime = this.npcData.npc_time;
            _loc1_ = this.npcData.npc_list;
            for(_loc2_ in _loc1_)
            {
               _loc3_ = new NPCHeroData();
               _loc3_.ini(uint(_loc2_));
               _loc3_.skill = _loc1_[uint(_loc2_)].skill;
               this.npcDataList.push(_loc3_);
            }
         }
      }
      
      public function iniNPC(param1:Object) : void
      {
         this.npcData = param1;
      }
      
      public function get isOutTime() : Boolean
      {
         if(Boolean(this.npcDataList) && this.npcDataList.length > 0)
         {
            if(TimeManager.getInstance().getDate() - this.npcTime >= this.timeRefresh)
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      public function setNPCSelected(param1:Array) : void
      {
         var _loc4_:uint = 0;
         var _loc2_:uint = this.npcDataList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = uint(this.npcDataList[_loc3_].npcHero.htid);
            if(param1.indexOf(_loc4_) >= 0)
            {
               this.npcDataList[_loc3_].selected = true;
            }
            _loc3_++;
         }
      }
      
      public function setNPCSelectedState(param1:uint, param2:Boolean) : void
      {
         var _loc3_:NPCHeroData = this.indexNPC(param1);
         if(_loc3_)
         {
            _loc3_.selected = param2;
         }
      }
      
      public function resetNPCSelectedState() : void
      {
         var _loc1_:uint = this.npcDataList.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.npcDataList[_loc2_].selected = false;
            _loc2_++;
         }
      }
      
      public function indexNPC(param1:uint) : NPCHeroData
      {
         var _loc2_:uint = this.npcDataList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1 == this.npcDataList[_loc3_].npcHero.htid)
            {
               return this.npcDataList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function addFormationHistory(param1:FormationData) : void
      {
         if(this.formationHistory == null)
         {
            this.formationHistory = new Object();
         }
         if(this.formationHistory[param1.formationID] == null)
         {
            ++this._formationNum;
         }
         this.formationHistory[param1.formationID] = param1;
      }
      
      public function getNPCFormationList(param1:uint) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = this.getFormationdata(param1).heroList;
         var _loc3_:Array = [];
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] != "" && _loc2_[_loc4_] != "0" && _loc2_[_loc4_] != 0)
               {
                  if(MainData.getInstance().groupData.indexHeroByid(_loc2_[_loc4_]) == null)
                  {
                     _loc3_.push(_loc4_);
                  }
               }
               _loc4_++;
            }
         }
         return _loc3_;
      }
      
      public function getFormationdata(param1:uint) : FormationData
      {
         if(this.formationHistory == null)
         {
            this.formationHistory = new Object();
         }
         if(this.formationHistory[param1] == null)
         {
            return this.copyMainFormation(param1);
         }
         var _loc2_:int = int(MainData.getInstance().ownFormationsData.benchId[param1]);
         var _loc3_:Array = this.formationHistory[param1].heroList;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc2_ == _loc3_[_loc4_])
            {
               _loc3_[_loc4_] = 0;
               break;
            }
            _loc4_++;
         }
         this.formationHistory[param1].heroList = _loc3_;
         return this.formationHistory[param1];
      }
      
      public function removeAllNPCInFormation() : void
      {
         var _loc1_:String = null;
         var _loc2_:FormationData = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         for(_loc1_ in this.formationHistory)
         {
            _loc2_ = this.formationHistory[_loc1_];
            _loc3_ = [];
            if(_loc2_)
            {
               _loc4_ = _loc2_.heroList;
               _loc5_ = _loc4_.length;
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  if(int(_loc4_[_loc6_]) > 0 && Boolean(MainData.getInstance().groupData.indexHeroByid(_loc4_[_loc6_])))
                  {
                     _loc3_.push(_loc4_[_loc6_]);
                  }
                  else
                  {
                     _loc3_.push(0);
                  }
                  _loc6_++;
               }
               _loc2_.heroList = _loc3_;
            }
         }
      }
      
      public function copyAllFromMainData() : void
      {
         var _loc4_:FormationData = null;
         this.formationHistory = new Object();
         var _loc1_:Array = MainData.getInstance().ownFormationsData.formationsList;
         var _loc2_:uint = _loc1_.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            this.copyMainFormation(_loc4_.formationID);
            _loc3_++;
         }
      }
      
      public function copyMainFormation(param1:uint) : FormationData
      {
         var _loc2_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(param1);
         var _loc3_:FormationData = FormationManager.getFormationBaseInfoByID(param1);
         _loc3_.level = _loc2_.level;
         _loc3_.heroList = _loc2_.heroList.concat();
         if(this.formationHistory[_loc3_.formationID] == null)
         {
            ++this._formationNum;
         }
         this.formationHistory[_loc3_.formationID] = _loc3_;
         return _loc3_;
      }
      
      public function copyEmptyFormation(param1:uint) : FormationData
      {
         var _loc2_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(param1);
         var _loc3_:FormationData = FormationManager.getFormationBaseInfoByID(param1);
         _loc3_.level = _loc2_.level;
         _loc3_.heroList = [0,0,0,0,0,0,0,0,0];
         if(this.formationHistory[_loc3_.formationID] == null)
         {
            ++this._formationNum;
         }
         this.formationHistory[_loc3_.formationID] = _loc3_;
         return _loc3_;
      }
      
      public function createAllEmptey() : void
      {
         var _loc4_:FormationData = null;
         var _loc5_:FormationData = null;
         this.formationHistory = new Object();
         var _loc1_:Array = MainData.getInstance().ownFormationsData.formationsList;
         var _loc2_:uint = _loc1_.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            _loc5_ = FormationManager.getFormationBaseInfoByID(_loc4_.formationID);
            _loc5_.level = _loc4_.level;
            _loc5_.heroList = [0,0,0,0,0,0,0,0,0];
            this.formationHistory[_loc4_.formationID] = _loc5_;
            _loc3_++;
         }
         this._formationNum = _loc2_;
      }
      
      public function clearFormationData() : void
      {
         this.formationHistory = null;
         this._formationNum = 0;
      }
      
      public function get formationNum() : uint
      {
         return this._formationNum;
      }
      
      public function get armyData() : Army
      {
         if(this._armyData == null)
         {
            this._armyData = CopyManager.getArmy(int(this.arymid));
         }
         return this._armyData;
      }
      
      public function get rewardEnergyStone() : uint
      {
         return this._rewardEnergyStone;
      }
      
      public function get rewardElementStone() : uint
      {
         return this._rewardElementStone;
      }
      
      public function get rewardDemonKernel() : uint
      {
         return this._rewardDemonKernel;
      }
   }
}

