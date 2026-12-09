package game.data.group
{
   import game.Environment;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.skill.SkillInfoADT;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.manager.XmlManager;
   import game.modules.user.mediator.HeroPreciousPannelMediator;
   import game.mvc.AppFacade;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mx.events.PropertyChangeEvent;
   
   public class HeroData extends BindableData
   {
      
      private var _name:String;
      
      private var _job:int;
      
      protected var _equipments:HeroEquipmens;
      
      protected var _dress:FashionableDressList;
      
      protected var _treasure:HeroTreasureList;
      
      protected var _element:HeroElementList;
      
      protected var _devilFruits:HeroDevilFruit;
      
      protected var _daimonApple:Object;
      
      protected var _armingInfo:Object;
      
      protected var _dressInfo:Object;
      
      protected var _partnerdressInfo:Object;
      
      protected var _treasureInfo:Object;
      
      protected var _elementInfo:Object;
      
      protected var _hakiInfo:Object;
      
      protected var _territoryLv:int;
      
      protected var _skillLevel:int;
      
      protected var _elveInfo:Object;
      
      protected var _showDress:Boolean;
      
      protected var _hid:int;
      
      protected var _status:int;
      
      protected var _level:int = 1;
      
      protected var _rebirthNum:int = 0;
      
      protected var _curHp:int;
      
      protected var _va_hero:Object;
      
      protected var _htid:int;
      
      protected var _transfer_num:int;
      
      protected var _learned_rage_skills:Array;
      
      protected var _learned_normal_skills:Array;
      
      protected var _using_skill:int;
      
      protected var _using_normal_skill:int;
      
      protected var _protypeObject:Object;
      
      protected var _preciousLevel:uint;
      
      protected var _preciousMaxReachLevel:uint;
      
      protected var _preciousSkill:Vector.<SkillInfoADT>;
      
      protected var _preciousCurrentExp:uint;
      
      protected var _preciousNextLevelExp:Number;
      
      protected var _preciousExpListid:int = 1;
      
      protected var _heroNatureSkillId:int;
      
      protected var _preciousType:uint;
      
      protected var _preciousPercent:Number;
      
      protected var _preciousItemTemid:uint;
      
      protected var _unPreciousType:uint;
      
      protected var _unPreciousPercent:Number;
      
      protected var _unPreciousItemTemid:uint;
      
      protected var _techSkill:SkillInfoADT;
      
      protected var _learnSkillNeedLevel:uint;
      
      protected var _preciouseAddPropertiesList:Vector.<HeroPropertyADT>;
      
      protected var _preciouseNeedTransNum:uint;
      
      protected var _heritage:Boolean;
      
      private const NAME_DEVIL_FRUIT:String = "daimonApple";
      
      private var _equipChangeFlag:Boolean;
      
      public var partnerDress:PartnerDress;
      
      protected var _exp:int;
      
      private var _fruitChangeFlag:Boolean;
      
      // Ruffle patch: the constructor and the skillLevel setter ran two E4X filters over the
      // full heros_talent_up.xml / heroes.xml (672 heroes) for every hero object. Under Ruffle
      // that costs tens of ms each, paid many times at login. Same lookups from indexes built once
      // (numeric ==, first match, exactly like the filters).
      private static var _talentUpIndex:Object;

      private static var _talentUpIndexOf:XML;

      private static var _templateIndex:Object;

      private static var _templateCount:Object;

      private static var _templateIndexOf:XML;

      private static function talentUpNode(param1:int) : XML
      {
         var node:XML = null;
         var n:Number = NaN;
         var key:String = null;
         if(_talentUpIndex == null || _talentUpIndexOf != XmlManager.heroTalentUpXml)
         {
            _talentUpIndex = {};
            _talentUpIndexOf = XmlManager.heroTalentUpXml;
            for each(node in XmlManager.heroTalentUpXml.elements())
            {
               if(node.@heroId.length() > 0)
               {
                  n = Number(String(node.@heroId));
                  if(!isNaN(n))
                  {
                     key = String(n);
                     if(!_talentUpIndex.hasOwnProperty(key))
                     {
                        _talentUpIndex[key] = node;
                     }
                  }
               }
            }
         }
         key = String(Number(param1));
         return _talentUpIndex.hasOwnProperty(key) ? _talentUpIndex[key] : null;
      }

      private static function natureSkillFromTemplate(param1:int) : int
      {
         var node:XML = null;
         var n:Number = NaN;
         var key:String = null;
         if(_templateIndex == null || _templateIndexOf != XmlManager.heroTemplete)
         {
            _templateIndex = {};
            _templateCount = {};
            _templateIndexOf = XmlManager.heroTemplete;
            for each(node in XmlManager.heroTemplete.children())
            {
               if(node.@htid.length() > 0)
               {
                  n = Number(String(node.@htid));
                  if(!isNaN(n))
                  {
                     key = String(n);
                     if(!_templateIndex.hasOwnProperty(key))
                     {
                        _templateIndex[key] = node;
                        _templateCount[key] = 1;
                     }
                     else
                     {
                        _templateCount[key] = _templateCount[key] + 1;
                     }
                  }
               }
            }
         }
         key = String(Number(param1));
         if(!_templateIndex.hasOwnProperty(key))
         {
            return 0;
         }
         if(_templateCount[key] > 1)
         {
            return int(XmlManager.heroTemplete.children().(@htid == param1).attribute("talentId"));
         }
         return int(XML(_templateIndex[key]).attribute("talentId"));
      }

      public function HeroData(param1:Object)
      {
         var xmlSkillUp:XML;
         var key:String = null;
         var data:Object = param1;
         this._elveInfo = {};
         super();
         if(!data)
         {
            return;
         }
         this._protypeObject = data;
         this._equipments = new HeroEquipmens();
         this._devilFruits = new HeroDevilFruit();
         this._dress = new FashionableDressList();
         this._treasure = new HeroTreasureList();
         this._element = new HeroElementList();
         for(key in data)
         {
            try
            {
               this["_" + key] = data[key];
            }
            catch(e:Error)
            {
               trace(e.toString());
            }
         }
         try
         {
            this.armingInfo = data.armingInfo;
            this.daimonApple = data.daimonApple;
         }
         catch(e:Error)
         {
            trace(e.toString());
         }
         this.refreshVaheroData();
         this._preciousExpListid = HeroDataUtil.indexIDOfHeroPreciouseExpList(this._htid);
         if(this._preciousExpListid <= 0)
         {
            this._preciousExpListid = 1;
         }
         xmlSkillUp = talentUpNode(this._htid);
         if(this._skillLevel > 1)
         {
            this._heroNatureSkillId = int(xmlSkillUp.@["idLevel_" + String(this._skillLevel)]);
         }
         else
         {
            this._heroNatureSkillId = natureSkillFromTemplate(this._htid);
         }
         this.refreshPreciouseLevelInfo();
         this._unPreciousType = HeroDataUtil.indexHeroHateItemType(this._htid);
         this._unPreciousPercent = -HeroDataUtil.indexHeroHateItemPercent(this._htid);
         this._preciousType = HeroDataUtil.indexHeroPreciouseItemType(this._htid);
         this._preciousPercent = HeroDataUtil.indexHeroPreciouseItemPercent(this._htid);
         this._learnSkillNeedLevel = HeroDataUtil.indexHeroPreciouseSkillNeedLevel(this._htid);
         this._preciousItemTemid = HeroDataUtil.indexHeroPreciouseItemTempleteid(this._htid);
         this._unPreciousItemTemid = HeroDataUtil.indexHeroHateItemTempleteid(this._htid);
      }
      
      public function get territoryLv() : int
      {
         return this._territoryLv;
      }
      
      public function set territoryLv(param1:int) : void
      {
         this._territoryLv = param1;
      }
      
      public function get elveInfo() : Object
      {
         return this._elveInfo;
      }
      
      public function get skillLevel() : int
      {
         return this._skillLevel;
      }
      
      public function set skillLevel(param1:int) : void
      {
         var xmlSkillUp:XML = null;
         var value:int = param1;
         this._skillLevel = value;
         xmlSkillUp = talentUpNode(this._htid);
         if(this._skillLevel > 1)
         {
            this._heroNatureSkillId = int(xmlSkillUp.@["idLevel_" + String(this._skillLevel)]);
         }
         else
         {
            this._heroNatureSkillId = natureSkillFromTemplate(this._htid);
         }
      }
      
      public function get hakiInfo() : Object
      {
         return this._hakiInfo;
      }
      
      public function set hakiInfo(param1:Object) : void
      {
         this._hakiInfo = param1;
      }
      
      public function soulTransferTo(param1:uint) : void
      {
         this.htid = param1;
      }
      
      public function get va_hero() : Object
      {
         return this._va_hero;
      }
      
      public function set va_hero(param1:Object) : void
      {
         this._va_hero = param1;
      }
      
      public function get htid() : int
      {
         return this._htid;
      }
      
      public function set htid(param1:int) : void
      {
         this._htid = param1;
      }
      
      public function get curHp() : int
      {
         return this._curHp;
      }
      
      public function set curHp(param1:int) : void
      {
         this._curHp = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get job() : int
      {
         return this._job;
      }
      
      public function set job(param1:int) : void
      {
         this._job = param1;
      }
      
      public function get hid() : int
      {
         return this._hid;
      }
      
      public function set hid(param1:int) : void
      {
         this._hid = param1;
      }
      
      public function get status() : int
      {
         return this._status;
      }
      
      public function set status(param1:int) : void
      {
         this._status = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      private function set _102865796level(param1:int) : void
      {
         var _loc2_:int = this._level;
         this._level = param1;
         if(MainData.getInstance().groupData.roleModle.hid == this.hid)
         {
            if(_loc2_ + 1 == param1)
            {
               MainData.getInstance().userData.setMaxBloodPackage();
            }
         }
      }
      
      public function get rebirthNum() : int
      {
         return this._rebirthNum;
      }
      
      public function set rebirthNum(param1:int) : void
      {
         this._rebirthNum = param1;
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      private function set _100893exp(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:uint = uint(this._level);
         var _loc3_:uint = uint(param1);
         if(this.htid == 0 || this._level == 0)
         {
            return;
         }
         if(this.hid == MainData.getInstance().groupData.roleModle.hid)
         {
            while(true)
            {
               if(_loc2_ >= Environment.USER_MAX_LEVEL)
               {
                  _loc3_ = 0;
                  break;
               }
               _loc5_ = UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(this.htid),_loc2_ + 1);
               if(_loc3_ < _loc5_)
               {
                  break;
               }
               _loc3_ -= _loc5_;
               _loc2_ += 1;
            }
         }
         else
         {
            while(true)
            {
               _loc6_ = UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(this.htid),_loc2_ + 1);
               if(_loc2_ >= MainData.getInstance().groupData.roleModle.level)
               {
                  _loc3_ = 0;
                  _loc2_ = uint(MainData.getInstance().groupData.roleModle.level);
                  break;
               }
               if(_loc6_ > _loc3_)
               {
                  break;
               }
               _loc2_ += 1;
               _loc3_ -= _loc6_;
            }
         }
         var _loc4_:Boolean = false;
         if(_loc2_ != this._level)
         {
            this.level = _loc2_;
            _loc4_ = true;
         }
         if(_loc4_ || _loc3_ != this._exp)
         {
            this._exp = _loc3_;
         }
      }
      
      protected function refreshVaheroData() : void
      {
         var _loc1_:String = null;
         var _loc2_:game.items.framework.items.Item = null;
         var _loc3_:String = null;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc5_:String = null;
         var _loc6_:game.items.framework.items.Item = null;
         if(this._va_hero != null)
         {
            if(this._va_hero.hasOwnProperty("goodwill"))
            {
               if(this._va_hero["goodwill"].hasOwnProperty("level"))
               {
                  this._preciousLevel = uint(this._va_hero["goodwill"]["level"]);
               }
               if(this._va_hero["goodwill"].hasOwnProperty("exp"))
               {
                  this._preciousCurrentExp = uint(this._va_hero["goodwill"]["exp"]);
               }
               if(this._va_hero["goodwill"].hasOwnProperty("heritage"))
               {
                  this._heritage = Boolean(this._va_hero["goodwill"]["heritage"]);
               }
            }
            if(this._va_hero.hasOwnProperty("dress"))
            {
               this._dressInfo = this._va_hero["dress"];
               for(_loc1_ in this._dressInfo)
               {
                  if(Boolean(this._dressInfo[_loc1_]) && Boolean(this._dressInfo[_loc1_].hasOwnProperty("item_template_id")) && Boolean(this._dressInfo[_loc1_].hasOwnProperty("item_id")))
                  {
                     _loc2_ = ItemFactory.creatItem(this._dressInfo[_loc1_],true);
                     this.setDress(_loc2_ as FashionDress);
                  }
               }
            }
            if(this._va_hero.hasOwnProperty("jewelry"))
            {
               this._treasureInfo = this._va_hero["jewelry"];
               for(_loc3_ in this._treasureInfo)
               {
                  if(Boolean(this._treasureInfo[_loc3_]) && Boolean(this._treasureInfo[_loc3_].hasOwnProperty("item_template_id")) && Boolean(this._treasureInfo[_loc3_].hasOwnProperty("item_id")))
                  {
                     _loc4_ = ItemFactory.creatItem(this._treasureInfo[_loc3_],true);
                     this.setTreasureAt(TreasureItem(_loc4_),int(_loc3_));
                  }
               }
            }
            if(this._va_hero.hasOwnProperty("element"))
            {
               this._elementInfo = this._va_hero["element"];
               for(_loc5_ in this._elementInfo)
               {
                  if(Boolean(this._elementInfo[_loc5_]) && Boolean(this._elementInfo[_loc5_].hasOwnProperty("item_template_id")) && Boolean(this._elementInfo[_loc5_].hasOwnProperty("item_id")))
                  {
                     _loc6_ = ItemFactory.creatItem(this._elementInfo[_loc5_],true);
                     this.setElementAt(ElementItem(_loc6_),int(_loc5_));
                  }
               }
            }
            if(this._va_hero.hasOwnProperty("haki"))
            {
               this._hakiInfo = this._va_hero["haki"];
            }
            if(this._va_hero.hasOwnProperty("master_haki_id"))
            {
               this._territoryLv = this._va_hero["master_haki_id"];
            }
            if(this._va_hero.hasOwnProperty("talnet_skill_level"))
            {
               this._skillLevel = this._va_hero["talnet_skill_level"];
            }
            if(this._va_hero.hasOwnProperty("elveInfo"))
            {
               this._elveInfo = this._va_hero["elveInfo"];
            }
            if(this._va_hero.hasOwnProperty("partnerdress"))
            {
               this._partnerdressInfo = this._va_hero["partnerdress"];
               for(_loc1_ in this._partnerdressInfo)
               {
                  if(Boolean(this._partnerdressInfo[_loc1_]) && Boolean(this._partnerdressInfo[_loc1_].hasOwnProperty("item_template_id")) && Boolean(this._partnerdressInfo[_loc1_].hasOwnProperty("item_id")))
                  {
                     _loc2_ = ItemFactory.creatItem(this._partnerdressInfo[_loc1_],true);
                     this.partnerDress = _loc2_ as PartnerDress;
                  }
               }
            }
         }
      }
      
      public function addExp(param1:int) : void
      {
         this.exp += param1;
      }
      
      public function getFruitAt(param1:int) : DevilFruit
      {
         if(this._devilFruits)
         {
            return this._devilFruits.getDevilFruitAt(param1);
         }
         return null;
      }
      
      public function setFruitAt(param1:DevilFruit, param2:int) : void
      {
         var _loc3_:DevilFruit = this._devilFruits.getDevilFruitAt(param2) as DevilFruit;
         this._devilFruits.setFruitAt(param1,param2);
         param1 && (this.fruitChange = !this.fruitChange);
      }
      
      public function set daimonApple(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:game.items.framework.items.Item = null;
         this._daimonApple = param1;
         if(!param1)
         {
            return;
         }
         for(_loc2_ in this._daimonApple)
         {
            _loc3_ = null;
            if(Boolean(this._daimonApple[_loc2_]) && Boolean(this._daimonApple[_loc2_].hasOwnProperty("item_template_id")) && Boolean(this._daimonApple[_loc2_].hasOwnProperty("item_id")))
            {
               _loc3_ = ItemFactory.creatItem(this._daimonApple[_loc2_],true);
            }
            this.setFruitAt(_loc3_ as DevilFruit,int(_loc2_));
         }
      }
      
      public function getPositionFruitInfo(param1:uint) : int
      {
         if(HeroDataUtil.isRoleHero(this.htid))
         {
            return this._devilFruits.positionState(this.htid,this.level,param1);
         }
         return this._devilFruits.positionState(this.htid,this.rebirthNum,param1);
      }
      
      public function get fruitChange() : Boolean
      {
         return this._fruitChangeFlag;
      }
      
      private function set _352021276fruitChange(param1:Boolean) : void
      {
         this._fruitChangeFlag = !this._fruitChangeFlag;
      }
      
      public function getEquipmentAt(param1:int) : game.items.framework.items.Item
      {
         if(this._equipments)
         {
            return this._equipments.getEquipmenAt(param1);
         }
         return null;
      }
      
      public function setEquipmentAt(param1:Equipment, param2:int) : void
      {
         this._equipments.setEquipmentAt(param1,param2);
         this.equipmentChange = !this.equipmentChange;
      }
      
      public function removeAllEquip() : void
      {
         this._equipments.removeAll();
         this._treasure.removeAll();
         this.equipmentChange = !this.equipmentChange;
      }
      
      public function set armingInfo(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:game.items.framework.items.Item = null;
         this._armingInfo = param1;
         for(_loc2_ in this._armingInfo)
         {
            if(Boolean(this._armingInfo[_loc2_]) && Boolean(this._armingInfo[_loc2_].hasOwnProperty("item_template_id")) && Boolean(this._armingInfo[_loc2_].hasOwnProperty("item_id")))
            {
               _loc3_ = ItemFactory.creatItem(this._armingInfo[_loc2_],true);
               this.setEquipmentAt(_loc3_ as Equipment,int(_loc2_));
            }
         }
      }
      
      public function getAllEquipBaseAddtionValue(param1:String) : int
      {
         return 0;
      }
      
      public function isMaxPreciouseLevel() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:uint = uint(HeroDataUtil.indexPreciouseUpLevelNeed(this.htid,this._preciousLevel));
         if(HeroDataUtil.isRoleHero(this.htid))
         {
            if(_loc1_ > this.level)
            {
               return true;
            }
         }
         else
         {
            if(_loc1_ > this.rebirthNum)
            {
               return true;
            }
            if(HeroDataUtil.getHeroLevelMaxReBirth(Environment.USER_MAX_LEVEL) == this.rebirthNum)
            {
               return true;
            }
         }
         return false;
      }
      
      public function isOverMaxPreciouseLevel(param1:uint) : Boolean
      {
         var _loc6_:Boolean = false;
         var _loc7_:uint = 0;
         var _loc8_:Boolean = false;
         var _loc9_:uint = 0;
         var _loc2_:uint = this.preciousNextLevelExp;
         var _loc3_:uint = this.preciousCurrentExp;
         var _loc4_:Number = param1 + _loc3_;
         var _loc5_:uint = uint(HeroDataUtil.indexPreciouseUpLevelNeed(this.htid,this._preciousLevel));
         if(HeroDataUtil.isRoleHero(this.htid))
         {
            if(_loc5_ > this.level)
            {
               return true;
            }
         }
         else
         {
            if(_loc5_ > this.rebirthNum)
            {
               return true;
            }
            _loc7_ = uint(HeroDataUtil.getHeroLevelMaxReBirth(Environment.USER_MAX_LEVEL));
            if(_loc7_ < _loc5_)
            {
               return true;
            }
         }
         if(this._preciousLevel == this.preciousMaxReachLevel)
         {
            return true;
         }
         if(_loc3_ + param1 >= _loc2_)
         {
            _loc8_ = true;
            _loc9_ = 0;
            while(_loc8_)
            {
               _loc2_ = HeroDataUtil.indexPreciouseLevelNeedExp(this._htid,this._preciousLevel + _loc9_);
               _loc9_++;
               _loc4_ -= _loc2_;
               if(_loc4_ < 0 || this._preciousLevel + _loc9_ - 1 > this.preciousMaxReachLevel)
               {
                  _loc8_ = false;
                  _loc9_--;
               }
            }
            if(!_loc7_)
            {
            }
            return this._preciousLevel + _loc9_ > this.preciousMaxReachLevel;
         }
         return false;
      }
      
      protected function refreshPreciouseLevelInfo() : void
      {
         this._preciousNextLevelExp = HeroDataUtil.indexPreciouseLevelNeedExp(this._htid,this._preciousLevel);
         this._preciouseNeedTransNum = HeroDataUtil.indexPreciouseUpLevelNeed(this._htid,this._preciousLevel);
         this._preciouseAddPropertiesList = HeroDataUtil.indexPreciouseLevelAddPropertyList(this._preciousLevel);
      }
      
      protected function refreshPreciouseMaxLevel() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:uint = uint(HeroDataUtil.indexPreciouseUpLevelNeed(this.htid,this.preciousLevel));
         var _loc3_:uint = this.preciousLevel;
         if(HeroDataUtil.isRoleHero(this.htid))
         {
            while(_loc1_)
            {
               if(_loc2_ > this.level || this.rebirthNum > 10000)
               {
                  _loc1_ = false;
                  this._preciousMaxReachLevel = _loc3_;
               }
               else
               {
                  _loc3_++;
                  _loc2_ = uint(HeroDataUtil.indexPreciouseUpLevelNeed(this.htid,_loc3_));
               }
            }
         }
         else
         {
            while(_loc1_)
            {
               if(_loc2_ > this.rebirthNum || this.rebirthNum > 10000)
               {
                  _loc1_ = false;
                  this._preciousMaxReachLevel = _loc3_;
               }
               else
               {
                  _loc3_++;
                  _loc2_ = uint(HeroDataUtil.indexPreciouseUpLevelNeed(this.htid,_loc3_));
               }
            }
         }
         if(this._preciousMaxReachLevel > Environment.PRECIOUSE_MAX_LEVEL)
         {
            this._preciousMaxReachLevel = Environment.PRECIOUSE_MAX_LEVEL;
         }
      }
      
      public function addExpToGoodWill(param1:uint, param2:Boolean = true) : void
      {
         var _loc10_:Boolean = false;
         var _loc3_:uint = this.preciousNextLevelExp;
         var _loc4_:uint = this.preciousNextLevelExp;
         var _loc5_:uint = this.preciousCurrentExp;
         var _loc6_:Number = param1 + _loc5_;
         var _loc7_:uint = 0;
         var _loc8_:uint = uint(HeroDataUtil.indexPreciouseUpLevelNeed(this.htid,this._preciousLevel));
         var _loc9_:uint = 0;
         if(_loc5_ + param1 >= _loc4_)
         {
            _loc10_ = true;
            while(_loc10_)
            {
               _loc4_ = HeroDataUtil.indexPreciouseLevelNeedExp(this._htid,this._preciousLevel + _loc9_);
               _loc9_++;
               _loc6_ -= _loc4_;
               if(_loc6_ < 0)
               {
                  _loc10_ = false;
                  this._preciousCurrentExp = _loc6_ + _loc4_;
                  this._preciousLevel += _loc9_ - 1;
               }
            }
         }
         else
         {
            this._preciousCurrentExp += param1;
         }
         this.refreshPreciouseLevelInfo();
         if(param2)
         {
            if(_loc5_ + param1 >= _loc3_)
            {
               AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousLevelUp,this.hid);
            }
            else
            {
               AppFacade.instance.sendNotification(HeroPreciousPannelMediator.HeroPreciousExpUp);
            }
         }
      }
      
      public function beHeritPreciouse(param1:uint, param2:uint) : void
      {
         this._preciousCurrentExp = param2;
         this._preciousLevel = param1;
         this.refreshPreciouseLevelInfo();
         this.refreshPreciouseMaxLevel();
      }
      
      public function changeHeritage(param1:Boolean) : void
      {
         this._heritage = param1;
      }
      
      public function get hasEquipment() : Boolean
      {
         if(this._equipments != null)
         {
            return this._equipments.hasEquip;
         }
         return false;
      }
      
      public function get equipsList() : Array
      {
         if(this._equipments != null)
         {
            return this._equipments.equipsList;
         }
         return [];
      }
      
      public function get equipmentChange() : Boolean
      {
         return this._equipChangeFlag;
      }
      
      private function set _165216990equipmentChange(param1:Boolean) : void
      {
         this._equipChangeFlag = !this._equipChangeFlag;
      }
      
      public function get partnerDressList() : Array
      {
         var _loc1_:Array = [];
         this.partnerDress != null && _loc1_.push(this.partnerDress);
         return _loc1_;
      }
      
      public function hasEquip() : Boolean
      {
         if(this._equipments != null)
         {
            return this._equipments.hasEquip;
         }
         return false;
      }
      
      public function get hasPartnerDress() : Boolean
      {
         if(this.partnerDress != null)
         {
            return this.partnerDress;
         }
         return false;
      }
      
      public function getDress() : FashionDress
      {
         if(this._dress)
         {
            return this._dress.getDress();
         }
         return null;
      }
      
      public function setDress(param1:FashionDress) : void
      {
         this._dress.setDressAt(param1);
         this.equipmentChange = !this.equipmentChange;
      }
      
      public function get hasDress() : Boolean
      {
         if(this._dress != null)
         {
            return this._dress.hasDress;
         }
         return false;
      }
      
      public function get dressList() : Array
      {
         if(this._dress != null)
         {
            return this._dress.dressList;
         }
         return [];
      }
      
      public function get devilFruitList() : Array
      {
         if(this._devilFruits != null)
         {
            return this._devilFruits.devilFruitList;
         }
         return [];
      }
      
      public function get treasureList() : Array
      {
         if(this._treasure != null)
         {
            return this._treasure.treasuresList;
         }
         return [];
      }
      
      public function setTreasureAt(param1:TreasureItem, param2:int) : void
      {
         this._treasure.setTreasureAt(param1,param2);
         this.equipmentChange = !this.equipmentChange;
      }
      
      public function removeAllTreasure() : void
      {
         this._treasure.removeAll();
         this.equipmentChange = !this.equipmentChange;
      }
      
      public function hasTreasure() : Boolean
      {
         if(this._treasure != null)
         {
            return this._treasure.hasTreasure;
         }
         return false;
      }
      
      public function getTreasureAt(param1:int) : TreasureItem
      {
         if(this._treasure)
         {
            return this._treasure.getTreasureAt(param1) as TreasureItem;
         }
         return null;
      }
      
      public function get elementList() : Array
      {
         if(this._element != null)
         {
            return this._element.elementList;
         }
         return [];
      }
      
      public function setElementAt(param1:ElementItem, param2:int) : void
      {
         this._element.setElementAt(param1,param2);
         this.equipmentChange = !this.equipmentChange;
      }
      
      public function getElementAt(param1:int) : ElementItem
      {
         if(this._element)
         {
            return this._element.getElementAt(param1) as ElementItem;
         }
         return null;
      }
      
      public function hasElement() : Boolean
      {
         if(this._element != null)
         {
            return this._element.hasElement;
         }
         return false;
      }
      
      public function removeAllElement() : void
      {
         this._element.removeAll();
         this.equipmentChange = !this.equipmentChange;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["exp","level","equipmentChange","fruitChange"]);
      }
      
      public function get transfer_num() : int
      {
         return this._transfer_num;
      }
      
      public function set transfer_num(param1:int) : void
      {
         this._transfer_num = param1;
      }
      
      public function get protypeObject() : Object
      {
         return this._protypeObject;
      }
      
      public function get devilFruits() : HeroDevilFruit
      {
         return this._devilFruits;
      }
      
      public function get techSkill() : SkillInfoADT
      {
         if(this._techSkill == null)
         {
            this._techSkill = HeroDataUtil.indexHeroPreciouseSkillInfo(this._htid,MainData.getInstance().groupData.roleModle.htid);
         }
         return this._techSkill;
      }
      
      public function get learnGoodWillSkillNeedLevel() : uint
      {
         return this._learnSkillNeedLevel;
      }
      
      public function get unPreciousPercent() : Number
      {
         return this._unPreciousPercent;
      }
      
      public function get unPreciousType() : uint
      {
         return this._unPreciousType;
      }
      
      public function get preciousPercent() : Number
      {
         return this._preciousPercent;
      }
      
      public function get preciousType() : uint
      {
         return this._preciousType;
      }
      
      public function get preciousExpListid() : int
      {
         return this._preciousExpListid;
      }
      
      public function get heroNatureSkillId() : int
      {
         return this._heroNatureSkillId;
      }
      
      public function get preciousNextLevelExp() : Number
      {
         return this._preciousNextLevelExp;
      }
      
      public function get preciousCurrentExp() : uint
      {
         return this._preciousCurrentExp;
      }
      
      public function get preciouseLearnSkillNeedLevel() : int
      {
         return this._learnSkillNeedLevel;
      }
      
      public function get preciousSkill() : Vector.<SkillInfoADT>
      {
         return this._preciousSkill;
      }
      
      public function get preciousLevel() : uint
      {
         return this._preciousLevel;
      }
      
      public function get isPreciousLevelOverMax() : Boolean
      {
         return this._preciousLevel >= Environment.PRECIOUSE_MAX_LEVEL;
      }
      
      public function get preciousLevelString() : String
      {
         var _loc1_:String = "";
         if(this._preciousLevel >= Environment.PRECIOUSE_MAX_LEVEL)
         {
            return "Lv." + this._preciousLevel + "(max)";
         }
         return "Lv." + this._preciousLevel;
      }
      
      public function get preciouseAddPropertiesList() : Vector.<HeroPropertyADT>
      {
         return this._preciouseAddPropertiesList;
      }
      
      public function get preciouseAddPropertiesListOfNextLevel() : Vector.<HeroPropertyADT>
      {
         return HeroDataUtil.indexPreciouseLevelAddPropertyList(this._preciousLevel + 1);
      }
      
      public function get preciouseNeedTransNum() : uint
      {
         return this._preciouseNeedTransNum;
      }
      
      public function get preciousItemTemid() : uint
      {
         return this._preciousItemTemid;
      }
      
      public function get unPreciousItemTemid() : uint
      {
         return this._unPreciousItemTemid;
      }
      
      public function get preciousMaxReachLevel() : uint
      {
         return this._preciousMaxReachLevel;
      }
      
      public function get heritage() : Boolean
      {
         return this._heritage;
      }
      
      public function get totalPreciouseExp() : uint
      {
         if(this._preciousLevel > 0)
         {
            return HeroDataUtil.indexPreciouseLevelNeedTotalExp(this.htid,this._preciousLevel - 1) + this._preciousCurrentExp;
         }
         return this._preciousCurrentExp;
      }
      
      public function get showDress() : Boolean
      {
         return this._showDress;
      }
      
      public function set showDress(param1:Boolean) : void
      {
         this._showDress = param1;
      }
      
      public function get equipments() : HeroEquipmens
      {
         return this._equipments;
      }
      
      [Bindable(event="propertyChange")]
      public function set equipmentChange(param1:Boolean) : void
      {
         var _loc2_:Object = this.equipmentChange;
         if(_loc2_ !== param1)
         {
            this._165216990equipmentChange = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"equipmentChange",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set exp(param1:int) : void
      {
         var _loc2_:Object = this.exp;
         if(_loc2_ !== param1)
         {
            this._100893exp = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"exp",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set level(param1:int) : void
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
      public function set fruitChange(param1:Boolean) : void
      {
         var _loc2_:Object = this.fruitChange;
         if(_loc2_ !== param1)
         {
            this._352021276fruitChange = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fruitChange",_loc2_,param1));
            }
         }
      }
   }
}

