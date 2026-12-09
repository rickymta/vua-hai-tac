package game.items.framework.items
{
   import flash.utils.Dictionary;
   import game.items.framework.templates.Template_Gem;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.cachet.CachetPropertyManager;
   import game.xmlParsers.upgrade.UpgradeManager;
   
   public class Gem extends game.items.framework.items.Item
   {
      
      private var _affeixProperties:Object = {};
      
      private var _affeixGrowProperties:Object = {};
      
      private var _affeixBaseProperties:Object = {};
      
      private var _gemTotalEnchance:int;
      
      private var _gemPrintProperties:Object = {};
      
      private var _printLv:int;
      
      public var hasInfoLayerNum:int;
      
      public var openSealNum:int;
      
      private var _seal:Object;
      
      private var _seal_general_fixed:Object;
      
      private var _sealDic:Dictionary;
      
      protected var _exp:int;
      
      private var _levelExp:int;
      
      private var _level:int;
      
      public function Gem(param1:*)
      {
         var _loc6_:int = 0;
         super(param1);
         var _loc2_:Template_Gem = Template_Gem(template);
         var _loc3_:int = _loc2_.numProperties + 1;
         var _loc4_:uint = 1;
         var _loc5_:int = 0;
         _loc4_ = 1;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_["value" + _loc4_] + _loc2_["property" + _loc4_ + "_grow"] * (this.level - 1);
            if(_loc5_ > 0)
            {
               _loc6_ = int(_loc2_["property" + _loc4_]);
               this._affeixProperties[_loc6_] = _loc5_;
               this._affeixGrowProperties[_loc6_] = _loc2_["value" + _loc4_];
               this._affeixBaseProperties[_loc6_] = _loc2_["property" + _loc4_ + "_grow"];
               this._gemTotalEnchance += _loc5_;
            }
            _loc4_++;
         }
         this._sealDic = new Dictionary();
         this.initSeal(this._seal);
         this.freshOpenSealNum();
      }
      
      public function getAffixValue(param1:int) : int
      {
         if(this._affeixProperties[param1] != null)
         {
            return this._affeixProperties[param1];
         }
         return 0;
      }
      
      public function getNextLevelNeedExp() : int
      {
         var _loc1_:XML = UpgradeManager.instance.getUpgradeInfoByID(Template_Gem(template).upgradeID);
         return int(_loc1_.attribute("lv_" + (this.level + 1)));
      }
      
      public function refreshlevel() : void
      {
         var _loc1_:XML = UpgradeManager.instance.getUpgradeInfoByID(Template_Gem(template).upgradeID);
         var _loc2_:int = this.exp;
         var _loc3_:int = 2;
         while(_loc2_ >= 0)
         {
            if(_loc3_ - 1 >= Template_Gem(template).maxLevel)
            {
               break;
            }
            this._levelExp = _loc2_;
            _loc2_ -= int(_loc1_.attribute("lv_" + _loc3_));
            if(_loc2_ < 0)
            {
               break;
            }
            _loc3_++;
         }
         _loc3_--;
         this._level = _loc3_;
         this.freshOpenSealNum();
      }
      
      public function getEnchaceAddValue() : int
      {
         return this._gemTotalEnchance;
      }
      
      public function refreshEnchaceAddValue() : int
      {
         var _loc2_:* = undefined;
         var _loc1_:int = 0;
         for(_loc2_ in this._affeixProperties)
         {
            _loc1_ = this._affeixBaseProperties[_loc2_] + this._affeixGrowProperties[_loc2_] * (this.level - 1);
            this._affeixProperties[_loc2_] = _loc1_;
            this._gemTotalEnchance += _loc1_;
         }
         return this._gemTotalEnchance;
      }
      
      public function refreshPrintAddValue(param1:int) : Number
      {
         if(this._gemPrintProperties.hasOwnProperty(param1))
         {
            return this._gemPrintProperties[param1];
         }
         return 0;
      }
      
      public function get levelExp() : int
      {
         return this._levelExp;
      }
      
      public function get baseValue() : int
      {
         return Template_Gem(template).baseValue;
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function set exp(param1:int) : void
      {
         this._exp = param1;
         this.refreshlevel();
         this.refreshEnchaceAddValue();
      }
      
      public function get level() : int
      {
         this.refreshlevel();
         return this._level;
      }
      
      public function set gem_imprint_lv(param1:int) : void
      {
         this._printLv = param1;
      }
      
      public function get printLv() : int
      {
         return this._printLv;
      }
      
      public function set gem_imprint_attr(param1:Object) : void
      {
         this._gemPrintProperties = param1;
      }
      
      public function get gemPrintProperties() : Object
      {
         return this._gemPrintProperties = this._gemPrintProperties || {};
      }
      
      override public function clone() : game.items.framework.items.Item
      {
         return new Gem(data);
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
            if(_loc4_)
            {
               if(!this._sealDic[_loc4_ + "_" + _loc6_])
               {
                  this._sealDic[_loc4_ + "_" + _loc6_] = 0;
               }
               this._sealDic[_loc4_ + "_" + _loc6_] += Number(_loc3_.@affixValue);
            }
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
            if(Boolean(_loc5_) && Boolean(this._sealDic[_loc5_ + "_" + _loc6_]))
            {
               this._sealDic[_loc5_ + "_" + _loc6_] -= Number(_loc4_.@affixValue);
               if(this._sealDic[_loc5_ + "_" + _loc6_] <= 0)
               {
                  delete this._sealDic[_loc5_ + "_" + _loc6_];
               }
            }
         }
         if(param2 != 0)
         {
            _loc8_ = CachetPropertyManager.instance.getXMLBySealID(param2);
            _loc9_ = int(_loc8_.@affixID);
            _loc10_ = int(_loc8_.@noun_addRate);
            _loc11_ = int(_loc8_.@bindHero);
            if(_loc9_)
            {
               if(!this._sealDic[_loc9_ + "_" + _loc11_])
               {
                  this._sealDic[_loc9_ + "_" + _loc11_] = 0;
               }
               this._sealDic[_loc9_ + "_" + _loc11_] += Number(_loc8_.@affixValue);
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
         for(_loc1_ in this._seal)
         {
            this.freshSealInfoByLayer(int(_loc1_),0);
         }
         this.hasInfoLayerNum = 0;
         this._seal = {};
         this.freshOpenSealNum();
      }
      
      public function freshOpenSealNum() : void
      {
         var _loc1_:int = this.hasInfoLayerNum;
         var _loc2_:Array = Template_Gem(template).openSealNeedReinforce_lv;
         var _loc3_:int = Template_Gem(template).max_sealLayer;
         while(_loc1_ < _loc3_)
         {
            if(this._level < int(_loc2_[_loc1_]))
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
      
      public function getSealAddValueByType(param1:int, param2:int = 0) : Number
      {
         var _loc3_:Number = this._sealDic[param1 + "_" + param2] ? Number(this._sealDic[param1 + "_" + param2]) : 0;
         return this._sealDic[param1 + "_0"] ? Number(this._sealDic[param1 + "_0"]) : 0 + _loc3_;
      }
      
      public function get seal() : Object
      {
         return this._seal = this._seal || {};
      }
      
      public function set seal(param1:Object) : void
      {
         this._seal = param1;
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
   }
}

