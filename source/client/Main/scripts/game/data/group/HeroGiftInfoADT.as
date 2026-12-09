package game.data.group
{
   import game.data.MainData;
   import game.data.formation.FormationsOwnData;
   import game.data.manly.ManlyData;
   import game.data.pet.PetData;
   import game.data.pet.PetGroupData;
   import game.data.rideDecoration.RideDecorationData;
   import game.data.seaSoul.SeaSoulData;
   import game.data.tech.AffixType;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.manager.XmlManager;
   import mmo.Config;
   
   public class HeroGiftInfoADT
   {
      
      private var _valueOfAtt:Number;
      
      private var _valueOfAttDef:Number;
      
      private var _valueOfMgi:Number;
      
      private var _valueOfMgiDef:Number;
      
      private var _valueOfKill:Number;
      
      private var _valueOfKillDef:Number;
      
      private var _stringOfAtt:String;
      
      private var _stringOfAttDef:String;
      
      private var _stringOfMgi:String;
      
      private var _stringOfMgiDef:String;
      
      private var _stringOfKill:String;
      
      private var _stringOfKillDef:String;
      
      private var _htid:uint;
      
      private var _level:int;
      
      private var isRole:Boolean;
      
      private var _dressList:Array;
      
      private var _partnerDressList:Array;
      
      private var _treasureList:Array;
      
      private var _equipList:Array;
      
      private var _fruits:HeroDevilFruit;
      
      public var heroTransNum:int = 0;
      
      public var checkRole:Boolean = false;
      
      private const BASE:uint = 10000;
      
      private var _hid:int;
      
      private var _formationAddonUseable:Boolean;
      
      public function HeroGiftInfoADT()
      {
         super();
         this._dressList = [];
         this._partnerDressList = [];
         this._treasureList = [];
         this._equipList = [];
      }
      
      public function get htid() : uint
      {
         return this._htid;
      }
      
      public function ini(param1:uint, param2:uint, param3:Array = null, param4:Array = null, param5:HeroDevilFruit = null, param6:int = 0, param7:Boolean = true, param8:Array = null, param9:* = null) : void
      {
         this._htid = param1;
         this._hid = param6;
         this._level = param2;
         this._dressList = param3 ? param3 : [];
         this._partnerDressList = param9 ? param9 : [];
         this._treasureList = param4 ? param4 : [];
         this._equipList = param8 ? param8 : [];
         this._fruits = param5;
         this._formationAddonUseable = param7;
         this.refesh();
      }
      
      public function refesh() : void
      {
         var _loc10_:int = 0;
         var _loc18_:DevilFruit = null;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:Array = null;
         this.isRole = HeroDataUtil.isRoleHero(this._htid);
         var _loc1_:FormationsOwnData = MainData.getInstance().ownFormationsData;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         _loc2_ += this.getRidePetGift(AffixType.type35);
         _loc3_ += this.getRidePetGift(AffixType.type36);
         _loc4_ += this.getRidePetGift(AffixType.type37);
         _loc5_ += this.getRidePetGift(AffixType.type38);
         _loc6_ += this.getRidePetGift(AffixType.type39);
         _loc7_ += this.getRidePetGift(AffixType.type40);
         var _loc8_:RideDecorationData = MainData.getInstance().rideDecorationData;
         if(_loc8_.available)
         {
            _loc2_ += _loc8_.getIllusFight(AffixType.type35);
            _loc3_ += _loc8_.getIllusFight(AffixType.type36);
            _loc4_ += _loc8_.getIllusFight(AffixType.type37);
            _loc5_ += _loc8_.getIllusFight(AffixType.type38);
            _loc6_ += _loc8_.getIllusFight(AffixType.type39);
            _loc7_ += _loc8_.getIllusFight(AffixType.type40);
            _loc2_ += _loc8_.getEquipSmithFight(AffixType.type35);
            _loc3_ += _loc8_.getEquipSmithFight(AffixType.type36);
            _loc4_ += _loc8_.getEquipSmithFight(AffixType.type37);
            _loc5_ += _loc8_.getEquipSmithFight(AffixType.type38);
            _loc6_ += _loc8_.getEquipSmithFight(AffixType.type39);
            _loc7_ += _loc8_.getEquipSmithFight(AffixType.type40);
         }
         if(_loc1_.available && this._formationAddonUseable)
         {
            _loc2_ += _loc1_.getPropertyValueByID(AffixType.type35,this._hid);
            _loc3_ += _loc1_.getPropertyValueByID(AffixType.type36,this._hid);
            _loc4_ += _loc1_.getPropertyValueByID(AffixType.type37,this._hid);
            _loc5_ += _loc1_.getPropertyValueByID(AffixType.type38,this._hid);
            _loc6_ += _loc1_.getPropertyValueByID(AffixType.type39,this._hid);
            _loc7_ += _loc1_.getPropertyValueByID(AffixType.type40,this._hid);
         }
         var _loc9_:int = int(this._dressList.length);
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc2_ += FashionDress(this._dressList[_loc10_]).getAddValueByPropertyID(AffixType.type35);
            _loc3_ += FashionDress(this._dressList[_loc10_]).getAddValueByPropertyID(AffixType.type36);
            _loc4_ += FashionDress(this._dressList[_loc10_]).getAddValueByPropertyID(AffixType.type37);
            _loc5_ += FashionDress(this._dressList[_loc10_]).getAddValueByPropertyID(AffixType.type38);
            _loc6_ += FashionDress(this._dressList[_loc10_]).getAddValueByPropertyID(AffixType.type39);
            _loc7_ += FashionDress(this._dressList[_loc10_]).getAddValueByPropertyID(AffixType.type40);
            _loc10_++;
         }
         var _loc11_:int = int(this._partnerDressList.length);
         _loc10_ = 0;
         while(_loc10_ < _loc11_)
         {
            _loc2_ += PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type35);
            _loc3_ += PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type36);
            _loc4_ += PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type37);
            _loc5_ += PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type38);
            _loc6_ += PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type39);
            _loc7_ += PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type40);
            _loc10_++;
         }
         var _loc12_:int = int(this._treasureList.length);
         _loc10_ = 0;
         while(_loc10_ < _loc12_)
         {
            _loc2_ += TreasureItem(this._treasureList[_loc10_]).getSealAndWakeAddValue(AffixType.type35,this.htid);
            _loc3_ += TreasureItem(this._treasureList[_loc10_]).getSealAndWakeAddValue(AffixType.type36,this.htid);
            _loc4_ += TreasureItem(this._treasureList[_loc10_]).getSealAndWakeAddValue(AffixType.type37,this.htid);
            _loc5_ += TreasureItem(this._treasureList[_loc10_]).getSealAndWakeAddValue(AffixType.type38,this.htid);
            _loc6_ += TreasureItem(this._treasureList[_loc10_]).getSealAndWakeAddValue(AffixType.type39,this.htid);
            _loc7_ += TreasureItem(this._treasureList[_loc10_]).getSealAndWakeAddValue(AffixType.type40,this.htid);
            _loc10_++;
         }
         if(this._fruits)
         {
            _loc10_ = 0;
            while(_loc10_ < Config.DEVIL_MAX_NUM)
            {
               _loc18_ = this._fruits.getDevilFruitAt(_loc10_);
               if(_loc18_)
               {
                  _loc2_ += DevilFruit(_loc18_).getPropertyValueByPropertyID(AffixType.type35);
                  _loc3_ += DevilFruit(_loc18_).getPropertyValueByPropertyID(AffixType.type36);
                  _loc4_ += DevilFruit(_loc18_).getPropertyValueByPropertyID(AffixType.type37);
                  _loc5_ += DevilFruit(_loc18_).getPropertyValueByPropertyID(AffixType.type38);
                  _loc6_ += DevilFruit(_loc18_).getPropertyValueByPropertyID(AffixType.type39);
                  _loc7_ += DevilFruit(_loc18_).getPropertyValueByPropertyID(AffixType.type40);
               }
               _loc10_++;
            }
         }
         if(_loc12_ > 0)
         {
            _loc2_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type35);
            _loc3_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type36);
            _loc4_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type37);
            _loc5_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type38);
            _loc6_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type39);
            _loc7_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type40);
         }
         var _loc13_:int = int(this._equipList.length);
         if(_loc13_ > 0)
         {
            _loc2_ += HeroEquipmens.indexEquipSuitProperty(this._equipList,AffixType.type35);
            _loc3_ += HeroEquipmens.indexEquipSuitProperty(this._equipList,AffixType.type36);
            _loc4_ += HeroEquipmens.indexEquipSuitProperty(this._equipList,AffixType.type37);
            _loc5_ += HeroEquipmens.indexEquipSuitProperty(this._equipList,AffixType.type38);
            _loc6_ += HeroEquipmens.indexEquipSuitProperty(this._equipList,AffixType.type39);
            _loc7_ += HeroEquipmens.indexEquipSuitProperty(this._equipList,AffixType.type40);
         }
         var _loc14_:SeaSoulData = MainData.getInstance().seaSoulData;
         if(_loc14_.available && this.isRole)
         {
            _loc2_ += _loc14_.getGiftFightValue(AffixType.type35);
            _loc3_ += _loc14_.getGiftFightValue(AffixType.type36);
            _loc4_ += _loc14_.getGiftFightValue(AffixType.type37);
            _loc5_ += _loc14_.getGiftFightValue(AffixType.type38);
            _loc6_ += _loc14_.getGiftFightValue(AffixType.type39);
            _loc7_ += _loc14_.getGiftFightValue(AffixType.type40);
         }
         var _loc15_:PetGroupData = MainData.getInstance().petGroupData;
         var _loc16_:PetData = _loc15_.curPet;
         if(_loc15_.available && Boolean(_loc16_))
         {
            _loc2_ += _loc16_.getPetAddValueByPropertyID(AffixType.type35);
            _loc3_ += _loc16_.getPetAddValueByPropertyID(AffixType.type36);
            _loc4_ += _loc16_.getPetAddValueByPropertyID(AffixType.type37);
            _loc5_ += _loc16_.getPetAddValueByPropertyID(AffixType.type38);
            _loc6_ += _loc16_.getPetAddValueByPropertyID(AffixType.type39);
            _loc7_ += _loc16_.getPetAddValueByPropertyID(AffixType.type40);
         }
         var _loc17_:ManlyData = MainData.getInstance().manlyData;
         if(this.isRole && MainData.getInstance().groupData.available)
         {
            _loc2_ += _loc17_.manlyRoleProValue(AffixType.type35);
            _loc3_ += _loc17_.manlyRoleProValue(AffixType.type36);
            _loc4_ += _loc17_.manlyRoleProValue(AffixType.type37);
            _loc5_ += _loc17_.manlyRoleProValue(AffixType.type38);
            _loc6_ += _loc17_.manlyRoleProValue(AffixType.type39);
            _loc7_ += _loc17_.manlyRoleProValue(AffixType.type40);
         }
         if(this.isRole || this.checkRole)
         {
            _loc19_ = 0;
            if(this.checkRole)
            {
               if(Boolean(MainData.getInstance().groupData) && Boolean(MainData.getInstance().groupData.roleModle))
               {
                  _loc19_ = MainData.getInstance().groupData.roleModle.transfer_num;
               }
            }
            else
            {
               _loc19_ = this.heroTransNum;
            }
            _loc20_ = MainData.getInstance().astrolabeData.currentTrayId;
            if(Boolean(MainData.getInstance().astrolabeData.giftFac) && _loc20_ != 0)
            {
               _loc21_ = MainData.getInstance().astrolabeData.giftFac[_loc20_];
               this._valueOfAtt = (int(_loc21_[0]) + _loc2_) / this.BASE;
               this._valueOfAttDef = (int(_loc21_[1]) + _loc3_) / this.BASE;
               this._valueOfKill = (int(_loc21_[2]) + _loc4_) / this.BASE;
               this._valueOfKillDef = (int(_loc21_[3]) + _loc5_) / this.BASE;
               this._valueOfMgi = (int(_loc21_[4]) + _loc6_) / this.BASE;
               this._valueOfMgiDef = (int(_loc21_[5]) + _loc7_) / this.BASE;
            }
            else
            {
               this._valueOfAtt = (HeroDataUtil.indexTranforPhyAtt(_loc19_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyDmgRatioIcs(this._htid) + _loc2_) / this.BASE;
               this._valueOfAttDef = (HeroDataUtil.indexTranforPhyDef(_loc19_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyEptRatioIcs(this._htid) + _loc3_) / this.BASE;
               this._valueOfKill = (HeroDataUtil.indexTranforKilAtt(_loc19_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillDmgRatioIcs(this._htid) + _loc4_) / this.BASE;
               this._valueOfKillDef = (HeroDataUtil.indexTranforKilDef(_loc19_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillEptRatioIcs(this._htid) + _loc5_) / this.BASE;
               this._valueOfMgi = (HeroDataUtil.indexTranforMagAtt(_loc19_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcDmgRatioIcs(this._htid) + _loc6_) / this.BASE;
               this._valueOfMgiDef = (HeroDataUtil.indexTranforMagDef(_loc19_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcEptRatioIcs(this._htid) + _loc7_) / this.BASE;
            }
         }
         else
         {
            this._valueOfAtt = (HeroDataUtil.getHeroAttGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyDmgRatioIcs(this._htid) + _loc2_) / this.BASE;
            this._valueOfAttDef = (HeroDataUtil.getHeroAttDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyEptRatioIcs(this._htid) + _loc3_) / this.BASE;
            this._valueOfKill = (HeroDataUtil.getHeroKillGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillDmgRatioIcs(this._htid) + _loc4_) / this.BASE;
            this._valueOfKillDef = (HeroDataUtil.getHeroKillDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillEptRatioIcs(this._htid) + _loc5_) / this.BASE;
            this._valueOfMgi = (HeroDataUtil.getHeroMgiGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcDmgRatioIcs(this._htid) + _loc6_) / this.BASE;
            this._valueOfMgiDef = (HeroDataUtil.getHeroMgiDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcEptRatioIcs(this._htid) + _loc7_) / this.BASE;
         }
         this._stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfAtt);
         this._stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfAttDef);
         this._stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfKill);
         this._stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfKillDef);
         this._stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfMgi);
         this._stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfMgiDef);
      }
      
      private function getRidePetGift(param1:int) : Number
      {
         var _loc7_:Array = null;
         var _loc2_:int = MainData.getInstance().userData.rideId;
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:XML = XmlManager.mountsRidingHash[_loc2_];
         var _loc4_:Array = String(_loc3_.@property).split(",");
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = _loc4_[_loc6_].split("|");
            if(_loc7_[0] == param1)
            {
               return _loc7_[1];
            }
            _loc6_++;
         }
         return 0;
      }
      
      public function get valueOfAtt() : Number
      {
         return this._valueOfAtt;
      }
      
      public function get valueOfAttDef() : Number
      {
         return this._valueOfAttDef;
      }
      
      public function get valueOfMgi() : Number
      {
         return this._valueOfMgi;
      }
      
      public function get valueOfMgiDef() : Number
      {
         return this._valueOfMgiDef;
      }
      
      public function get valueOfKill() : Number
      {
         return this._valueOfKill;
      }
      
      public function get valueOfKillDef() : Number
      {
         return this._valueOfKillDef;
      }
      
      public function get stringOfAtt() : String
      {
         return this._stringOfAtt;
      }
      
      public function get stringOfAttDef() : String
      {
         return this._stringOfAttDef;
      }
      
      public function get stringOfMgi() : String
      {
         return this._stringOfMgi;
      }
      
      public function get stringOfMgiDef() : String
      {
         return this._stringOfMgiDef;
      }
      
      public function get stringOfKill() : String
      {
         return this._stringOfKill;
      }
      
      public function get stringOfKillDef() : String
      {
         return this._stringOfKillDef;
      }
      
      public function get level() : int
      {
         return this._level;
      }
   }
}

