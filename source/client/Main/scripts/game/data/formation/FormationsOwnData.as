package game.data.formation
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   
   public class FormationsOwnData extends BindableData
   {
      
      private var _formationsList:Dictionary = new Dictionary();
      
      private var _cdEndTime:int;
      
      private var _seal:Object = {};
      
      private var _seal_add:Object = {};
      
      private var _sealScore:int;
      
      private var _sealDic:Dictionary = new Dictionary();
      
      private var _1771303583openSealNum:int = -1;
      
      private var _920861080openWakeNum:int;
      
      public var hasInfoLayerNum:int;
      
      public var costGold:Array;
      
      public var costBelly:Array;
      
      public var costItem:int;
      
      public var costItemsNum:Array;
      
      public var max_layer:uint;
      
      public var layerStarMax:Array;
      
      public var openStep:Array;
      
      public var benchId:Object;
      
      private var _changedFormationData:FormationData;
      
      private var _wakeDic:Dictionary = new Dictionary();
      
      public function FormationsOwnData()
      {
         super();
      }
      
      public function set cdEndTime(param1:int) : void
      {
         this._cdEndTime = param1;
      }
      
      public function get cdEndTime() : int
      {
         return this._cdEndTime;
      }
      
      public function get formationsList() : Array
      {
         var _loc2_:FormationData = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._formationsList)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:FormationData = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         this.benchId = param1.bench_id;
         for(_loc4_ in param1.info)
         {
            _loc2_ = FormationManager.getFormationBaseInfoByID(int(_loc4_));
            _loc2_.setData(param1.info[_loc4_]);
            if(this.openSealNum == -1)
            {
               this.openSealNum = _loc2_.getOpenSealNum(this.hasInfoLayerNum);
            }
            else
            {
               _loc3_ = _loc2_.getOpenSealNum(this.hasInfoLayerNum);
               if(_loc3_ < this.openSealNum)
               {
                  this.openSealNum = _loc3_;
               }
            }
            if(this.costGold == null)
            {
               this.costGold = _loc2_.costGold;
               this.costBelly = _loc2_.costBelly;
               this.costItem = _loc2_.costItem;
               this.costItemsNum = _loc2_.costItemsNum;
               this.openStep = _loc2_.openStep;
               this.max_layer = this.openStep.length;
               this.layerStarMax = _loc2_.maxStars;
            }
            this.addFormation(int(_loc4_),_loc2_);
         }
         this.updateSealInfo(param1.attr);
         this.freshOpenSealNum();
         this.freshWakeNum();
      }
      
      private function updateSealInfo(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._seal = param1.now ? param1.now : {};
         this._seal_add = param1.add ? param1.add : {};
         this.initSeal(this._seal);
      }
      
      public function freshWakeNum() : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc1_:int = -1;
         var _loc2_:int = 0;
         for(_loc5_ in this._formationsList)
         {
            if(_loc1_ == -1)
            {
               _loc1_ = FormationData(this._formationsList[_loc5_]).getWakeOpenNum();
            }
            else
            {
               _loc2_ = FormationData(this._formationsList[_loc5_]).getWakeOpenNum();
               if(_loc2_ < _loc1_)
               {
                  _loc1_ = _loc2_;
               }
            }
         }
         if(this.openWakeNum != _loc1_)
         {
            _loc3_ = FormationData(this._formationsList[_loc5_]).wakeStep;
            _loc4_ = FormationData(this._formationsList[_loc5_]).wakeId;
            this.openWakeNum = _loc1_;
            this.freshWakeInfo(_loc3_,_loc4_);
         }
      }
      
      private function freshWakeInfo(param1:Array, param2:Array) : void
      {
         var _loc4_:XML = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = int(param2.length);
         this._wakeDic = new Dictionary();
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            if(_loc5_ < this.openWakeNum)
            {
               _loc6_ = param2[_loc5_].split("|");
               _loc7_ = int(_loc6_.length);
               _loc8_ = 0;
               while(_loc8_ < _loc7_)
               {
                  _loc4_ = XmlManager.formationCachet[int(_loc6_[_loc8_])];
                  if(!this._wakeDic[int(_loc4_.@affixID)])
                  {
                     this._wakeDic[int(_loc4_.@affixID)] = 0;
                  }
                  this._wakeDic[int(_loc4_.@affixID)] = this._wakeDic[int(_loc4_.@affixID)] + Number(_loc4_.@affixValue);
                  _loc8_++;
               }
            }
            _loc5_++;
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_FORMATION_FORMATIONS;
      }
      
      private function initSeal(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         for(_loc2_ in param1)
         {
            if(int(_loc2_) > this.hasInfoLayerNum)
            {
               this.hasInfoLayerNum = int(_loc2_);
            }
            _loc3_ = XmlManager.formationCachet[param1[_loc2_]];
            _loc4_ = int(_loc3_.@affixID);
            if(_loc4_)
            {
               if(!this._sealDic[_loc4_])
               {
                  this._sealDic[_loc4_] = 0;
               }
               this._sealDic[_loc4_] += Number(_loc3_.@affixValue);
            }
         }
      }
      
      public function getPropertyValueByID(param1:int, param2:int) : Number
      {
         var _loc3_:Number = this._sealDic[param1] ? Number(this._sealDic[param1]) : 0;
         _loc3_ += this._wakeDic[param1] ? this._wakeDic[param1] : 0;
         if(MainData.getInstance().userData.cur_formation == 0 || !available)
         {
            return _loc3_;
         }
         var _loc4_:FormationData = this.getFormationDataByID(MainData.getInstance().userData.cur_formation);
         if(_loc4_.hasHeroByID(param2))
         {
            _loc3_ += _loc4_.getStepPropertyByID(param1);
         }
         return _loc3_;
      }
      
      public function freshOpenSealNum() : void
      {
         var _loc3_:String = null;
         var _loc1_:int = -1;
         var _loc2_:int = 0;
         for(_loc3_ in this._formationsList)
         {
            if(_loc1_ == -1)
            {
               _loc1_ = FormationData(this._formationsList[_loc3_]).getOpenSealNum(this.hasInfoLayerNum);
            }
            else
            {
               _loc2_ = FormationData(this._formationsList[_loc3_]).getOpenSealNum(this.hasInfoLayerNum);
               if(_loc2_ < _loc1_)
               {
                  _loc1_ = _loc2_;
               }
            }
         }
         this.openSealNum = _loc1_;
      }
      
      private function freshSealInfoByLayer(param1:int, param2:int) : void
      {
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         if(param2 == this._seal[param1])
         {
            return;
         }
         var _loc3_:int = int(this._seal[param1]);
         this._seal[param1] = param2;
         if(_loc3_ != 0)
         {
            _loc4_ = XmlManager.formationCachet[_loc3_];
            _loc5_ = int(_loc4_.@affixID);
            if((Boolean(_loc5_)) && Boolean(this._sealDic[_loc5_]))
            {
               this._sealDic[_loc5_] -= Number(_loc4_.@affixValue);
               if(this._sealDic[_loc5_] <= 0)
               {
                  delete this._sealDic[_loc5_];
               }
            }
         }
         if(param2 != 0)
         {
            _loc6_ = XmlManager.formationCachet[param2];
            _loc7_ = int(_loc6_.@affixID);
            if(_loc7_)
            {
               if(!this._sealDic[_loc7_])
               {
                  this._sealDic[_loc7_] = 0;
               }
               this._sealDic[_loc7_] += Number(_loc6_.@affixValue);
            }
         }
      }
      
      public function freshAllSealInfo(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = this.hasInfoLayerNum;
         for(_loc3_ in param1)
         {
            if(int(_loc3_) > _loc2_)
            {
               _loc2_ = int(_loc3_);
            }
            this.freshSealInfoByLayer(int(_loc3_),param1[_loc3_]);
         }
         if(_loc2_ > this.hasInfoLayerNum)
         {
            this.hasInfoLayerNum = _loc2_;
         }
      }
      
      public function clearSealInfo() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.seal)
         {
            this.freshSealInfoByLayer(int(_loc1_),0);
         }
         this.hasInfoLayerNum = 0;
         this._seal = {};
         this.freshOpenSealNum();
      }
      
      public function get needReplaceLayers() : Array
      {
         var _loc2_:* = undefined;
         var _loc1_:Array = [];
         for(_loc2_ in this._seal_add)
         {
            _loc1_.push(int(_loc2_));
         }
         return _loc1_;
      }
      
      private function clearDic(param1:Dictionary) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            delete param1[_loc2_];
         }
      }
      
      public function get seal() : Object
      {
         return this._seal;
      }
      
      public function set seal(param1:Object) : void
      {
         this._seal = param1;
      }
      
      public function get seal_add() : Object
      {
         return this._seal_add;
      }
      
      public function set seal_add(param1:Object) : void
      {
         this._seal_add = param1;
      }
      
      public function addFormation(param1:int, param2:FormationData) : void
      {
         if(this._formationsList[param1])
         {
            return;
         }
         this._formationsList[param1] = param2;
         this.changedFormationData = param2;
      }
      
      public function addFormations(param1:Array) : void
      {
         var _loc4_:FormationData = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1[_loc3_];
            this.addFormation(_loc4_.formationID,_loc4_);
            _loc3_++;
         }
      }
      
      public function updateFormationLv(param1:int, param2:int) : void
      {
         if(this._formationsList[param1] == null)
         {
            return;
         }
         FormationData(this._formationsList[param1]).level = param2;
      }
      
      public function getFormationDataByID(param1:int) : FormationData
      {
         if(!this._formationsList[param1])
         {
            throw new Error("该阵形不存在" + param1);
         }
         return this._formationsList[param1] as FormationData;
      }
      
      public function curFormationHasHero() : Boolean
      {
         var _loc1_:FormationData = this.getFormationDataByID(MainData.getInstance().userData.cur_formation);
         return _loc1_.hasHero();
      }
      
      public function curFormationHasHeroByID(param1:int) : Boolean
      {
         var _loc2_:FormationData = this.getFormationDataByID(MainData.getInstance().userData.cur_formation);
         return _loc2_.hasHeroByID(param1);
      }
      
      public function get changedFormationData() : FormationData
      {
         return this._changedFormationData;
      }
      
      private function set _1240071591changedFormationData(param1:FormationData) : void
      {
         this._changedFormationData = param1;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["changedFormationData","openSealNum","openWakeNum"]);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [];
      }
      
      public function heroLeaveTeam(param1:int) : void
      {
         var _loc2_:FormationData = null;
         for each(_loc2_ in this._formationsList)
         {
            _loc2_.clearHero(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get openSealNum() : int
      {
         return this._1771303583openSealNum;
      }
      
      public function set openSealNum(param1:int) : void
      {
         var _loc2_:Object = this._1771303583openSealNum;
         if(_loc2_ !== param1)
         {
            this._1771303583openSealNum = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"openSealNum",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get openWakeNum() : int
      {
         return this._920861080openWakeNum;
      }
      
      public function set openWakeNum(param1:int) : void
      {
         var _loc2_:Object = this._920861080openWakeNum;
         if(_loc2_ !== param1)
         {
            this._920861080openWakeNum = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"openWakeNum",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set changedFormationData(param1:FormationData) : void
      {
         var _loc2_:Object = this.changedFormationData;
         if(_loc2_ !== param1)
         {
            this._1240071591changedFormationData = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changedFormationData",_loc2_,param1));
            }
         }
      }
   }
}

