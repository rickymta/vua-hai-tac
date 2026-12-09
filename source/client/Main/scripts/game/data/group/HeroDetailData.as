package game.data.group
{
   import game.clientTrace;
   import game.data.MainData;
   import game.data.skill.HeroSkillInfoADT;
   import game.data.skill.SkillInfoADT;
   import game.data.tech.AffixType;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   import mx.events.PropertyChangeEvent;
   
   public class HeroDetailData extends HeroData
   {
      
      private var _maxHp:int = 0;
      
      private var _strength:Number = 0;
      
      private var _agile:Number = 0;
      
      private var _intelligence:Number = 0;
      
      private var _baseStrength:int = 0;
      
      private var _baseAgile:int = 0;
      
      private var _baseIntelligence:int = 0;
      
      private var _physicalattack:int = 0;
      
      private var _physicaldefend:int = 0;
      
      private var _killattack:int = 0;
      
      private var _killdefend:int = 0;
      
      private var _magicattack:int = 0;
      
      private var _magicdefend:int = 0;
      
      private var _fireAttack:int = 0;
      
      private var _fireDefend:int = 0;
      
      private var _waterAttack:int = 0;
      
      private var _waterDefend:int = 0;
      
      private var _thuderAttack:int = 0;
      
      private var _thuderDefend:int = 0;
      
      private var _windAttack:int = 0;
      
      private var _windDefend:int = 0;
      
      private var _strengthPalingenesis:Number;
      
      private var _agilePalingenesis:Number;
      
      private var _intelligencePalingenesis:Number;
      
      private var _giftProperty:HeroGiftInfoADT;
      
      public var calculator:HeroPropertyCalculator;
      
      public var equipStrengthed:Boolean;
      
      public var nameColor:uint;
      
      protected var heroPropertyHistory:HeroPropertiesHistory;
      
      protected var _isRole:Boolean;
      
      protected var _learnedRageSkillList:Vector.<SkillInfoADT>;
      
      protected var _learnNormalSkills:Vector.<SkillInfoADT>;
      
      protected var _learnedFromOtherPeople:Vector.<SkillInfoADT>;
      
      protected var transFormSkill:Vector.<SkillInfoADT>;
      
      private var _skillInfo:HeroSkillInfoADT;
      
      private var _fightingCapacity:uint;
      
      private var _isNeedUpdate:Boolean = false;
      
      private var levelChangeWatcher:ChangeWatcher;
      
      private var equipChangeWatcher:ChangeWatcher;
      
      private var palingenesisChangeWater:ChangeWatcher;
      
      private var transferChangeWater:ChangeWatcher;
      
      public function HeroDetailData(param1:Object, param2:String = null, param3:Boolean = true)
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:SkillInfoADT = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:SkillInfoADT = null;
         super(param1);
         this.heroPropertyHistory = new HeroPropertiesHistory();
         if(param1)
         {
            this.calculator = new HeroPropertyCalculator();
            this.calculator.uid = this.hid;
            this.calculator.tid = this.htid;
            this.calculator.setGoodWillProperties(this.preciouseAddPropertiesList);
            this._isRole = HeroDataUtil.isRoleHero(this.htid);
            if(this._isRole)
            {
               if(param2)
               {
                  this.name = param2;
               }
               else
               {
                  this.name = MainData.getInstance().userData.uname;
               }
            }
            else
            {
               this.name = this.calculator.getName();
            }
            this.calculator.transforNum = this.transfer_num;
            if(this._giftProperty == null)
            {
               this._giftProperty = new HeroGiftInfoADT();
            }
            if(param3)
            {
               this.refreshData(false);
            }
            if(this._skillInfo == null)
            {
               this._skillInfo = new HeroSkillInfoADT();
               this._skillInfo.htid = this.htid;
            }
            if(this._isRole)
            {
               this._skillInfo.killSkill.id = this._using_skill;
               this._skillInfo.nomalSkill.id = this._using_normal_skill;
            }
            this.transFormSkill = HeroDataUtil.indexTranforAllSkills(this.transfer_num,this.htid);
            this._learnedRageSkillList = new Vector.<SkillInfoADT>();
            this._learnedFromOtherPeople = new Vector.<SkillInfoADT>();
            this._learnNormalSkills = new Vector.<SkillInfoADT>();
            if(this._learned_rage_skills)
            {
               _loc4_ = int(this._learned_rage_skills.length);
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  _loc6_ = new SkillInfoADT();
                  _loc6_.id = this._learned_rage_skills[_loc5_];
                  _loc6_.indexPrice = int.MAX_VALUE - _loc5_;
                  this._learnedRageSkillList.push(_loc6_);
                  if(!this.isHeroTransformSkill(_loc6_.id))
                  {
                     this._learnedFromOtherPeople.push(_loc6_);
                  }
                  _loc5_++;
               }
            }
            if(this._learned_normal_skills)
            {
               _loc7_ = int(_learned_normal_skills.length);
               for each(_loc8_ in _learned_normal_skills)
               {
                  _loc9_ = new SkillInfoADT();
                  _loc9_.id = _loc8_;
                  _loc9_.indexPrice = int.MAX_VALUE - _loc5_;
                  this._learnNormalSkills.push(_loc9_);
               }
            }
            this._baseStrength = this.calculator.getBaseStrength();
            this._baseIntelligence = this.calculator.getBaseIntelligence();
            this._baseAgile = this.calculator.getBaseAgile();
            this.nameColor = HeroDataUtil.indexHeroNameColor(this.htid);
            refreshPreciouseMaxLevel();
            this.saveHeroPropertyHistory();
         }
      }
      
      private function fake(param1:uint) : SkillInfoADT
      {
         var _loc2_:SkillInfoADT = new SkillInfoADT();
         _loc2_.id = param1;
         return _loc2_;
      }
      
      public function isHeroTransformSkill(param1:uint) : Boolean
      {
         var _loc2_:int = int(this.transFormSkill.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.transFormSkill[_loc3_].id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function hasLearnSkill(param1:uint) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(Boolean(this._learnedRageSkillList) && this._learnedRageSkillList.length > 0)
         {
            _loc2_ = int(this._learnedRageSkillList.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(this._learnedRageSkillList[_loc3_].id == param1)
               {
                  return true;
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function refreshData(param1:Boolean = true) : void
      {
         var _loc2_:Number = NaN;
         this._isNeedUpdate = false;
         this.equipStrengthed = false;
         if(!this.calculator)
         {
            this.calculator = new HeroPropertyCalculator();
         }
         this.calculator.heroData = this;
         this.calculator.transforNum = this._transfer_num;
         this.calculator.tid = this.htid;
         var _loc3_:Date = new Date();
         this._strengthPalingenesis = this.calculator.getStgRebirth(this.htid) / 100;
         this._agilePalingenesis = this.calculator.getAglRebirth(this.htid) / 100;
         this._intelligencePalingenesis = this.calculator.getItgRebirth(this.htid) / 100;
         if(this.preciouseAddPropertiesList)
         {
            this.calculator.setGoodWillProperties(this.preciouseAddPropertiesList);
         }
         _loc2_ = this.calculator.getMaxHp(this._level,this._rebirthNum);
         if(_loc2_ != this._maxHp)
         {
            this._maxHp = _loc2_;
         }
         _loc2_ = this.calculator.getStrength(this.level,this.rebirthNum);
         if(_loc2_ != this._strength)
         {
            this._strength = _loc2_;
         }
         _loc2_ = this.calculator.getAgile(this.level,this.rebirthNum);
         if(_loc2_ != this._agile)
         {
            this._agile = _loc2_;
         }
         _loc2_ = this.calculator.getIntelligence(this.level,this.rebirthNum);
         if(_loc2_ != this._intelligence)
         {
            this._intelligence = _loc2_;
         }
         _loc2_ = this.calculator.getDamageTypePropertyValue(this.level,this.rebirthNum,HeroPropertyCalculator.PHYSICALATTACK);
         if(_loc2_ != this._physicalattack)
         {
            this._physicalattack = _loc2_;
         }
         _loc2_ = this.calculator.getDamageTypePropertyValue(this.level,this.rebirthNum,HeroPropertyCalculator.PHYSICALDEFEND);
         if(_loc2_ != this._physicaldefend)
         {
            this._physicaldefend = _loc2_;
         }
         _loc2_ = this.calculator.getDamageTypePropertyValue(this.level,this.rebirthNum,HeroPropertyCalculator.KILLATTACK);
         if(_loc2_ != this._killattack)
         {
            this._killattack = _loc2_;
         }
         _loc2_ = this.calculator.getDamageTypePropertyValue(this.level,this.rebirthNum,HeroPropertyCalculator.KILLDEFEND);
         if(_loc2_ != this._killdefend)
         {
            this._killdefend = _loc2_;
         }
         _loc2_ = this.calculator.getDamageTypePropertyValue(this.level,this.rebirthNum,HeroPropertyCalculator.MAGICATTACK);
         if(_loc2_ != this._magicattack)
         {
            this._magicattack = _loc2_;
         }
         _loc2_ = this.calculator.getDamageTypePropertyValue(this.level,this.rebirthNum,HeroPropertyCalculator.MAGICDEFEND);
         if(_loc2_ != this._magicdefend)
         {
            this._magicdefend = _loc2_;
         }
         _loc2_ = this.calculator.getElementAttack(this.level,this.rebirthNum,HeroPropertyCalculator.WIND_ATTACK,this.hid);
         if(_loc2_ != this._windAttack)
         {
            this._windAttack = _loc2_;
         }
         _loc2_ = this.calculator.getElementAttack(this.level,this.rebirthNum,HeroPropertyCalculator.FIRE_ATTACK,this.hid);
         if(_loc2_ != this._fireAttack)
         {
            this._fireAttack = _loc2_;
         }
         _loc2_ = this.calculator.getElementAttack(this.level,this.rebirthNum,HeroPropertyCalculator.THUNDER_ATTACK,this.hid);
         if(_loc2_ != this._thuderAttack)
         {
            this._thuderAttack = _loc2_;
         }
         _loc2_ = this.calculator.getElementAttack(this.level,this.rebirthNum,HeroPropertyCalculator.WATER_ATTACK,this.hid);
         if(_loc2_ != this._waterAttack)
         {
            this._waterAttack = _loc2_;
         }
         _loc2_ = this.calculator.getElementResistance(this.level,this.rebirthNum,HeroPropertyCalculator.WIND_DEFEND);
         if(_loc2_ != this._windDefend)
         {
            this._windDefend = _loc2_;
         }
         _loc2_ = this.calculator.getElementResistance(this.level,this.rebirthNum,HeroPropertyCalculator.FIRE_DEFEND);
         if(_loc2_ != this._fireDefend)
         {
            this._fireDefend = _loc2_;
         }
         _loc2_ = this.calculator.getElementResistance(this.level,this.rebirthNum,HeroPropertyCalculator.THUNDER_DEFEND);
         if(_loc2_ != this._thuderDefend)
         {
            this._thuderDefend = _loc2_;
         }
         _loc2_ = this.calculator.getElementResistance(this.level,this.rebirthNum,HeroPropertyCalculator.WATER_DEFEND);
         if(_loc2_ != this._waterDefend)
         {
            this._waterDefend = _loc2_;
         }
         if(this.isRole)
         {
            this._giftProperty.checkRole = true;
         }
         this._giftProperty.ini(this.htid,this.level,this.dressList,this.treasureList,this.devilFruits,this.hid,true,this.equipsList,this.partnerDressList);
         this.heroPropertyChange = 0;
         var _loc4_:Date = new Date();
         refreshPreciouseMaxLevel();
         clientTrace("heroProperties 属性计算耗时:" + (_loc4_.getTime() - _loc3_.getTime()));
         this.caculateFightingCapacity();
      }
      
      public function dispsoe() : void
      {
         this.releaseBind();
      }
      
      public function emquipSkill(param1:uint) : void
      {
         var _loc2_:int = 0;
         var _loc5_:SkillInfoADT = null;
         this._skillInfo.killSkill.id = param1;
         if(this.learnedRageSkillList)
         {
            this.learnedRageSkillList.sort(this.sort);
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.learnedRageSkillList.length)
         {
            if(param1 == this.learnedRageSkillList[_loc3_].id)
            {
               _loc2_ = _loc3_;
            }
            _loc3_++;
         }
         if(_loc2_ > 0)
         {
            _loc5_ = this.learnedRageSkillList[_loc2_];
            this.learnedRageSkillList.splice(_loc2_,1);
            this.learnedRageSkillList.unshift(_loc5_);
         }
         var _loc4_:int = 0;
         while(_loc4_ < this.learnedRageSkillList.length)
         {
            this.learnedRageSkillList[_loc4_].indexPrice = int.MAX_VALUE - _loc4_ - 1;
            _loc4_++;
         }
      }
      
      private function sort(param1:SkillInfoADT, param2:SkillInfoADT) : int
      {
         if(param1.indexPrice > param2.indexPrice)
         {
            return -1;
         }
         if(param1.indexPrice == param2.indexPrice)
         {
            return 0;
         }
         return 1;
      }
      
      public function addLearnedSkill(param1:uint) : void
      {
         if(this._learnedRageSkillList.indexOf(param1 as SkillInfoADT) != -1)
         {
            return;
         }
         var _loc2_:SkillInfoADT = new SkillInfoADT();
         _loc2_.id = param1;
         if(this._learnedRageSkillList.length > 0)
         {
            --this._learnedRageSkillList[this._learnedRageSkillList.length - 1].indexPrice;
         }
         this._learnedRageSkillList.push(_loc2_);
         if(!this.isHeroTransformSkill(_loc2_.id))
         {
            this._learnedFromOtherPeople.push(_loc2_);
         }
      }
      
      override public function addExpToGoodWill(param1:uint, param2:Boolean = true) : void
      {
         super.addExpToGoodWill(param1,param2);
      }
      
      public function saveHeroPropertyHistory() : void
      {
         this.heroPropertyHistory.totalHP = this._maxHp;
         this.heroPropertyHistory.killattack = this._killattack;
         this.heroPropertyHistory.killdefend = this._killdefend;
         this.heroPropertyHistory.magicattack = this._magicattack;
         this.heroPropertyHistory.magicdefend = this._magicdefend;
         this.heroPropertyHistory.physicalattack = this._physicalattack;
         this.heroPropertyHistory.physicaldefend = this._physicaldefend;
         this.heroPropertyHistory.windAttack = this._windAttack;
         this.heroPropertyHistory.windDefend = this._windDefend;
         this.heroPropertyHistory.thunderAttack = this._thuderAttack;
         this.heroPropertyHistory.thunderDefend = this._thuderDefend;
         this.heroPropertyHistory.waterAttack = this._waterAttack;
         this.heroPropertyHistory.waterDefend = this._waterDefend;
         this.heroPropertyHistory.fireAttack = this._fireAttack;
         this.heroPropertyHistory.fireDefend = this._fireDefend;
      }
      
      public function getPropertyChangeString() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         if(this.heroPropertyHistory.totalHP != this._maxHp)
         {
            _loc2_ = -(this.heroPropertyHistory.totalHP - this._maxHp);
            _loc1_.push({
               "name":AffixType.type1,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.killattack != this._killattack)
         {
            _loc2_ = -(this.heroPropertyHistory.killattack - this._killattack);
            _loc1_.push({
               "name":AffixType.type7,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.killdefend != this._killdefend)
         {
            _loc2_ = -(this.heroPropertyHistory.killdefend - this._killdefend);
            _loc1_.push({
               "name":AffixType.type10,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.magicattack != this._magicattack)
         {
            _loc2_ = -(this.heroPropertyHistory.magicattack - this._magicattack);
            _loc1_.push({
               "name":AffixType.type8,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.magicdefend != this._magicdefend)
         {
            _loc2_ = -(this.heroPropertyHistory.magicdefend - this._magicdefend);
            _loc1_.push({
               "name":AffixType.type11,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.physicalattack != this._physicalattack)
         {
            _loc2_ = -(this.heroPropertyHistory.physicalattack - this._physicalattack);
            _loc1_.push({
               "name":AffixType.type6,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.physicaldefend != this._physicaldefend)
         {
            _loc2_ = -(this.heroPropertyHistory.physicaldefend - this._physicaldefend);
            _loc1_.push({
               "name":AffixType.type9,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.windAttack != this._windAttack)
         {
            _loc2_ = -(this.heroPropertyHistory.windAttack - this._windAttack);
            _loc1_.push({
               "name":AffixType.type17,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.thunderAttack != this._thuderAttack)
         {
            _loc2_ = -(this.heroPropertyHistory.thunderAttack - this._thuderAttack);
            _loc1_.push({
               "name":AffixType.type18,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.waterAttack != this._waterAttack)
         {
            _loc2_ = -(this.heroPropertyHistory.waterAttack - this._waterAttack);
            _loc1_.push({
               "name":AffixType.type19,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.fireAttack != this._fireAttack)
         {
            _loc2_ = -(this.heroPropertyHistory.fireAttack - this._fireAttack);
            _loc1_.push({
               "name":AffixType.type20,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.windDefend != this._windDefend)
         {
            _loc2_ = -(this.heroPropertyHistory.windDefend - this._windDefend);
            _loc1_.push({
               "name":AffixType.type21,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.thunderDefend != this._thuderDefend)
         {
            _loc2_ = -(this.heroPropertyHistory.thunderDefend - this._thuderDefend);
            _loc1_.push({
               "name":AffixType.type22,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.waterDefend != this._waterDefend)
         {
            _loc2_ = -(this.heroPropertyHistory.waterDefend - this._waterDefend);
            _loc1_.push({
               "name":AffixType.type23,
               "value":_loc2_
            });
         }
         if(this.heroPropertyHistory.fireDefend != this._fireDefend)
         {
            _loc2_ = -(this.heroPropertyHistory.fireDefend - this._fireDefend);
            _loc1_.push({
               "name":AffixType.type24,
               "value":_loc2_
            });
         }
         return _loc1_;
      }
      
      public function refreshGiftValue() : void
      {
         this._giftProperty.ini(this.htid,this.level,this.dressList,this.treasureList,this.devilFruits,this.hid,false,this.equipsList,this.partnerDressList);
      }
      
      private function caculateFightingCapacity() : void
      {
         var _loc1_:Number = Math.floor(this._maxHp / 10) + this._physicalattack + this._physicaldefend + this._magicattack + this._magicdefend + this._killattack + this._killdefend;
         var _loc2_:Number = this.giftProperty.valueOfAtt + this.giftProperty.valueOfAttDef + this.giftProperty.valueOfKill + this.giftProperty.valueOfKillDef + this.giftProperty.valueOfMgi + this.giftProperty.valueOfMgiDef;
         _loc2_ = (this.getFormationAddValue() + _loc2_ * 10000 - 37500) / 4;
         var _loc3_:Number = (this._strength + this._agile + this._intelligence) * 100 - 5000 * 3;
         var _loc4_:Number = this._fireAttack + this._windAttack + this._thuderAttack + this._waterAttack + this._windDefend + this._fireDefend + this._thuderDefend + this._waterDefend;
         var _loc5_:uint = Math.floor(_loc1_ + _loc2_ + _loc3_ + _loc4_);
         if(_loc5_ != this._fightingCapacity)
         {
            this._fightingCapacity = _loc5_;
         }
      }
      
      private function getFormationAddValue() : int
      {
         var curFormation:int;
         var lv:int;
         var xml:XML;
         if(!MainData.getInstance().ownFormationsData.available)
         {
            return 0;
         }
         curFormation = MainData.getInstance().userData.cur_formation;
         if(curFormation == 0)
         {
            return 0;
         }
         lv = MainData.getInstance().ownFormationsData.getFormationDataByID(curFormation).level;
         xml = XmlManager.getXml("formation").children().(@id == curFormation)[0];
         return int(xml.@propertyBaseValue) + lv * int(xml.@increaseValue);
      }
      
      override public function soulTransferTo(param1:uint) : void
      {
         super.soulTransferTo(param1);
         this.calculator.tid = param1;
         this.name = this.calculator.getName();
         this.nameColor = HeroDataUtil.indexHeroNameColor(param1);
         if(this._skillInfo == null)
         {
            this._skillInfo = new HeroSkillInfoADT();
         }
         this._skillInfo.htid = this.htid;
         this._baseStrength = this.calculator.getBaseStrength();
         this._baseIntelligence = this.calculator.getBaseIntelligence();
         this._baseAgile = this.calculator.getBaseAgile();
         this.refreshData();
      }
      
      public function bind() : void
      {
         this.levelChangeWatcher = BindingUtils.bindSetter(this.onLevelChange,this,"level");
         this.equipChangeWatcher = BindingUtils.bindSetter(this.onEquipChange,this,"equipmentChange");
         this.palingenesisChangeWater = BindingUtils.bindSetter(this.onPalingenesisChange,this,"rebirthNum");
         this.transferChangeWater = BindingUtils.bindSetter(this.onPalingenesisChange,this,"transfer_num");
      }
      
      public function releaseBind() : void
      {
         if(this.levelChangeWatcher)
         {
            this.levelChangeWatcher.unwatch();
            this.levelChangeWatcher = null;
         }
         if(this.equipChangeWatcher)
         {
            this.equipChangeWatcher.unwatch();
            this.equipChangeWatcher = null;
         }
         if(this.palingenesisChangeWater)
         {
            this.palingenesisChangeWater.unwatch();
            this.palingenesisChangeWater = null;
         }
         if(this.transferChangeWater)
         {
            this.transferChangeWater.unwatch();
            this.transferChangeWater = null;
         }
      }
      
      private function onLevelChange(param1:* = null) : void
      {
         if(this.hid > 0 && this.htid > 0)
         {
            this.refreshData();
         }
      }
      
      private function onPalingenesisChange(param1:* = null) : void
      {
         this.refreshData();
      }
      
      private function onEquipChange(param1:* = null) : void
      {
         this.refreshData();
      }
      
      private function onTechnologyChange() : void
      {
         this.refreshData();
      }
      
      public function set _102865796level(param1:int) : void
      {
         if(super.level != param1)
         {
            super.level = param1;
            this.refreshData();
            curHp = this.maxHp;
            if(this.isRole)
            {
               AppFacade.instance.sendNotification(NoticeConst.ROLE_LEVEL_CHANGE);
            }
            refreshPreciouseMaxLevel();
            AppFacade.instance.sendNotification(NoticeConst.HERO_LEVEL_CHANGE,this.hid);
         }
      }
      
      override public function get level() : int
      {
         return _level;
      }
      
      override public function set rebirthNum(param1:int) : void
      {
         if(super.rebirthNum != param1)
         {
            super.rebirthNum = param1;
            this.refreshData();
            refreshPreciouseMaxLevel();
         }
      }
      
      public function get fireAttack() : int
      {
         return this._fireAttack;
      }
      
      public function get fireDefend() : int
      {
         return this._fireDefend;
      }
      
      public function get waterAttack() : int
      {
         return this._waterAttack;
      }
      
      public function get thuderDefend() : int
      {
         return this._thuderDefend;
      }
      
      public function get waterDefend() : int
      {
         return this._waterDefend;
      }
      
      public function get thuderAttack() : int
      {
         return this._thuderAttack;
      }
      
      public function get windAttack() : int
      {
         return this._windAttack;
      }
      
      public function get windDefend() : int
      {
         return this._windDefend;
      }
      
      public function get maxHp() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._maxHp;
      }
      
      public function get magicdefend() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._magicdefend;
      }
      
      public function get magicattack() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._magicattack;
      }
      
      public function get killdefend() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._killdefend;
      }
      
      public function get killattack() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._killattack;
      }
      
      public function get physicaldefend() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._physicaldefend;
      }
      
      public function get physicalattack() : int
      {
         if(this._isNeedUpdate)
         {
            this.refreshData();
         }
         return this._physicalattack;
      }
      
      public function get intelligence() : Number
      {
         return this._intelligence;
      }
      
      public function get agile() : Number
      {
         return this._agile;
      }
      
      public function get strength() : Number
      {
         return this._strength;
      }
      
      public function get heroPropertyChange() : int
      {
         return 0;
      }
      
      private function set _1336313983heroPropertyChange(param1:int) : void
      {
      }
      
      public function get strengthPalingenesis() : Number
      {
         return this._strengthPalingenesis;
      }
      
      public function get agilePalingenesis() : Number
      {
         return this._agilePalingenesis;
      }
      
      public function get intelligencePalingenesis() : Number
      {
         return this._intelligencePalingenesis;
      }
      
      public function get strengthPalingenesisValue() : Number
      {
         if(this.isRole)
         {
            return this._strengthPalingenesis * this.transfer_num;
         }
         return this._strengthPalingenesis * this.rebirthNum;
      }
      
      public function get agilePalingenesisValue() : Number
      {
         if(this.isRole)
         {
            return this._agilePalingenesis * this.transfer_num;
         }
         return this._agilePalingenesis * this.rebirthNum;
      }
      
      public function get intelligencePalingenesisValue() : Number
      {
         if(this.isRole)
         {
            return this._intelligencePalingenesis * this.transfer_num;
         }
         return this._intelligencePalingenesis * this.rebirthNum;
      }
      
      public function get skillInfo() : HeroSkillInfoADT
      {
         return this._skillInfo;
      }
      
      public function get isRole() : Boolean
      {
         return this._isRole;
      }
      
      public function indexLearnedSkill(param1:uint) : SkillInfoADT
      {
         var _loc2_:SkillInfoADT = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         if(this._learnedRageSkillList)
         {
            _loc3_ = this._learnedRageSkillList.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               if(this._learnedRageSkillList[_loc4_].id == param1)
               {
                  _loc2_ = this._learnedRageSkillList[_loc4_];
                  break;
               }
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function addLearnedRageSkill(param1:SkillInfoADT) : void
      {
         if(this._learnedRageSkillList.indexOf(param1) != -1)
         {
            return;
         }
         if(this._learnedRageSkillList.length > 0)
         {
            --this._learnedRageSkillList[this._learnedRageSkillList.length - 1].indexPrice;
         }
         else
         {
            param1.indexPrice = int.MAX_VALUE - 1;
         }
         this._learnedRageSkillList.push(param1);
      }
      
      public function addLearnedNormalSkill(param1:SkillInfoADT) : void
      {
         if(this._learnNormalSkills.indexOf(param1) != -1)
         {
            return;
         }
         if(this._learnNormalSkills.length > 0)
         {
            --this._learnNormalSkills[this._learnNormalSkills.length - 1].indexPrice;
         }
         else
         {
            param1.indexPrice = int.MAX_VALUE - 1;
         }
         this._learnNormalSkills.push(param1);
      }
      
      public function changeNormalSkill(param1:int) : void
      {
         this._skillInfo.nomalSkill.id = param1;
      }
      
      public function get learnedRageSkillList() : Vector.<SkillInfoADT>
      {
         return this._learnedRageSkillList;
      }
      
      public function set learnedRageSkillList(param1:Vector.<SkillInfoADT>) : void
      {
         this._learnedRageSkillList = param1;
      }
      
      public function get giftProperty() : HeroGiftInfoADT
      {
         return this._giftProperty;
      }
      
      public function get baseStrength() : int
      {
         return this._baseStrength;
      }
      
      public function get baseAgile() : int
      {
         return this._baseAgile;
      }
      
      public function get baseIntelligence() : int
      {
         return this._baseIntelligence;
      }
      
      public function get learnedFromOtherPeople() : Vector.<SkillInfoADT>
      {
         return this._learnedFromOtherPeople;
      }
      
      public function get fightingCapacity() : uint
      {
         return this._fightingCapacity;
      }
      
      public function set maxHp(param1:int) : void
      {
         this._maxHp = param1;
      }
      
      public function set isRole(param1:Boolean) : void
      {
         this._isRole = param1;
      }
      
      public function get learnedNormalSkills() : Vector.<SkillInfoADT>
      {
         return this._learnNormalSkills;
      }
      
      public function set learnedNormalSkills(param1:Vector.<SkillInfoADT>) : void
      {
         this._learnNormalSkills = param1;
      }
      
      public function get isNeedUpdate() : Boolean
      {
         return this._isNeedUpdate;
      }
      
      public function set isNeedUpdate(param1:Boolean) : void
      {
         this._isNeedUpdate = param1;
      }
      
      [Bindable(event="propertyChange")]
      override public function set level(param1:int) : void
      {
         var _loc2_:Object = this.level;
         if(_loc2_ !== param1)
         {
            this._102865796level = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"level",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set heroPropertyChange(param1:int) : void
      {
         var _loc2_:Object = this.heroPropertyChange;
         if(_loc2_ !== param1)
         {
            this._1336313983heroPropertyChange = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"heroPropertyChange",_loc2_,param1));
            }
         }
      }
   }
}

