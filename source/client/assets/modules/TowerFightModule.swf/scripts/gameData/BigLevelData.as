package gameData
{
   import game.mvc.AppFacade;
   import mmo.ui.control.slot.SlotTemplete;
   import proxy.TowerFightProxy;
   import util.CombineItemTool;
   import util.XMLTool;
   
   public class BigLevelData
   {
      
      public var id:String;
      
      public var name:String;
      
      public var des:String;
      
      public var levelIndex:uint;
      
      public var isHideLevelType:Boolean;
      
      public var needLevel:uint;
      
      public var needDefeatArmyid:uint;
      
      public var passAnimationName:String;
      
      public var canChallengeNumOfEachDay:String;
      
      public var imgName:String;
      
      public var smallLevelList:Array;
      
      public var hasChallengeNum:uint;
      
      public var isPassed:Boolean;
      
      public var hasGetBelly:uint;
      
      public var hasGetExperience:uint;
      
      public var hasGetItems:Array;
      
      public var isChallenging:Boolean;
      
      public var currentChallengeSmallLevelid:String;
      
      public var hideLevel:BigLevelData;
      
      public var parentBigLevel:BigLevelData;
      
      public var hideLevelIsOpen:Boolean;
      
      public var isOpen:Boolean;
      
      public var hideLevelid:uint;
      
      private var bigLevelMap:Object;
      
      private var xml:XML;
      
      protected var _smallLevelModelList:Vector.<SmallLevelData>;
      
      public var canGetBely:uint;
      
      public var canGetExp:uint;
      
      public var canGetEnergyStone:uint;
      
      public var canGetElementStone:uint;
      
      public var canGetDemonKernel:uint;
      
      public var canGetItems:Vector.<SlotTemplete>;
      
      protected var _getThings:SmallLevelGetThingsData;
      
      public const TAG_ID:String = "id";
      
      public const TAG_NAME:String = "name";
      
      public const TAG_DES:String = "des";
      
      public const TAG_TYPE:String = "type";
      
      public const TAG_NEED_LEVEL:String = "openLevel";
      
      public const TAG_INDEX:String = "index";
      
      public const TAG_NEED_DEFEAT_ARMY_ID:String = "openDefeateArmy";
      
      public const TAG_PASS_ANIMATION:String = "passAnimation";
      
      public const TAG_CAN_CHALLENGE_NUM_OF_EACHDAY:String = "maxPlayTimeEachDay";
      
      public const TAG_IMAGE_NAME:String = "icon";
      
      public const TAG_TEAM_LIST:String = "smallLevelList";
      
      public const TAG_WHIMYSHIRE:String = "whimyshire";
      
      protected var _endSmallLevelData:SmallLevelData;
      
      protected var _startSmallLevelData:SmallLevelData;
      
      public var progressOfSmall:uint;
      
      public var hasGiftTotalNum:uint = 0;
      
      public var currentGiftNum:uint = 0;
      
      public function BigLevelData()
      {
         super();
         this._getThings = new SmallLevelGetThingsData();
      }
      
      public function dispose() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:int = 0;
         this.canGetItems = new Vector.<SlotTemplete>();
         this._getThings = new SmallLevelGetThingsData();
         if(this._smallLevelModelList)
         {
            _loc1_ = this._smallLevelModelList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._smallLevelModelList[_loc2_].dispose();
               _loc2_++;
            }
         }
         this.xml = null;
         this.bigLevelMap = new Object();
         this.parentBigLevel = null;
         this.hideLevel = null;
         this.hasGetItems = [];
         this._endSmallLevelData = null;
         this._startSmallLevelData = null;
      }
      
      public function addGetThing(param1:SmallLevelGetThingsData) : void
      {
         this._getThings = this._getThings.add(param1);
      }
      
      public function clear() : void
      {
         this._getThings = new SmallLevelGetThingsData();
      }
      
      public function setProgress(param1:uint, param2:Boolean = true) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         var _loc3_:SmallLevelData = this.indexSmallLevelData(param1);
         if(_loc3_)
         {
            _loc4_ = uint(_loc3_.levelIndex);
            _loc5_ = this.smallLevelModelList.length;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               if(_loc4_ > uint(this.smallLevelModelList[_loc6_].levelIndex))
               {
                  this.setPassByid(uint(this.smallLevelModelList[_loc6_].id));
               }
               _loc6_++;
            }
            if(param2)
            {
               _loc3_.isPassed = true;
            }
         }
      }
      
      public function indexSmallLevelData(param1:uint) : SmallLevelData
      {
         var _loc2_:uint = this.smallLevelModelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1 == uint(this.smallLevelModelList[_loc3_].id))
            {
               return this.smallLevelModelList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function setPassByid(param1:uint) : void
      {
         var _loc2_:uint = this.smallLevelModelList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(uint(this.smallLevelModelList[_loc3_].id) == param1)
            {
               if(this.smallLevelModelList[_loc3_].isHasSpecalGift && !this.smallLevelModelList[_loc3_].isPassed)
               {
                  ++this.currentGiftNum;
                  if(this.currentGiftNum > this.hasGiftTotalNum)
                  {
                     this.currentGiftNum = this.hasGiftTotalNum;
                  }
               }
               this.smallLevelModelList[_loc3_].isPassed = true;
               return;
            }
            _loc3_++;
         }
      }
      
      public function setAllSmallLevelPass() : void
      {
         var _loc1_:uint = this.smallLevelModelList.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.smallLevelModelList[_loc2_].isPassed = true;
            _loc2_++;
         }
         this.currentGiftNum = this.hasGiftTotalNum;
      }
      
      public function iniBigLevelData(param1:XML) : void
      {
         this.xml = param1;
         this.id = XMLTool.getXMLfProperty(this.xml,this.TAG_ID);
         this.name = XMLTool.getXMLfProperty(this.xml,this.TAG_NAME);
         this.des = XMLTool.getXMLfProperty(this.xml,this.TAG_DES);
         this.isHideLevelType = XMLTool.getXMLfProperty(this.xml,this.TAG_TYPE) == "1";
         this.needLevel = uint(XMLTool.getXMLfProperty(this.xml,this.TAG_NEED_LEVEL));
         this.needDefeatArmyid = uint(XMLTool.getXMLfProperty(this.xml,this.TAG_NEED_DEFEAT_ARMY_ID));
         this.passAnimationName = XMLTool.getXMLfProperty(this.xml,this.TAG_PASS_ANIMATION);
         this.passAnimationName = XMLTool.getXMLfProperty(this.xml,this.TAG_CAN_CHALLENGE_NUM_OF_EACHDAY);
         this.imgName = XMLTool.getXMLfProperty(this.xml,this.TAG_IMAGE_NAME);
         this.hideLevelid = uint(XMLTool.getXMLfProperty(this.xml,this.TAG_WHIMYSHIRE));
         this.smallLevelList = XMLTool.getXMLfProperty(this.xml,this.TAG_TEAM_LIST).split(",");
         this.levelIndex = uint(XMLTool.getXMLfProperty(this.xml,this.TAG_INDEX));
      }
      
      public function get getThings() : SmallLevelGetThingsData
      {
         return this._getThings;
      }
      
      public function get smallLevelModelList() : Vector.<SmallLevelData>
      {
         var _loc1_:uint = 0;
         var _loc2_:TowerFightProxy = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Date = null;
         var _loc6_:SmallLevelData = null;
         var _loc7_:XMLList = null;
         if(this._smallLevelModelList == null)
         {
            this._smallLevelModelList = new Vector.<SmallLevelData>();
            _loc1_ = 0;
            _loc1_ = this.smallLevelList.length;
            _loc2_ = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
            this.canGetItems = new Vector.<SlotTemplete>();
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               _loc5_ = new Date();
               _loc6_ = new SmallLevelData();
               _loc6_.bigLevelid = this.id;
               _loc7_ = _loc2_.xmlData.indexSmallTeamXML(uint(this.smallLevelList[_loc3_]));
               _loc6_.ini(_loc7_);
               if(_loc6_.isHasSpecalGift)
               {
                  ++this.hasGiftTotalNum;
               }
               this.canGetBely += _loc6_.canGetBelly;
               this.canGetExp += _loc6_.canGetExperience;
               this.canGetEnergyStone += _loc6_.rewardEnergyStone;
               this.canGetElementStone += _loc6_.rewardElementStone;
               this.canGetDemonKernel += _loc6_.rewardDemonKernel;
               if(Boolean(_loc6_.mustGetItemsList) && _loc6_.mustGetItemsList.length > 0)
               {
                  this.canGetItems = this.canGetItems.concat(_loc6_.mustGetItemsList);
               }
               this._smallLevelModelList.push(_loc6_);
               if(_loc6_.nextLevelid == 0)
               {
                  this._endSmallLevelData = _loc6_;
               }
               if(_loc6_.levelIndex == 1)
               {
                  this._startSmallLevelData = _loc6_;
               }
               _loc3_++;
            }
            _loc4_ = "";
            if(this.startSmallLevelData == null)
            {
               _loc4_ = "大层：" + this.id + "未发现开始小层\n";
            }
            if(this.endSmallLevelData == null)
            {
               _loc4_ += "大层：" + this.id + "未发现结束小层";
            }
            if(_loc4_ != "")
            {
               throw new Error(_loc4_);
            }
            this.canGetItems = CombineItemTool.combineSame(this.canGetItems);
         }
         return this._smallLevelModelList;
      }
      
      public function get endSmallLevelData() : SmallLevelData
      {
         if(this._endSmallLevelData == null)
         {
            this.smallLevelModelList;
         }
         return this._endSmallLevelData;
      }
      
      public function get startSmallLevelData() : SmallLevelData
      {
         if(this._startSmallLevelData == null)
         {
            this.smallLevelModelList;
         }
         return this._startSmallLevelData;
      }
   }
}

