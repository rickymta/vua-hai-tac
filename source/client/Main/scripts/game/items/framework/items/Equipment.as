package game.items.framework.items
{
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.templates.Template_Equipment;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.AffixTypeLib;
   import game.xmlParsers.strengthen.StrengthenManager;
   
   public class Equipment extends game.items.framework.items.Item
   {
      
      private var _protentionDic:Object = new Object();
      
      private var _gildingRatio:Array;
      
      private var _isReg:Boolean;
      
      private var _arm_enchanse:Vector.<Gem>;
      
      public var reinforce_level:int;
      
      public var gildlevel:int;
      
      private var _potentiality:Object;
      
      private var _potentiality_fixed_refresh:Object;
      
      private var _potentiality_rand_refresh:Object;
      
      public function Equipment(param1:*, param2:Boolean = true)
      {
         this._isReg = param2;
         super(param1);
      }
      
      override public function set data(param1:Object) : void
      {
         this._arm_enchanse = null;
         super.data = param1;
         this._gildingRatio = IEquipmentInterface(template).gildingRatio.split("|");
      }
      
      override public function get sellNum() : int
      {
         return StrengthenManager.getItemSellNum(Template_Equipment(template).strengthenFeeID,this.reinforce_level,template.sellNum);
      }
      
      public function getReinforceNum() : int
      {
         return StrengthenManager.getItemSellNum(Template_Equipment(template).strengthenFeeID,this.reinforce_level,0);
      }
      
      public function get arm_enchanse() : Object
      {
         return this._arm_enchanse = this._arm_enchanse || Vector.<Gem>([]);
      }
      
      public function set arm_enchanse(param1:Object) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in param1)
         {
            if(this._isReg)
            {
               this.arm_enchanse.push(ItemFactory.creatItem(_loc2_) as Gem);
            }
            else
            {
               this.arm_enchanse.push(new Gem(_loc2_));
            }
         }
      }
      
      public function setTransferEnchanse(param1:Object) : void
      {
         var _loc2_:Gem = null;
         this._arm_enchanse = null;
         for each(_loc2_ in param1)
         {
            this.arm_enchanse.push(_loc2_);
         }
      }
      
      public function get potentiality() : Object
      {
         return this._potentiality;
      }
      
      public function set potentiality(param1:Object) : void
      {
         var _loc2_:* = undefined;
         this._potentiality = param1;
         this._protentionDic = new Object();
         for(_loc2_ in this._potentiality)
         {
            this._protentionDic[_loc2_] = this._potentiality[_loc2_];
         }
      }
      
      public function get potentiality_fixed_refresh() : Object
      {
         return this._potentiality_fixed_refresh;
      }
      
      public function set potentiality_fixed_refresh(param1:Object) : void
      {
         this._potentiality_fixed_refresh = param1;
      }
      
      public function get potentiality_add_refresh() : Object
      {
         var _loc2_:* = undefined;
         var _loc1_:Object = {};
         for(_loc2_ in this._potentiality)
         {
            if(Boolean(this.potentiality_fixed_refresh) && Boolean(this.potentiality_fixed_refresh[_loc2_]))
            {
               _loc1_[_loc2_] = this.potentiality_fixed_refresh[_loc2_] - this._potentiality[_loc2_];
            }
            else
            {
               _loc1_[_loc2_] = 0;
            }
         }
         return _loc1_;
      }
      
      public function get potentiality_rand_refresh() : Object
      {
         return this._potentiality_rand_refresh;
      }
      
      public function set potentiality_rand_refresh(param1:Object) : void
      {
         this._potentiality_rand_refresh = param1;
      }
      
      public function get fix_fresh_costbelly() : int
      {
         return Template_Equipment(template).fix_fresh_costbelly;
      }
      
      public function get lvLimit() : int
      {
         return Template_Equipment(template).lvLimit;
      }
      
      public function get random_fresh_costbelly() : int
      {
         return Template_Equipment(template).random_fresh_costbelly;
      }
      
      public function get type() : int
      {
         return Template_Equipment(template).type;
      }
      
      public function getBaseFirAtt() : int
      {
         var _loc1_:IEquipmentInterface = template as IEquipmentInterface;
         return _loc1_.baseFirAtt * _loc1_.baseFirAtt;
      }
      
      public function canRefresh() : Boolean
      {
         return Boolean(IEquipmentInterface(template).randomPropertyRefreshable);
      }
      
      public function getAffixMin(param1:int) : int
      {
         return 0;
      }
      
      public function getAffixMax(param1:int) : int
      {
         return 0;
      }
      
      public function getCurrentMaxSlotNum() : int
      {
         if(IEquipmentInterface(template).slotsArr.toString() == "")
         {
            return 0;
         }
         var _loc1_:Array = IEquipmentInterface(template).slotsArr;
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 1;
         while(_loc3_ <= _loc2_)
         {
            if(this.reinforce_level <= _loc1_[_loc3_ - 1])
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      override public function clone() : game.items.framework.items.Item
      {
         delete data.arm_enchanse;
         var _loc1_:Equipment = new Equipment(data,false);
         _loc1_.potentiality = this._potentiality;
         _loc1_.reinforce_level = this.reinforce_level;
         _loc1_.gildlevel = this.gildlevel;
         _loc1_.setTransferEnchanse(this._arm_enchanse);
         return _loc1_;
      }
      
      private function getEnchaseGemPropertyValue(param1:String) : Number
      {
         var _loc4_:Gem = null;
         var _loc2_:Number = 0;
         var _loc3_:int = AffixManager.keyToInt(param1);
         for each(_loc4_ in this.arm_enchanse)
         {
            _loc2_ += _loc4_.getAffixValue(_loc3_);
            _loc2_ += _loc4_.refreshPrintAddValue(_loc3_);
            _loc2_ += _loc4_.getSealAddValueByType(_loc3_);
         }
         return _loc2_;
      }
      
      private function getPotentialValue(param1:String) : Number
      {
         var _loc2_:Number = 0;
         var _loc3_:int = AffixManager.keyToInt(param1);
         if(this._protentionDic[_loc3_] != null)
         {
            return this._protentionDic[_loc3_];
         }
         return 0;
      }
      
      public function getStrengthenLife() : int
      {
         return IEquipmentInterface(template).lifePL * this.reinforce_level;
      }
      
      public function getGildLife() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).baseLife * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getLife() : Number
      {
         return IEquipmentInterface(template).baseLife + this.getStrengthenLife() + this.getGildLife();
      }
      
      public function getStrengthenPhyAtt() : int
      {
         return IEquipmentInterface(template).phyAttPL * this.reinforce_level;
      }
      
      public function getGildPhyAtt() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).basePhyAtt * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getPhyAtt() : Number
      {
         return IEquipmentInterface(template).basePhyAtt + this.getStrengthenPhyAtt() + this.getGildPhyAtt();
      }
      
      public function getStrengthenKilAtt() : int
      {
         return IEquipmentInterface(template).kilAttPL * this.reinforce_level;
      }
      
      public function getGildKilAtt() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).baseKilAtt * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getKillAtt() : Number
      {
         return IEquipmentInterface(template).baseKilAtt + this.getStrengthenKilAtt() + this.getGildKilAtt();
      }
      
      public function getStrengthenMagAtt() : int
      {
         return IEquipmentInterface(template).magAttPL * this.reinforce_level;
      }
      
      public function getGildMagAtt() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).baseMagAtt * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getMagAtt() : Number
      {
         return IEquipmentInterface(template).baseMagAtt + this.getStrengthenMagAtt() + this.getGildMagAtt();
      }
      
      public function getStrengthenPhyDef() : int
      {
         return IEquipmentInterface(template).phyDefPL * this.reinforce_level;
      }
      
      public function getGildPhyDef() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).basePhyDef * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getPhyDef() : Number
      {
         return IEquipmentInterface(template).basePhyDef + this.getStrengthenPhyDef() + this.getGildPhyDef();
      }
      
      public function getStrengthenKilDef() : int
      {
         return IEquipmentInterface(template).kilDefPL * this.reinforce_level;
      }
      
      public function getGildKilDef() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).baseKilDef * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getKilDef() : Number
      {
         return IEquipmentInterface(template).baseKilDef + this.getStrengthenKilDef() + this.getGildKilDef();
      }
      
      public function getStrengthenMagDef() : int
      {
         return IEquipmentInterface(template).magDefPL * this.reinforce_level;
      }
      
      public function getGildMagDef() : Number
      {
         if(this.gildlevel == 0)
         {
            return 0;
         }
         return IEquipmentInterface(template).baseMagDef * this._gildingRatio[this.gildlevel - 1] / 10000;
      }
      
      public function getMagDef() : Number
      {
         return IEquipmentInterface(template).baseMagDef + this.getStrengthenMagDef() + this.getGildMagDef();
      }
      
      public function getGemLife() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_LIFE);
      }
      
      public function getGemLifeRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_LIFERATE) / 100;
      }
      
      public function getGemStrRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_STRRATE) / 100;
      }
      
      public function getGemAgiRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_AGIRATE) / 100;
      }
      
      public function getGemIntelRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_INTELRATE) / 100;
      }
      
      public function getGemStr() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_STR);
      }
      
      public function getGemAgi() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_AGI);
      }
      
      public function getGemIntel() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_INTEL);
      }
      
      public function getGemPhyAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_PHYATT);
      }
      
      public function getGemKilAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_KILATT);
      }
      
      public function getGemMagAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_MAGATT);
      }
      
      public function getGemPhyDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_PHYDEF);
      }
      
      public function getGemKilDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_KILDEF);
      }
      
      public function getGemMagDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_MAGDEF);
      }
      
      public function getGem() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_);
      }
      
      public function getGemHRRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_HRRATE);
      }
      
      public function getGemFTRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_FTRATE);
      }
      
      public function getGemBloRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_BLORATE);
      }
      
      public function getGemDodRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_DODRATE);
      }
      
      public function getGemWinAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_WINATT);
      }
      
      public function getGemThuAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_THUATT);
      }
      
      public function getGemWatAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_WATATT);
      }
      
      public function getGemFirAtt() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_FIRATT);
      }
      
      public function getGemWinDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_WINDEF) / 100;
      }
      
      public function getGemThuDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_THUDEF) / 100;
      }
      
      public function getGemWatDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_WATDEF) / 100;
      }
      
      public function getGemFirDef() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_FIRDEF) / 100;
      }
      
      public function getGemPhyAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_PHYATTRATE) / 100;
      }
      
      public function getGemKilAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_KILATTRATE) / 100;
      }
      
      public function getGemMagAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_MAGATTRATE) / 100;
      }
      
      public function getGemPhyDefRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_PHYDEFRATE) / 100;
      }
      
      public function getGemKilDefRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_KILDEFRATE) / 100;
      }
      
      public function getGemMagDefRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_MAGDEFRATE) / 100;
      }
      
      public function getGemWinAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_WINATTRATE) / 100;
      }
      
      public function getGemThuAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_THUATTRATE) / 100;
      }
      
      public function getGemWatAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_WATATTRATE) / 100;
      }
      
      public function getGemFirAttRate() : Number
      {
         return this.getEnchaseGemPropertyValue(AffixTypeLib.TAG_FIRATTRATE) / 100;
      }
      
      public function getPotentialLife() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_LIFE);
      }
      
      public function getPotentialLifeRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_LIFERATE) / 100;
      }
      
      public function getPotentialStr() : Number
      {
         return Math.floor(this.getPotentialValue(AffixTypeLib.TAG_STR) / 100);
      }
      
      public function getPotentialAgi() : Number
      {
         return Math.floor(this.getPotentialValue(AffixTypeLib.TAG_AGI) / 100);
      }
      
      public function getPotentialIntel() : Number
      {
         return Math.floor(this.getPotentialValue(AffixTypeLib.TAG_INTEL) / 100);
      }
      
      public function getPotentialPhyAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_PHYATT);
      }
      
      public function getPotentialKilAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_KILATT);
      }
      
      public function getPotentialMagAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_MAGATT);
      }
      
      public function getPotentialPhyDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_PHYDEF);
      }
      
      public function getPotentialKilDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_KILDEF);
      }
      
      public function getPotentialMagDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_MAGDEF);
      }
      
      public function getPotential() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_);
      }
      
      public function getPotentialHRRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_HRRATE);
      }
      
      public function getPotentialFTRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_FTRATE);
      }
      
      public function getPotentialBloRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_BLORATE);
      }
      
      public function getPotentialDodRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_DODRATE);
      }
      
      public function getPotentialWinAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_WINATT);
      }
      
      public function getPotentialThuAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_THUATT);
      }
      
      public function getPotentialWatAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_WATATT);
      }
      
      public function getPotentialFirAtt() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_FIRATT);
      }
      
      public function getPotentialWinDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_WINDEF) / 100;
      }
      
      public function getPotentialThuDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_THUDEF) / 100;
      }
      
      public function getPotentialWatDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_WATDEF) / 100;
      }
      
      public function getPotentialFirDef() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_FIRDEF) / 100;
      }
      
      public function getPotentialPhyAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_PHYATTRATE) / 100;
      }
      
      public function getPotentialKilAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_KILATTRATE) / 100;
      }
      
      public function getPotentialMagAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_MAGATTRATE) / 100;
      }
      
      public function getPotentialPhyDefRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_PHYDEFRATE) / 100;
      }
      
      public function getPotentialKilDefRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_KILDEFRATE) / 100;
      }
      
      public function getPotentialMagDefRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_MAGDEFRATE) / 100;
      }
      
      public function getPotentialWinAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_WINATTRATE) / 100;
      }
      
      public function getPotentialThuAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_THUATTRATE) / 100;
      }
      
      public function getPotentialWatAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_WATATTRATE) / 100;
      }
      
      public function getPotentialFirAttRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_FIRATTRATE) / 100;
      }
      
      public function getPotentialStrRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_STRRATE) / 100;
      }
      
      public function getPotentialAgiRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_AGIRATE) / 100;
      }
      
      public function getPotentialIntelRate() : Number
      {
         return this.getPotentialValue(AffixTypeLib.TAG_INTELRATE) / 100;
      }
      
      public function canSplit() : Boolean
      {
         return Boolean(Template_Equipment(template).splitID != 0);
      }
      
      override public function get itemProperty() : Object
      {
         return {
            "TAG_LIFE":this.getLife() + this.getPotentialLife() + this.getGemLife(),
            "LIFERATE":this.getPotentialLifeRate() + this.getGemLifeRate(),
            "TAG_STR":this.getPotentialStr() + this.getGemStr(),
            "TAG_AGI":this.getPotentialAgi() + this.getGemAgi(),
            "TAG_INTEL":this.getPotentialIntel() + this.getGemIntel(),
            "TAG_PHYATT":this.getPhyAtt() + this.getPotentialPhyAtt() + this.getGemPhyAtt(),
            "TAG_KILATT":this.getKillAtt() + this.getPotentialKilAtt() + this.getGemKilAtt(),
            "TAG_MAGATT":this.getMagAtt() + this.getPotentialMagAtt() + this.getGemMagAtt(),
            "TAG_PHYDEF":this.getPhyDef() + this.getPotentialPhyDef() + this.getGemPhyDef(),
            "TAG_KILDEF":this.getKilDef() + this.getPotentialKilDef() + this.getGemKilDef(),
            "TAG_MAGATT":this.getMagAtt() + this.getPotentialMagAtt() + this.getGemMagAtt(),
            "TAG_HRRATE":this.getPotentialHRRate() + this.getGemHRRate(),
            "TAG_FTRATE":this.getPotentialFTRate() + this.getGemFTRate(),
            "TAG_BLORATE":this.getPotentialBloRate() + this.getGemBloRate(),
            "TAG_DODRATE":this.getPotentialDodRate() + this.getGemDodRate(),
            "TAG_WINATT":this.getPotentialWinAtt() + this.getGemWinAtt(),
            "TAG_THUATT":this.getPotentialThuAtt() + this.getGemThuAtt(),
            "TAG_WATATT":this.getPotentialWatAtt() + this.getGemWatAtt(),
            "TAG_FIRATT":this.getPotentialFirAtt() + this.getGemFirAtt(),
            "TAG_WINDEF":this.getPotentialWinDef() + this.getGemWinDef(),
            "TAG_THUDEF":this.getPotentialThuDef() + this.getGemThuDef(),
            "TAG_WATDEF":this.getPotentialWatDef() + this.getGemWatDef(),
            "TAG_FIRATT":this.getPotentialFirDef() + this.getGemFirDef(),
            "TAG_PHYATTRATE":this.getPotentialPhyAttRate() + this.getGemPhyAttRate(),
            "TAG_PHYDEFRATE":this.getPotentialPhyDefRate() + this.getGemPhyDefRate(),
            "TAG_KILATTRATE":this.getPotentialKilAttRate() + this.getGemKilAttRate(),
            "TAG_KILDEFRATE":this.getPotentialKilDefRate() + this.getGemKilDefRate(),
            "TAG_MAGATTRATE":this.getPotentialMagAttRate() + this.getGemMagAttRate(),
            "TAG_MAGDEFRATE":this.getPotentialMagDefRate() + this.getGemMagDefRate(),
            "TAG_WINATTRATE":this.getPotentialWinAttRate() + this.getGemWinAttRate(),
            "TAG_THUATTRATE":this.getPotentialThuAttRate() + this.getGemThuAttRate(),
            "TAG_WATATTRATE":this.getPotentialWatAttRate() + this.getGemWatAttRate(),
            "TAG_FIRATTRATE":this.getPotentialFirAttRate() + this.getGemFirAttRate(),
            "TAG_STRRATE":this.getPotentialStrRate() + this.getGemStrRate(),
            "TAG_AGIRATE":this.getPotentialAgiRate() + this.getGemAgiRate(),
            "TAG_INTELRATE":this.getPotentialIntelRate() + this.getGemIntelRate()
         };
      }
   }
}

