package game.data.seaSoul
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.manager.StarfishInfo;
   import game.net.NetConst;
   
   public class SeaSoulData extends BindableData
   {
      
      private var _seaSoulNum:int;
      
      private var _openBigPalaceIds:Array;
      
      private var _openPalaceIds:Array;
      
      private var _openSeafishIds:Array;
      
      private var _allOpenStarfishIds:Array = [];
      
      private var _allOpenPalaceIds:Array = [];
      
      private var _bigPalaceXMLObj:Dictionary = new Dictionary();
      
      private var _palaceXMLObj:Dictionary = new Dictionary();
      
      private var _starfishXMLObj:Dictionary = new Dictionary();
      
      private var _allGiftPropertyDic:Dictionary = new Dictionary();
      
      private var _allNormalPropertyDic:Dictionary = new Dictionary();
      
      public function SeaSoulData()
      {
         super();
         this.initData();
      }
      
      private function initData() : void
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:XML = null;
         var _loc5_:XML = null;
         var _loc6_:XML = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc11_:Array = null;
         var _loc12_:String = null;
         var _loc1_:XML = XmlManager.getXml("palaceBig");
         for each(_loc2_ in _loc1_.children())
         {
            _loc7_ = _loc2_.@seapalaceId.split(",");
            _loc8_ = [];
            for each(_loc9_ in _loc7_)
            {
               _loc8_.push(int(_loc9_));
            }
            this._bigPalaceXMLObj[int(_loc2_.@id)] = _loc8_;
         }
         _loc3_ = XmlManager.getXml("palace");
         for each(_loc4_ in _loc3_.children())
         {
            _loc10_ = _loc4_.@starfishId.split(",");
            _loc11_ = [];
            for each(_loc12_ in _loc10_)
            {
               _loc11_.push(int(_loc12_));
            }
            this._palaceXMLObj[int(_loc4_.@id)] = [int(_loc4_.@affixId),int(_loc4_.@affixValue),_loc11_];
         }
         _loc5_ = XmlManager.getXml("starfish");
         for each(_loc6_ in _loc5_.children())
         {
            this._starfishXMLObj[int(_loc6_.@id)] = [int(_loc6_.@affixId),int(_loc6_.@affixValue)];
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_SEASOUL_INFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this._seaSoulNum = param1.curSeasoul;
         this._openBigPalaceIds = param1.curPalaceBigs;
         this._openPalaceIds = param1.finishedPalaces;
         this._openSeafishIds = param1.finishedStarfishes;
         this.updateAllStarfish();
      }
      
      public function get seaSoulNum() : int
      {
         return this._seaSoulNum;
      }
      
      public function set seaSoulNum(param1:int) : void
      {
         this._seaSoulNum = param1;
      }
      
      public function get openBigPalaceIds() : Array
      {
         return this._openBigPalaceIds;
      }
      
      public function set openBigPalaceIds(param1:Array) : void
      {
         this._openBigPalaceIds = param1;
      }
      
      public function addBigPalaceId(param1:int) : void
      {
         this._openBigPalaceIds.push(param1);
      }
      
      public function get curBigPalaceId() : int
      {
         var _loc1_:int = 0;
         var _loc2_:PalaceBigInfo = null;
         var _loc3_:Boolean = false;
         for each(_loc1_ in this._openBigPalaceIds)
         {
            _loc2_ = SeaSoulManager.getBigPalaceInfoById(_loc1_);
            _loc3_ = this._openBigPalaceIds.indexOf(_loc2_.nextOpenPalaceId) != -1 ? true : false;
            if(!_loc3_)
            {
               return _loc1_;
            }
         }
         return 0;
      }
      
      public function get openPalaceIds() : Array
      {
         return this._openPalaceIds;
      }
      
      public function set openPalaceIds(param1:Array) : void
      {
         this._openPalaceIds = param1;
      }
      
      public function updatePalaceIds(param1:int) : void
      {
         if(param1 == 0)
         {
            this._openPalaceIds.length = 0;
         }
         else
         {
            this._openPalaceIds.push(param1);
         }
      }
      
      public function get curPalaceId() : int
      {
         var _loc1_:int = 0;
         var _loc2_:PalaceBigInfo = null;
         var _loc3_:PalaceInfo = null;
         if(this._openPalaceIds.length == 0)
         {
            _loc2_ = SeaSoulManager.getBigPalaceInfoById(this.curBigPalaceId);
            return _loc2_.palaceIds[0];
         }
         for each(_loc1_ in this._openPalaceIds)
         {
            _loc3_ = SeaSoulManager.getPalaceInfoById(_loc1_);
            if(_loc3_.nextPalaceId != 0 && this.openPalaceIds.indexOf(_loc3_.nextPalaceId) == -1)
            {
               return _loc3_.nextPalaceId;
            }
         }
         return 0;
      }
      
      public function get openStarfishIds() : Array
      {
         return this._openSeafishIds;
      }
      
      public function set openStarfishIds(param1:Array) : void
      {
         this._openSeafishIds = param1;
      }
      
      public function updateSeafishIds(param1:int) : void
      {
         if(param1 == 0)
         {
            this._openSeafishIds.length = 0;
         }
         else
         {
            this._openSeafishIds.push(param1);
         }
      }
      
      public function get curStarfishId() : int
      {
         var _loc1_:int = 0;
         var _loc2_:PalaceInfo = null;
         var _loc3_:StarfishInfo = null;
         for each(_loc1_ in this.openStarfishIds)
         {
            _loc3_ = SeaSoulManager.getStarfishInfoById(_loc1_);
            if(this.openStarfishIds.indexOf(_loc3_.nextSeafishId) == -1)
            {
               return _loc3_.nextSeafishId;
            }
         }
         _loc2_ = SeaSoulManager.getPalaceInfoById(this.curPalaceId);
         if(!_loc2_)
         {
            return 0;
         }
         return _loc2_.starfishIds[0];
      }
      
      public function updateAllStarfish() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:int = int(this._openBigPalaceIds.length);
         this._allOpenStarfishIds.length = 0;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = int(this._openBigPalaceIds[_loc2_]);
            if(_loc3_ != this.curBigPalaceId)
            {
               _loc4_ = this._bigPalaceXMLObj[_loc3_];
            }
            else
            {
               _loc4_ = this.openPalaceIds;
               this._allOpenStarfishIds = this._allOpenStarfishIds.concat(this.openStarfishIds);
            }
            for each(_loc5_ in _loc4_)
            {
               this._allOpenStarfishIds = this._allOpenStarfishIds.concat(this._palaceXMLObj[_loc5_][2]);
            }
            _loc2_++;
         }
      }
      
      public function get canUpgradeBigPalace() : Boolean
      {
         var _loc1_:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(this.curBigPalaceId);
         var _loc2_:int = _loc1_.nextOpenPalaceId;
         var _loc3_:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(_loc2_);
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc4_:Array = _loc1_.palaceIds;
         return _loc4_.length == this.openPalaceIds.length ? true : false;
      }
      
      public function resetAvailable() : void
      {
         _available = false;
      }
      
      public function getGiftFightValue(param1:int) : Number
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PalaceBigInfo = null;
         var _loc8_:Array = null;
         var _loc2_:Number = 0;
         var _loc3_:int = int(this._openBigPalaceIds.length);
         this._allOpenPalaceIds.length = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = int(this._openBigPalaceIds[_loc4_]);
            _loc7_ = SeaSoulManager.getBigPalaceInfoById(_loc6_);
            if(_loc6_ != this.curBigPalaceId)
            {
               this._allOpenPalaceIds = this._allOpenPalaceIds.concat(this._bigPalaceXMLObj[_loc6_]);
            }
            else
            {
               this._allOpenPalaceIds = this._allOpenPalaceIds.concat(this.openPalaceIds);
            }
            _loc4_++;
         }
         for each(_loc5_ in this._allOpenPalaceIds)
         {
            if(this._palaceXMLObj[_loc5_])
            {
               _loc8_ = this._palaceXMLObj[_loc5_];
               if(_loc8_[0] == param1)
               {
                  _loc2_ += _loc8_[1];
               }
            }
         }
         this._allGiftPropertyDic[param1] = _loc2_;
         return _loc2_;
      }
      
      public function getNormalFightValue(param1:int) : Number
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Number = 0;
         for each(_loc3_ in this._allOpenStarfishIds)
         {
            if(this._starfishXMLObj[_loc3_])
            {
               _loc4_ = this._starfishXMLObj[_loc3_];
               if(_loc4_[0] == param1)
               {
                  _loc2_ += _loc4_[1];
               }
            }
         }
         this._allNormalPropertyDic[param1] = _loc2_;
         return _loc2_;
      }
      
      public function get allOpenStarfishIds() : Array
      {
         return this._allOpenStarfishIds;
      }
      
      public function get allOpenPalaceIds() : Array
      {
         return this._allOpenPalaceIds;
      }
      
      public function get allGiftPropertyDic() : Dictionary
      {
         return this._allGiftPropertyDic;
      }
      
      public function get allNormalPropertyDic() : Dictionary
      {
         return this._allNormalPropertyDic;
      }
   }
}

