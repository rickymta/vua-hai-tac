package game.data.rideDecoration
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.DecorationSuitInfo;
   import game.modules.rideDecoration.manager.EquipPositionInfo;
   import game.net.NetConst;
   
   public class RideDecorationData extends BindableData
   {
      
      private var _resource:int;
      
      private var _suitInfo:Object = {};
      
      private var _positionInfo:Object = {};
      
      private var _naturOldInfo:Object = {};
      
      private var _natureNewInfo:Object = {};
      
      public var lockid:Array = [];
      
      private var _illusFightDic:Object;
      
      private var _equipFightDic:Object;
      
      private var _equipSmithDic:Object;
      
      public function RideDecorationData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_DECORATION_INFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this._resource = param1.resource;
         this._suitInfo = param1.va_info.collection;
         this._naturOldInfo = param1.va_info.refreshinfo.old_attr;
         this._natureNewInfo = param1.va_info.refreshinfo.new_attr;
         this._positionInfo = param1.va_info.suitposition;
         this.updateIllusFight();
         this.updateEquipFight();
         this.updateAddDeftFighting();
      }
      
      public function isGetDecoration(param1:int) : Boolean
      {
         var _loc2_:DecorationInfo = DecorationManager.getDecorationInfoById(param1);
         var _loc3_:int = _loc2_.suitId;
         var _loc4_:Array = this.getDecorationIdsBySuitId(_loc3_);
         if(!_loc4_)
         {
            return false;
         }
         if(_loc4_.indexOf(param1) == -1)
         {
            return false;
         }
         return true;
      }
      
      public function addDecorationById(param1:int) : void
      {
         var _loc2_:DecorationInfo = DecorationManager.getDecorationInfoById(param1);
         var _loc3_:int = _loc2_.suitId;
         if(this._suitInfo.hasOwnProperty(_loc3_))
         {
            this._suitInfo[_loc3_].push(param1);
         }
         else
         {
            this._suitInfo[_loc3_] = [param1];
         }
         this.updateIllusFight();
      }
      
      public function getDecorationIdsBySuitId(param1:int) : Array
      {
         if(this._suitInfo.hasOwnProperty(param1))
         {
            return this._suitInfo[param1];
         }
         return null;
      }
      
      public function getLockIds(param1:*) : Array
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.lockid.length)
         {
            if(this.lockid[_loc2_].id == param1)
            {
               return this.lockid[_loc2_].lock;
            }
            _loc2_++;
         }
         return [];
      }
      
      public function changeLock(param1:int, param2:Array) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this.lockid.length)
         {
            if(this.lockid[_loc3_].id == param1)
            {
               this.lockid[_loc3_].lock = param2;
            }
            _loc3_++;
         }
      }
      
      public function getDecorationOldIDsNature(param1:int, param2:int) : Array
      {
         if(this._suitInfo.hasOwnProperty(param1) && this._naturOldInfo.hasOwnProperty(param1) && Boolean(this._naturOldInfo[param1].hasOwnProperty(param2)))
         {
            return this._naturOldInfo[param1][param2];
         }
         return null;
      }
      
      public function getDecorationNewIDsNature(param1:int, param2:int) : Array
      {
         if(this._suitInfo.hasOwnProperty(param1) && this._natureNewInfo.hasOwnProperty(param1) && Boolean(this._natureNewInfo[param1].hasOwnProperty(param2)))
         {
            return this._natureNewInfo[param1][param2];
         }
         return null;
      }
      
      public function addNature(param1:int, param2:int, param3:Object) : void
      {
         this._natureNewInfo[param1][param2] = param3;
      }
      
      public function addOldNature(param1:int, param2:int, param3:Object) : void
      {
         this._naturOldInfo[param1][param2] = param3;
         this.updateAddDeftFighting();
      }
      
      public function delNature(param1:int, param2:int) : void
      {
         if(this._suitInfo.hasOwnProperty(param1) && this._natureNewInfo.hasOwnProperty(param1) && Boolean(this._natureNewInfo[param1].hasOwnProperty(param2)))
         {
            this._natureNewInfo[param1][param2] = [];
         }
      }
      
      public function delOldNature(param1:int, param2:int) : void
      {
         if(this._suitInfo.hasOwnProperty(param1) && this._naturOldInfo.hasOwnProperty(param1) && Boolean(this._naturOldInfo[param1].hasOwnProperty(param2)))
         {
            this._naturOldInfo[param1][param2] = [];
            this.updateAddDeftFighting();
         }
      }
      
      public function get positionInfo() : Object
      {
         return this._positionInfo;
      }
      
      public function isEquip(param1:*) : Boolean
      {
         var _loc2_:* = undefined;
         for(_loc2_ in this._positionInfo)
         {
            if(this._positionInfo[_loc2_].itemid == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getPositionInfoById(param1:int) : Object
      {
         if(this._positionInfo.hasOwnProperty(param1))
         {
            return this._positionInfo[param1];
         }
         return null;
      }
      
      public function updateEquipByPosition(param1:int, param2:int) : void
      {
         if(this._positionInfo.hasOwnProperty(param1))
         {
            this._positionInfo[param1].itemid = param2;
            this.updateEquipFight();
            this.updateAddDeftFighting();
         }
      }
      
      public function updateLevelByPosition(param1:int) : void
      {
         if(this._positionInfo.hasOwnProperty(param1))
         {
            ++this._positionInfo[param1].level;
            this.updateEquipFight();
         }
      }
      
      private function updateIllusFight() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:DecorationSuitInfo = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         this._illusFightDic = {};
         for(_loc1_ in this._suitInfo)
         {
            _loc2_ = this._suitInfo[_loc1_];
            _loc3_ = int(_loc2_.length);
            _loc4_ = DecorationManager.getDecorationSuitInfoById(_loc1_);
            _loc5_ = _loc4_.illusNum;
            _loc6_ = _loc4_.illusSort;
            _loc7_ = _loc4_.illusSortValue;
            _loc8_ = int(_loc5_.length);
            _loc9_ = 0;
            while(_loc9_ < _loc8_)
            {
               _loc10_ = int(_loc5_[_loc9_]);
               _loc11_ = int(_loc6_[_loc9_]);
               if(_loc3_ >= _loc10_)
               {
                  if(this._illusFightDic.hasOwnProperty(_loc11_))
                  {
                     this._illusFightDic[_loc11_] += int(_loc7_[_loc9_]);
                  }
                  else
                  {
                     this._illusFightDic[_loc11_] = int(_loc7_[_loc9_]);
                  }
               }
               _loc9_++;
            }
         }
      }
      
      private function updateAddDeftFighting() : void
      {
         var k:* = undefined;
         var id:int = 0;
         var decorationInfo:DecorationInfo = null;
         var nature:Array = null;
         var len:int = 0;
         var i:int = 0;
         var xml:XML = null;
         var attr:int = 0;
         var str:String = null;
         var strArr:Array = null;
         this._equipSmithDic = {};
         for(k in this._positionInfo)
         {
            id = int(this._positionInfo[k].itemid);
            if(id != 0)
            {
               decorationInfo = DecorationManager.getDecorationInfoById(id);
               nature = this._naturOldInfo[decorationInfo.suitId][id];
               len = int(nature.length);
               i = 0;
               while(i < len)
               {
                  if(nature[i] != 0)
                  {
                     xml = XmlManager.getXml("HorseDecorationStar").elements().(@id == nature[i].id)[0];
                     attr = int(xml.@affixid);
                     str = "value" + nature[i].star;
                     strArr = String(xml.attribute(str)).split("|");
                     if(this._equipSmithDic.hasOwnProperty(attr))
                     {
                        this._equipSmithDic[attr] += int(strArr[0]);
                     }
                     else
                     {
                        this._equipSmithDic[attr] = int(strArr[0]);
                     }
                  }
                  i++;
               }
            }
         }
      }
      
      private function updateEquipFight() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:DecorationInfo = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:EquipPositionInfo = null;
         var _loc10_:Number = NaN;
         var _loc11_:int = 0;
         var _loc12_:Number = NaN;
         this._equipFightDic = {};
         for(_loc1_ in this._positionInfo)
         {
            _loc2_ = int(this._positionInfo[_loc1_].itemid);
            if(_loc2_ != 0)
            {
               _loc3_ = int(this._positionInfo[_loc1_].level);
               _loc4_ = DecorationManager.getDecorationInfoById(_loc2_);
               _loc5_ = _loc4_.baseProperty;
               for each(_loc6_ in _loc5_)
               {
                  _loc7_ = _loc6_.split("|");
                  _loc8_ = int(_loc7_[0]);
                  _loc9_ = DecorationManager.getPositionInfoById(_loc1_);
                  _loc10_ = _loc9_.getRatioById(_loc3_);
                  _loc11_ = int(_loc7_[1]);
                  _loc12_ = _loc11_ * (1 + _loc10_);
                  if(this._equipFightDic.hasOwnProperty(_loc8_))
                  {
                     this._equipFightDic[_loc8_] += _loc12_;
                  }
                  else
                  {
                     this._equipFightDic[_loc8_] = _loc12_;
                  }
               }
            }
         }
      }
      
      public function getIllusFight(param1:int) : Number
      {
         if(this._illusFightDic.hasOwnProperty(param1))
         {
            return this._illusFightDic[param1];
         }
         return 0;
      }
      
      public function getEquipFight(param1:int) : Number
      {
         if(this._equipFightDic.hasOwnProperty(param1))
         {
            return this._equipFightDic[param1];
         }
         return 0;
      }
      
      public function getEquipSmithFight(param1:int) : Number
      {
         if(this._equipSmithDic.hasOwnProperty(param1))
         {
            return this._equipSmithDic[param1];
         }
         return 0;
      }
      
      public function resetAvailable() : void
      {
         _available = false;
      }
      
      public function get resource() : int
      {
         return this._resource;
      }
      
      public function set resource(param1:int) : void
      {
         this._resource = param1;
      }
   }
}

