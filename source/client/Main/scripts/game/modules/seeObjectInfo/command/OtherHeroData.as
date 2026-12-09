package game.modules.seeObjectInfo.command
{
   import game.data.group.FashionableDressList;
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailPropertyTagName;
   import game.data.group.HeroDevilFruit;
   import game.data.group.HeroElementList;
   import game.data.group.HeroEquipmens;
   import game.data.group.HeroTreasureList;
   import game.data.skill.HeroSkillInfoADT;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.TreasureItem;
   
   public class OtherHeroData extends HeroData
   {
      
      private var _isRole:Boolean;
      
      private var _giftProperty:OtherHeroGiftInfoADT;
      
      private var _skillInfo:HeroSkillInfoADT;
      
      private var _result:Object;
      
      private var _maxHp:int;
      
      private var _agile:Number;
      
      private var _intelligence:Number;
      
      private var _strength:Number;
      
      private var _goodWil_lv:int;
      
      private var _goodWil_exp:int;
      
      private var _data:Object;
      
      private var _imageDress:int;
      
      private var _roleManlyLv:int;
      
      private var petTelnetObj:Object;
      
      public function OtherHeroData(param1:Object, param2:String, param3:int, param4:Boolean = true, param5:Object = null)
      {
         if(param1)
         {
            this._maxHp = param1.maxHp;
            this._intelligence = param1.itg;
            this._agile = param1.agile;
            this._strength = param1.stg;
            _hid = param1.hid;
            _htid = param1.htid;
            _htid = param1.htid;
            _level = param1.level;
            delete param1.maxHp;
            delete param1.itg;
            delete param1.agile;
            delete param1.stg;
            delete param1.stgAdd;
            delete param1.agileAdd;
            delete param1.itgAdd;
            delete param1.all_exp;
            super(null);
            _protypeObject = param1;
            this._isRole = HeroDataUtil.isRoleHero(htid);
            this.petTelnetObj = param5;
            if(!this._isRole)
            {
               this.name = HeroDataUtil.indexHeroNameBytid(htid);
            }
            else
            {
               this.name = param2;
               this._transfer_num = param3;
            }
            (this._isRole || param4) && this.parseData();
         }
      }
      
      public function parseData() : void
      {
         var key:String = null;
         if(_devilFruits)
         {
            return;
         }
         _devilFruits = new HeroDevilFruit();
         _dress = new FashionableDressList();
         _treasure = new HeroTreasureList();
         _element = new HeroElementList();
         for(key in _protypeObject)
         {
            try
            {
               this["_" + key] = _protypeObject[key];
            }
            catch(e:Error)
            {
               trace(e.toString());
            }
         }
         this.daimonApple = _protypeObject.daimonApple;
         this.refreshVaheroData();
         this._preciousExpListid = HeroDataUtil.indexIDOfHeroPreciouseExpList(htid);
         if(this._preciousExpListid <= 0)
         {
            this._preciousExpListid = 1;
         }
         refreshPreciouseLevelInfo();
         this._giftProperty = new OtherHeroGiftInfoADT();
         this._skillInfo = new HeroSkillInfoADT();
         this._skillInfo.htid = this.htid;
         if(this._isRole)
         {
            this._skillInfo.nomalSkill.id = this._using_normal_skill;
            this._skillInfo.killSkill.id = this._using_skill;
         }
         this._giftProperty.ini(this.htid,this.level,this.transfer_num,this.dressList,this.treasureList,this.devilFruits,_hid,this.partnerDressList,this.petTelnetObj);
         this._goodWil_lv = _protypeObject.va_hero.goodwill.level;
         this._goodWil_exp = _protypeObject.va_hero.goodwill.exp;
      }
      
      public function set talent_st_id(param1:int) : void
      {
         this._giftProperty.talent_st_id = param1;
      }
      
      public function get intelligence() : Number
      {
         return this._intelligence;
      }
      
      public function get baseIntelligence() : Number
      {
         var _loc3_:XML = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.htid))
         {
            _loc2_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.intelligence));
         }
         else
         {
            _loc3_ = HeroDataUtil.getTranforXMLNode(this.transfer_num,this.htid);
            if(_loc3_)
            {
               _loc2_ = int(_loc3_.@transfer_baseInt);
            }
         }
         return Math.floor(_loc2_ / 100);
      }
      
      private function indexXMLDataByHeroId(param1:String) : Object
      {
         var _loc2_:XML = HeroDataUtil.getElementPropertyById(htid);
         var _loc3_:Object = {};
         if(Boolean(_loc2_) && _loc2_.attribute(param1).toString() != "")
         {
            _loc3_ = _loc2_.attribute(param1).toString();
         }
         return _loc3_;
      }
      
      public function get agile() : Number
      {
         return this._agile;
      }
      
      public function get baseAgile() : Number
      {
         var _loc3_:XML = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.htid))
         {
            _loc2_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.agile));
         }
         else
         {
            _loc3_ = HeroDataUtil.getTranforXMLNode(this.transfer_num,this.htid);
            if(_loc3_)
            {
               _loc2_ = int(_loc3_.@transfer_baseAgi);
            }
         }
         return Math.floor(_loc2_ / 100);
      }
      
      public function get strength() : Number
      {
         return this._strength;
      }
      
      public function get baseStrength() : Number
      {
         var _loc3_:XML = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.htid))
         {
            _loc2_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.strength));
         }
         else
         {
            _loc3_ = HeroDataUtil.getTranforXMLNode(this.transfer_num,this.htid);
            if(_loc3_)
            {
               _loc2_ = int(_loc3_.@transfer_baseStr);
            }
         }
         return Math.floor(_loc2_ / 100);
      }
      
      public function get maxHp() : int
      {
         return this._maxHp;
      }
      
      public function get isRole() : Boolean
      {
         return this._isRole;
      }
      
      public function get skillInfo() : HeroSkillInfoADT
      {
         return this._skillInfo;
      }
      
      public function get tianfu() : OtherHeroGiftInfoADT
      {
         return this._giftProperty;
      }
      
      public function get agileAddValue() : Number
      {
         return this.agile - this.baseAgile;
      }
      
      public function get strengthAddValue() : Number
      {
         return this.strength - this.baseStrength;
      }
      
      public function get intelligenceAddValue() : Number
      {
         return this.intelligence - this.baseIntelligence;
      }
      
      override public function set armingInfo(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:game.items.framework.items.Item = null;
         _armingInfo = param1;
         for(_loc2_ in _armingInfo)
         {
            if(Boolean(_armingInfo[_loc2_]) && Boolean(_armingInfo[_loc2_].hasOwnProperty("item_template_id")) && Boolean(_armingInfo[_loc2_].hasOwnProperty("item_id")))
            {
               _loc3_ = ItemFactory.creatItem(_armingInfo[_loc2_],false,false);
               this.setEquipmentAt(_loc3_ as Equipment,int(_loc2_));
            }
         }
      }
      
      override public function set daimonApple(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:game.items.framework.items.Item = null;
         this._daimonApple = param1;
         if(!param1)
         {
            return;
         }
         for(_loc2_ in _daimonApple)
         {
            if(Boolean(_daimonApple[_loc2_]) && Boolean(_daimonApple[_loc2_].hasOwnProperty("item_template_id")) && Boolean(_daimonApple[_loc2_].hasOwnProperty("item_id")))
            {
               _loc3_ = ItemFactory.creatItem(_daimonApple[_loc2_],false,false);
               this.setFruitAt(_loc3_ as DevilFruit,int(_loc2_));
            }
         }
      }
      
      override public function getEquipmentAt(param1:int) : game.items.framework.items.Item
      {
         if(!_equipments)
         {
            _equipments = new HeroEquipmens();
            this.armingInfo = _protypeObject.armingInfo;
         }
         return super.getEquipmentAt(param1);
      }
      
      override protected function refreshVaheroData() : void
      {
         var _loc1_:String = null;
         var _loc2_:game.items.framework.items.Item = null;
         var _loc3_:String = null;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc5_:String = null;
         var _loc6_:game.items.framework.items.Item = null;
         if(_va_hero != null)
         {
            if(_va_hero.hasOwnProperty("goodwill"))
            {
               if(_va_hero["goodwill"].hasOwnProperty("level"))
               {
                  this._preciousLevel = uint(_va_hero["goodwill"]["level"]);
               }
               if(_va_hero["goodwill"].hasOwnProperty("exp"))
               {
                  this._preciousCurrentExp = uint(_va_hero["goodwill"]["exp"]);
               }
               if(_va_hero["goodwill"].hasOwnProperty("heritage"))
               {
                  this._heritage = Boolean(_va_hero["goodwill"]["heritage"]);
               }
            }
            if(_va_hero.hasOwnProperty("dress"))
            {
               this._dressInfo = _va_hero["dress"];
               for(_loc1_ in _dressInfo)
               {
                  if(Boolean(_dressInfo[_loc1_]) && Boolean(_dressInfo[_loc1_].hasOwnProperty("item_template_id")) && Boolean(_dressInfo[_loc1_].hasOwnProperty("item_id")))
                  {
                     _loc2_ = ItemFactory.creatItem(_dressInfo[_loc1_],false,false);
                     this.setDress(_loc2_ as FashionDress);
                  }
               }
            }
            if(_va_hero.hasOwnProperty("jewelry"))
            {
               this._treasureInfo = _va_hero["jewelry"];
               for(_loc3_ in _treasureInfo)
               {
                  if(Boolean(_treasureInfo[_loc3_]) && Boolean(_treasureInfo[_loc3_].hasOwnProperty("item_template_id")) && Boolean(_treasureInfo[_loc3_].hasOwnProperty("item_id")))
                  {
                     _loc4_ = ItemFactory.creatItem(_treasureInfo[_loc3_],false,false);
                     this.setTreasureAt(TreasureItem(_loc4_),int(_loc3_));
                  }
               }
            }
            if(_va_hero.hasOwnProperty("element"))
            {
               this._elementInfo = _va_hero["element"];
               for(_loc5_ in _elementInfo)
               {
                  if(Boolean(_elementInfo[_loc5_]) && Boolean(_elementInfo[_loc5_].hasOwnProperty("item_template_id")) && Boolean(_elementInfo[_loc5_].hasOwnProperty("item_id")))
                  {
                     _loc6_ = ItemFactory.creatItem(_elementInfo[_loc5_],false,false);
                     this.setElementAt(ElementItem(_loc6_),int(_loc5_));
                  }
               }
            }
            if(_va_hero.hasOwnProperty("talnet_skill_level"))
            {
               this._skillLevel = _va_hero["talnet_skill_level"];
            }
            if(_va_hero.hasOwnProperty("elveInfo"))
            {
               this._elveInfo = _va_hero["elveInfo"];
            }
         }
      }
      
      public function get goodWil_lv() : int
      {
         return this._goodWil_lv;
      }
      
      public function set goodWil_lv(param1:int) : void
      {
         this._goodWil_lv = param1;
      }
      
      public function get goodWil_exp() : int
      {
         return this._goodWil_exp;
      }
      
      public function set goodWil_exp(param1:int) : void
      {
         this._goodWil_exp = param1;
      }
      
      public function get imageDress() : int
      {
         return this._imageDress;
      }
      
      public function set imageDress(param1:int) : void
      {
         this._imageDress = param1;
      }
      
      public function get roleManlyLv() : int
      {
         return this._roleManlyLv;
      }
      
      public function set roleManlyLv(param1:int) : void
      {
         this._roleManlyLv = param1;
      }
   }
}

