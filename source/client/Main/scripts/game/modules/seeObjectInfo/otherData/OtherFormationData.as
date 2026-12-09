package game.modules.seeObjectInfo.otherData
{
   import flash.utils.Dictionary;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.manager.XmlManager;
   
   public class OtherFormationData
   {
      
      private var _formationsList:Dictionary;
      
      private var _hasInfoLayerNum:int;
      
      private var _openSealNum:int = -1;
      
      private var openWakeNum:int;
      
      private var _sealDic:Dictionary;
      
      private var _wakeDic:Dictionary;
      
      private var _seal:Object;
      
      private var _seal_add:Object;
      
      private var _curFormationId:int;
      
      public function OtherFormationData()
      {
         super();
         this._formationsList = new Dictionary();
         this._sealDic = new Dictionary();
         this._wakeDic = new Dictionary();
         this._seal_add = {};
         this._seal = {};
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:FormationData = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         for(_loc4_ in param1.info)
         {
            _loc2_ = FormationManager.getFormationBaseInfoByID(int(_loc4_));
            _loc2_.setData(param1.info[_loc4_]);
            if(this._openSealNum == -1)
            {
               this._openSealNum = _loc2_.getOpenSealNum(this._hasInfoLayerNum);
            }
            else
            {
               _loc3_ = _loc2_.getOpenSealNum(this._hasInfoLayerNum);
               if(_loc3_ < this._openSealNum)
               {
                  this._openSealNum = _loc3_;
               }
            }
            this._formationsList[int(_loc4_)] = _loc2_;
         }
         this.updateSealInfo(param1.attr);
         this.freshWakeNum();
      }
      
      private function initSeal(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         for(_loc2_ in param1)
         {
            if(int(_loc2_) > this._hasInfoLayerNum)
            {
               this._hasInfoLayerNum = int(_loc2_);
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
      
      private function freshWakeNum() : void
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
      
      private function getFormationDataByID(param1:int) : FormationData
      {
         if(!this._formationsList[param1])
         {
            throw new Error("该阵形不存在" + param1);
         }
         return this._formationsList[param1] as FormationData;
      }
      
      public function getPropertyValueByID(param1:int, param2:int) : Number
      {
         var _loc3_:Number = this._sealDic[param1] ? Number(this._sealDic[param1]) : 0;
         _loc3_ += this._wakeDic[param1] ? this._wakeDic[param1] : 0;
         if(this._curFormationId == 0)
         {
            return _loc3_;
         }
         var _loc4_:FormationData = this.getFormationDataByID(this._curFormationId);
         if(_loc4_.hasHeroByID(param2))
         {
            _loc3_ += _loc4_.getStepPropertyByID(param1);
         }
         return _loc3_;
      }
      
      public function set curFormationId(param1:int) : void
      {
         this._curFormationId = param1;
      }
   }
}

