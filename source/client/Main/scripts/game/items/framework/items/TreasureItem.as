package game.items.framework.items
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.items.framework.templates.Template_Treasure;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.cachet.CachetPropertyManager;
   
   public class TreasureItem extends game.items.framework.items.Item
   {
      
      private var _reinforce_level:int;
      
      private var _seal:Object;
      
      private var _seal_general_fixed:Object;
      
      private var _nounAddValueRate:Dictionary;
      
      private var _sealDic:Dictionary;
      
      private var _wakeDic:Dictionary;
      
      public var openSealNum:int;
      
      public var hasInfoLayerNum:int;
      
      private var _sealScore:int;
      
      private var _wakeScore:int;
      
      public function TreasureItem(param1:*)
      {
         super(param1);
      }
      
      override public function set data(param1:Object) : void
      {
         super.data = param1;
         this._sealDic = new Dictionary();
         this._wakeDic = new Dictionary();
         this._nounAddValueRate = new Dictionary();
         this.initSeal(this.seal);
         this.freshOpenSealNum();
      }
      
      public function getNounScore() : int
      {
         var _loc1_:int = Template_Treasure(template).noun_score + Template_Treasure(template).noun_scoreUp * this.reinforce_level;
         return _loc1_ + this._sealScore + this._wakeScore;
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
            this.freshWakeInfo(this.hasInfoLayerNum,_loc2_);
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
         this.clearDic(this._wakeDic);
         this.clearDic(this._nounAddValueRate);
         this.freshOpenSealNum();
      }
      
      private function clearDic(param1:Dictionary) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            delete param1[_loc2_];
         }
      }
      
      private function freshSealInfoByLayer(param1:int, param2:int) : void
      {
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:XML = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         if(param2 == this._seal[param1])
         {
            return;
         }
         var _loc3_:int = int(this._seal[param1]);
         this._seal[param1] = param2;
         if(_loc3_ != 0)
         {
            _loc4_ = CachetPropertyManager.instance.getXMLBySealID(_loc3_);
            _loc5_ = int(_loc4_.@affixID);
            _loc6_ = int(_loc4_.@bindHero);
            _loc7_ = int(_loc4_.@noun_addRate);
            this._sealScore -= int(_loc4_.@score_property);
            if(Boolean(_loc5_) && Boolean(this._sealDic[_loc5_ + "_" + _loc6_]))
            {
               this._sealDic[_loc5_ + "_" + _loc6_] -= Number(_loc4_.@affixValue);
               if(this._sealDic[_loc5_ + "_" + _loc6_] <= 0)
               {
                  delete this._sealDic[_loc5_ + "_" + _loc6_];
               }
            }
            else if(!_loc5_)
            {
               if(this._nounAddValueRate[_loc6_])
               {
                  this._nounAddValueRate[_loc6_] -= Number(_loc4_.@noun_addRate);
               }
            }
         }
         if(param2 != 0)
         {
            _loc8_ = CachetPropertyManager.instance.getXMLBySealID(param2);
            _loc9_ = int(_loc8_.@affixID);
            _loc10_ = int(_loc8_.@noun_addRate);
            _loc11_ = int(_loc8_.@bindHero);
            this._sealScore += int(_loc8_.@score_property);
            if(_loc9_)
            {
               if(!this._sealDic[_loc9_ + "_" + _loc11_])
               {
                  this._sealDic[_loc9_ + "_" + _loc11_] = 0;
               }
               this._sealDic[_loc9_ + "_" + _loc11_] += Number(_loc8_.@affixValue);
            }
            else
            {
               if(!this._nounAddValueRate[_loc11_])
               {
                  this._nounAddValueRate[_loc11_] = 0;
               }
               this._nounAddValueRate[_loc11_] += Number(_loc8_.@noun_addRate);
            }
         }
      }
      
      private function freshWakeInfo(param1:int, param2:int) : void
      {
         var _loc8_:int = 0;
         var _loc9_:XML = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         if(param2 == 0)
         {
            return;
         }
         var _loc3_:Template_Treasure = template as Template_Treasure;
         var _loc4_:Array = _loc3_.wakeNeedSealOpenNum;
         var _loc5_:Array = _loc3_.wakeProperties;
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            if(_loc4_[_loc7_] <= param2 && param1 < _loc4_[_loc7_])
            {
               _loc8_ = int(_loc5_[_loc7_]);
               _loc9_ = CachetPropertyManager.instance.getXMLBySealID(_loc8_);
               _loc10_ = int(_loc9_.@affixID);
               _loc11_ = int(_loc9_.@bindHero);
               this._wakeScore += int(_loc9_.@score_property);
               if(_loc10_)
               {
                  if(!this._wakeDic[_loc10_ + "_" + _loc11_])
                  {
                     this._wakeDic[_loc10_ + "_" + _loc11_] = 0;
                  }
                  this._wakeDic[_loc10_ + "_" + _loc11_] += int(_loc9_.@affixValue);
               }
               else
               {
                  if(!this._nounAddValueRate[_loc11_])
                  {
                     this._nounAddValueRate[_loc11_] = 0;
                  }
                  this._nounAddValueRate[_loc11_] += int(_loc9_.@noun_addRate);
               }
            }
            _loc7_++;
         }
      }
      
      public function freshOpenSealNum() : void
      {
         var _loc1_:int = this.hasInfoLayerNum;
         var _loc2_:Array = Template_Treasure(template).openSealNeedReinforce_lv;
         var _loc3_:int = Template_Treasure(template).max_sealLayer;
         while(_loc1_ < _loc3_)
         {
            if(this.reinforce_level < _loc2_[_loc1_])
            {
               break;
            }
            _loc1_++;
         }
         this.openSealNum = _loc1_;
      }
      
      public function getSealPropertyBySealID(param1:int) : IAffix
      {
         var _loc4_:Number = NaN;
         var _loc2_:XML = CachetPropertyManager.instance.getXMLBySealID(param1);
         var _loc3_:int = int(_loc2_.@affixID);
         if(_loc3_ != 0)
         {
            _loc4_ = Number(_loc2_.@affixValue);
            return AffixManager.creatAffix(_loc3_,_loc4_);
         }
         return null;
      }
      
      public function getSealPropertyByXml(param1:XMLList) : IAffix
      {
         var _loc3_:Number = NaN;
         var _loc2_:int = int(param1.@affixID);
         if(_loc2_ != 0)
         {
            _loc3_ = Number(param1.@affixValue);
            return AffixManager.creatAffix(_loc2_,_loc3_);
         }
         return null;
      }
      
      public function getSealAddValueByType(param1:int, param2:int) : Number
      {
         var _loc3_:Number = this._sealDic[param1 + "_" + param2] ? Number(this._sealDic[param1 + "_" + param2]) : 0;
         return this._sealDic[param1 + "_0"] ? Number(this._sealDic[param1 + "_0"]) : 0 + _loc3_;
      }
      
      public function getWakeAddValueByType(param1:int, param2:int) : Number
      {
         if(this.openSealNum == 0)
         {
            return 0;
         }
         var _loc3_:Number = this._wakeDic[param1 + "_" + param2] ? Number(this._wakeDic[param1 + "_" + param2]) : 0;
         return this._wakeDic[param1 + "_0"] ? Number(this._wakeDic[param1 + "_0"]) : 0 + _loc3_;
      }
      
      public function getSealAndWakeAddValue(param1:int, param2:int) : Number
      {
         return this.getSealAddValueByType(param1,param2) + this.getWakeAddValueByType(param1,param2);
      }
      
      public function getStrengthenLife() : int
      {
         return Template_Treasure(template).lifePL * this._reinforce_level;
      }
      
      public function getLife(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         return (Template_Treasure(template).baseLife + this.getStrengthenLife()) * (10000 + _loc2_) / 10000;
      }
      
      public function getStrengthenPhyAtt() : int
      {
         return Template_Treasure(template).phyAttPL * this._reinforce_level;
      }
      
      public function getPhyAtt(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         return (Template_Treasure(template).basePhyAtt + this.getStrengthenPhyAtt()) * (10000 + _loc2_) / 10000;
      }
      
      public function getStrengthenKilAtt() : int
      {
         return Template_Treasure(template).kilAttPL * this._reinforce_level;
      }
      
      public function getKillAtt(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         var _loc3_:int = Template_Treasure(template).baseKilAtt + this.getStrengthenKilAtt();
         return _loc3_ * (10000 + _loc2_) / 10000;
      }
      
      public function getStrengthenMagAtt() : int
      {
         return Template_Treasure(template).magAttPL * this._reinforce_level;
      }
      
      public function getMagAtt(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         return (Template_Treasure(template).baseMagAtt + this.getStrengthenMagAtt()) * (10000 + _loc2_) / 10000;
      }
      
      public function getStrengthenPhyDef() : int
      {
         return Template_Treasure(template).phyDefPL * this._reinforce_level;
      }
      
      public function getPhyDef(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         return (Template_Treasure(template).basePhyDef + this.getStrengthenPhyDef()) * (10000 + _loc2_) / 10000;
      }
      
      public function getStrengthenKilDef() : int
      {
         return Template_Treasure(template).kilDefPL * this._reinforce_level;
      }
      
      public function getKilDef(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         return (Template_Treasure(template).baseKilDef + this.getStrengthenKilDef()) * (10000 + _loc2_) / 10000;
      }
      
      public function getStrengthenMagDef() : int
      {
         return Template_Treasure(template).magDefPL * this._reinforce_level;
      }
      
      public function getMagDef(param1:int) : Number
      {
         var _loc2_:int = int(this._nounAddValueRate[0]);
         if(this._nounAddValueRate[param1])
         {
            _loc2_ += this._nounAddValueRate[param1];
         }
         return (Template_Treasure(template).baseMagDef + this.getStrengthenMagDef()) * (10000 + _loc2_) / 10000;
      }
      
      public function updateGeneralSealByLayer(param1:int, param2:Object) : void
      {
         this._seal_general_fixed[param1] = param2;
      }
      
      public function get reinforce_level() : int
      {
         return this._reinforce_level;
      }
      
      public function set reinforce_level(param1:int) : void
      {
         this._reinforce_level = param1;
         this.freshOpenSealNum();
      }
      
      public function get seal() : Object
      {
         return this._seal = this._seal || {};
      }
      
      public function set seal(param1:Object) : void
      {
         this._seal = param1;
      }
      
      private function initSeal(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         for(_loc2_ in param1)
         {
            if(int(_loc2_) > this.hasInfoLayerNum)
            {
               this.hasInfoLayerNum = int(_loc2_);
            }
            _loc3_ = CachetPropertyManager.instance.getXMLBySealID(param1[_loc2_]);
            _loc4_ = int(_loc3_.@affixID);
            _loc5_ = int(_loc3_.@noun_addRate);
            _loc6_ = int(_loc3_.@bindHero);
            this._sealScore += int(_loc3_.@score_property);
            if(_loc4_)
            {
               if(!this._sealDic[_loc4_ + "_" + _loc6_])
               {
                  this._sealDic[_loc4_ + "_" + _loc6_] = 0;
               }
               this._sealDic[_loc4_ + "_" + _loc6_] += Number(_loc3_.@affixValue);
            }
            else
            {
               if(!this._nounAddValueRate[_loc6_])
               {
                  this._nounAddValueRate[_loc6_] = 0;
               }
               this._nounAddValueRate[_loc6_] += Number(_loc3_.@noun_addRate);
            }
         }
         this.freshWakeInfo(0,this.hasInfoLayerNum);
      }
      
      public function get seal_general_fixed() : Object
      {
         return this._seal_general_fixed = this._seal_general_fixed || {};
      }
      
      public function set seal_general_fixed(param1:Object) : void
      {
         this._seal_general_fixed = param1;
      }
      
      public function get needRepalceNum() : int
      {
         var _loc2_:* = undefined;
         var _loc1_:int = 0;
         for(_loc2_ in this._seal_general_fixed)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function get needReplaceLayers() : Array
      {
         var _loc2_:* = undefined;
         var _loc1_:Array = [];
         for(_loc2_ in this._seal_general_fixed)
         {
            _loc1_.push(int(_loc2_));
         }
         return _loc1_;
      }
      
      public function get sealNum() : int
      {
         var _loc2_:* = undefined;
         var _loc1_:int = 0;
         for(_loc2_ in this._seal)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function get strengthInfo() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = Template_Treasure(template).strengthProperty;
         for each(_loc2_ in _loc1_)
         {
            if(this._reinforce_level + 1 <= int(_loc2_.split("|")[0]))
            {
               return _loc2_.split("|");
            }
         }
         return null;
      }
      
      public function get strengthLevelMax() : int
      {
         var _loc1_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc2_:int = Template_Treasure(template).strengthSpace;
         var _loc3_:int = int(_loc1_ / _loc2_) * 2;
         return _loc3_ == 0 ? 1 : _loc3_;
      }
      
      public function get enegryNum() : int
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         var _loc1_:int = Template_Treasure(template).base_sealValue;
         for(_loc3_ in this._seal)
         {
            _loc2_ = CachetPropertyManager.instance.getXMLBySealID(int(this._seal[_loc3_]));
            _loc1_ += int(_loc2_.@sealValue);
         }
         return Math.floor(_loc1_ * Template_Treasure(template).seal_rate / 10000);
      }
      
      public function get elementNum() : int
      {
         var _loc6_:Array = null;
         var _loc1_:Array = Template_Treasure(template).strengthProperty;
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:Number = Template_Treasure(template).base_splitValue;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = _loc1_[_loc5_].split("|");
            if(_loc6_[0] > this.reinforce_level)
            {
               _loc3_ += (this.reinforce_level - _loc4_) * _loc6_[1] * 10000 / _loc6_[2];
               break;
            }
            _loc3_ += (_loc6_[0] - _loc4_) * _loc6_[1] * 10000 / _loc6_[2];
            _loc4_ = int(_loc6_[0]);
            _loc5_++;
         }
         return Math.floor(_loc3_ * Template_Treasure(template).split_rate / 10000);
      }
      
      public function get rebornElementNum() : int
      {
         var _loc6_:Array = null;
         var _loc1_:Array = Template_Treasure(template).strengthProperty;
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:Number = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = _loc1_[_loc5_].split("|");
            if(_loc6_[0] > this.reinforce_level)
            {
               _loc3_ += (this.reinforce_level - _loc4_) * _loc6_[1] * 10000 / _loc6_[2];
               break;
            }
            _loc3_ += (_loc6_[0] - _loc4_) * _loc6_[1] * 10000 / _loc6_[2];
            _loc4_ = int(_loc6_[0]);
            _loc5_++;
         }
         return Math.floor(_loc3_ * Template_Treasure(template).split_rate / 10000);
      }
      
      public function get lvLimit() : int
      {
         return Template_Treasure(template).lvLimit;
      }
      
      public function get type() : int
      {
         return Template_Treasure(template).type;
      }
      
      public function get canSplit() : Boolean
      {
         return Template_Treasure(template).canSplit;
      }
      
      public function get yueli() : int
      {
         return Template_Treasure(template).yueli;
      }
   }
}

