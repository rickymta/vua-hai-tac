package game.data.group
{
   import game.data.skill.HeroSkillInfoADT;
   import game.data.skill.SkillInfoADT;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   
   public class HeroDetailDataForWatch extends HeroData
   {
      
      private var _maxHp:int = 0;
      
      private var _strength:int = 0;
      
      private var _agile:int = 0;
      
      private var _intelligence:int = 0;
      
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
      
      private var _giftProperty:OtherHeroGiftInfoADT;
      
      private var calculator:HeroPropertyCalculator;
      
      protected var _isRole:Boolean;
      
      protected var _learnedRageSkillList:Vector.<SkillInfoADT>;
      
      private var _skillInfo:HeroSkillInfoADT;
      
      private var _talent_ast_id:int = 0;
      
      public function HeroDetailDataForWatch(param1:Object)
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SkillInfoADT = null;
         if(param1.talent_ast_id != null)
         {
            this._talent_ast_id = param1.talent_ast_id;
            delete param1.talent_ast_id;
         }
         super(param1);
         if(param1)
         {
            this.calculator = new HeroPropertyCalculator();
            this.calculator.uid = this.hid;
            this.calculator.tid = this.htid;
            this.calculator.caculatePetAndTec = false;
            this._isRole = HeroDataUtil.isRoleHero(this.htid);
            this.name = this.calculator.getName();
            this.calculator.transforNum = this.transfer_num;
            this._giftProperty = this._giftProperty || new OtherHeroGiftInfoADT();
            if(this.isRole)
            {
               this._giftProperty.checkRole = true;
            }
            this._giftProperty.ini(this.htid,this.level,this.transfer_num,this.dressList,this.treasureList,null,0,this.partnerDressList);
            this._giftProperty.talent_st_id = this._talent_ast_id;
            this.refreshData();
            if(this._skillInfo == null)
            {
               this._skillInfo = new HeroSkillInfoADT();
               this._skillInfo.htid = this.htid;
            }
            if(param1.hasOwnProperty("using_skill"))
            {
               this._skillInfo.killSkill.id = this._using_skill;
            }
            if(param1.hasOwnProperty("using_normal_skill"))
            {
               this._skillInfo.nomalSkill.id = this._using_normal_skill;
            }
            this._learnedRageSkillList = new Vector.<SkillInfoADT>();
            if(this._learned_rage_skills)
            {
               _loc2_ = int(this._learned_rage_skills.length);
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  _loc4_ = new SkillInfoADT();
                  _loc4_.id = this._learned_rage_skills[_loc3_];
                  this._learnedRageSkillList.push(_loc4_);
                  _loc3_++;
               }
            }
            this._baseStrength = this.calculator.getBaseStrength();
            this._baseIntelligence = this.calculator.getBaseIntelligence();
            this._baseAgile = this.calculator.getBaseAgile();
            if(param1.hasOwnProperty("itg"))
            {
               this._intelligence = param1.itg;
               this._agile = param1.agile;
               this._strength = param1.stg;
               this._maxHp = param1.maxHp;
            }
            else
            {
               this._intelligence = this._baseIntelligence;
               this._agile = this._baseAgile;
               this._strength = this._baseStrength;
            }
            if(param1.hasOwnProperty("hid"))
            {
               this._giftProperty.setWatchValueMyHero();
               return;
            }
            if(param1.hasOwnProperty("killFDmgRatio"))
            {
               this._giftProperty.setValue(param1);
            }
         }
      }
      
      public function refreshData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Date = new Date();
         if(!this.calculator)
         {
            this.calculator = new HeroPropertyCalculator();
         }
         this.calculator.heroData = this;
         this.calculator.transforNum = this.transfer_num;
         this._strengthPalingenesis = this.calculator.getStgRebirth(this.htid) / 100;
         this._agilePalingenesis = this.calculator.getAglRebirth(this.htid) / 100;
         this._intelligencePalingenesis = this.calculator.getItgRebirth(this.htid) / 100;
         _loc2_ = this.calculator.getMaxHp(this.level,this.rebirthNum);
         if(_loc2_ > this._maxHp)
         {
            this._maxHp = _loc2_;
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
         if(_loc2_ != this._waterDefend)
         {
            this._windAttack = _loc2_;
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
      }
      
      override public function set level(param1:int) : void
      {
         if(super.level != param1)
         {
            super.level = param1;
            curHp = this.maxHp;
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
         return this._maxHp;
      }
      
      public function get magicdefend() : int
      {
         return this._magicdefend;
      }
      
      public function get magicattack() : int
      {
         return this._magicattack;
      }
      
      public function get killdefend() : int
      {
         return this._killdefend;
      }
      
      public function get killattack() : int
      {
         return this._killattack;
      }
      
      public function get physicaldefend() : int
      {
         return this._physicaldefend;
      }
      
      public function get physicalattack() : int
      {
         return this._physicalattack;
      }
      
      public function get intelligence() : int
      {
         return this._intelligence;
      }
      
      public function get agile() : int
      {
         return this._agile;
      }
      
      public function get strength() : int
      {
         return this._strength;
      }
      
      public function get heroPropertyChange() : int
      {
         return 0;
      }
      
      public function set heroPropertyChange(param1:int) : void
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
      
      public function get learnedRageSkillList() : Vector.<SkillInfoADT>
      {
         return this._learnedRageSkillList;
      }
      
      public function get giftProperty() : OtherHeroGiftInfoADT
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
   }
}

