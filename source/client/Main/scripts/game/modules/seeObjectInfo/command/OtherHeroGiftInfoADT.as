package game.modules.seeObjectInfo.command
{
   import game.data.MainData;
   import game.data.formation.FormationsOwnData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDevilFruit;
   import game.data.group.TreasureSuitProperty;
   import game.data.rideDecoration.RideDecorationData;
   import game.data.seaSoul.SeaSoulData;
   import game.data.tech.AffixType;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.manager.XmlManager;
   import game.modules.seeObjectInfo.otherData.OtherFormationData;
   import game.modules.seeObjectInfo.otherData.OtherMainData;
   import game.modules.seeObjectInfo.otherData.OtherManlyData;
   import game.modules.seeObjectInfo.otherData.OtherSeaSoulData;
   import mmo.Config;
   
   public class OtherHeroGiftInfoADT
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
      
      private var _hid:uint;
      
      private var _level:int;
      
      private var _talent_st_id:int;
      
      private var isRole:Boolean;
      
      private const BASE:uint = 10000;
      
      private var _transNum:int;
      
      private var _dressList:Array;
      
      private var _partnerDressList:Array;
      
      private var _treasureList:Array;
      
      private var _fruits:HeroDevilFruit;
      
      private var petTelnetObj:Object;
      
      public var checkRole:Boolean = false;
      
      public function OtherHeroGiftInfoADT()
      {
         super();
         this._dressList = [];
         this._partnerDressList = [];
      }
      
      public function get htid() : uint
      {
         return this._htid;
      }
      
      public function ini(param1:uint, param2:uint, param3:int, param4:Array = null, param5:Array = null, param6:HeroDevilFruit = null, param7:uint = 0, param8:* = null, param9:Object = null) : void
      {
         this._htid = param1;
         this._level = param2;
         this._transNum = param3;
         this._dressList = param4 ? param4 : [];
         this._partnerDressList = param8 ? param8 : [];
         this._treasureList = param5 ? param5 : [];
         this._fruits = param6;
         this._hid = param7;
         this.petTelnetObj = param9;
         this.refesh();
      }
      
      public function set talent_st_id(param1:int) : void
      {
         this._talent_st_id = param1;
         this.refesh();
      }
      
      public function refesh() : void
      {
         var itemOfAtt:Number;
         var itemOfAttDef:Number;
         var itemOfKill:Number;
         var itemOfKillDef:Number;
         var itemOfMgi:Number;
         var itemOfMgiDef:Number;
         var i:int = 0;
         var otherFormationData:OtherFormationData = null;
         var rideDecorationData:OtherDecorationData = null;
         var fruit:DevilFruit = null;
         var seaSoulData:OtherSeaSoulData = null;
         var manlyData:OtherManlyData = null;
         var starGiftXML:XML = null;
         this.isRole = HeroDataUtil.isRoleHero(this._htid);
         itemOfAtt = 0;
         itemOfAttDef = 0;
         itemOfKill = 0;
         itemOfKillDef = 0;
         itemOfMgi = 0;
         itemOfMgiDef = 0;
         i = 0;
         while(i < this._dressList.length)
         {
            itemOfAtt = FashionDress(this._dressList[i]).getAddValueByPropertyID(AffixType.type35);
            itemOfAttDef = FashionDress(this._dressList[i]).getAddValueByPropertyID(AffixType.type36);
            itemOfKill = FashionDress(this._dressList[i]).getAddValueByPropertyID(AffixType.type37);
            itemOfKillDef = FashionDress(this._dressList[i]).getAddValueByPropertyID(AffixType.type38);
            itemOfMgi = FashionDress(this._dressList[i]).getAddValueByPropertyID(AffixType.type39);
            itemOfMgiDef = FashionDress(this._dressList[i]).getAddValueByPropertyID(AffixType.type40);
            i++;
         }
         i = 0;
         while(i < this._partnerDressList.length)
         {
            itemOfAtt = PartnerDress(this._partnerDressList[i]).getAddValueByPropertyID(AffixType.type35);
            itemOfAttDef = PartnerDress(this._partnerDressList[i]).getAddValueByPropertyID(AffixType.type36);
            itemOfKill = PartnerDress(this._partnerDressList[i]).getAddValueByPropertyID(AffixType.type37);
            itemOfKillDef = PartnerDress(this._partnerDressList[i]).getAddValueByPropertyID(AffixType.type38);
            itemOfMgi = PartnerDress(this._partnerDressList[i]).getAddValueByPropertyID(AffixType.type39);
            itemOfMgiDef = PartnerDress(this._partnerDressList[i]).getAddValueByPropertyID(AffixType.type40);
            i++;
         }
         i = 0;
         while(i < this._treasureList.length)
         {
            itemOfAtt += TreasureItem(this._treasureList[i]).getSealAndWakeAddValue(AffixType.type35,this.htid);
            itemOfAttDef += TreasureItem(this._treasureList[i]).getSealAndWakeAddValue(AffixType.type36,this.htid);
            itemOfKill += TreasureItem(this._treasureList[i]).getSealAndWakeAddValue(AffixType.type37,this.htid);
            itemOfKillDef += TreasureItem(this._treasureList[i]).getSealAndWakeAddValue(AffixType.type38,this.htid);
            itemOfMgi += TreasureItem(this._treasureList[i]).getSealAndWakeAddValue(AffixType.type39,this.htid);
            itemOfMgiDef += TreasureItem(this._treasureList[i]).getSealAndWakeAddValue(AffixType.type40,this.htid);
            i++;
         }
         if(this._treasureList.length > 0)
         {
            itemOfAtt += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type35);
            itemOfAttDef += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type36);
            itemOfKill += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type37);
            itemOfKillDef += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type38);
            itemOfMgi += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type39);
            itemOfMgiDef += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type40);
         }
         if(OtherMainData.getInstance().otherFormationData)
         {
            otherFormationData = OtherMainData.getInstance().otherFormationData;
            itemOfAtt += otherFormationData.getPropertyValueByID(AffixType.type35,this._hid);
            itemOfAttDef += otherFormationData.getPropertyValueByID(AffixType.type36,this._hid);
            itemOfKill += otherFormationData.getPropertyValueByID(AffixType.type37,this._hid);
            itemOfKillDef += otherFormationData.getPropertyValueByID(AffixType.type38,this._hid);
            itemOfMgi += otherFormationData.getPropertyValueByID(AffixType.type39,this._hid);
            itemOfMgiDef += otherFormationData.getPropertyValueByID(AffixType.type40,this._hid);
         }
         if(OtherMainData.getInstance().otherDecorationData)
         {
            rideDecorationData = OtherMainData.getInstance().otherDecorationData;
            itemOfAtt += rideDecorationData.updateIllusFight(AffixType.type35);
            itemOfAttDef += rideDecorationData.updateIllusFight(AffixType.type36);
            itemOfKill += rideDecorationData.updateIllusFight(AffixType.type37);
            itemOfKillDef += rideDecorationData.updateIllusFight(AffixType.type38);
            itemOfMgi += rideDecorationData.updateIllusFight(AffixType.type39);
            itemOfMgiDef += rideDecorationData.updateIllusFight(AffixType.type40);
            itemOfAtt += rideDecorationData.updateAddDeftFighting(AffixType.type35);
            itemOfAttDef += rideDecorationData.updateAddDeftFighting(AffixType.type36);
            itemOfKill += rideDecorationData.updateAddDeftFighting(AffixType.type37);
            itemOfKillDef += rideDecorationData.updateAddDeftFighting(AffixType.type38);
            itemOfMgi += rideDecorationData.updateAddDeftFighting(AffixType.type39);
            itemOfMgiDef += rideDecorationData.updateAddDeftFighting(AffixType.type40);
         }
         if(this._fruits)
         {
            i = 0;
            while(i < Config.DEVIL_MAX_NUM)
            {
               fruit = this._fruits.getDevilFruitAt(i);
               if(fruit)
               {
                  itemOfAtt += DevilFruit(fruit).getPropertyValueByPropertyID(AffixType.type35);
                  itemOfAttDef += DevilFruit(fruit).getPropertyValueByPropertyID(AffixType.type36);
                  itemOfKill += DevilFruit(fruit).getPropertyValueByPropertyID(AffixType.type37);
                  itemOfKillDef += DevilFruit(fruit).getPropertyValueByPropertyID(AffixType.type38);
                  itemOfMgi += DevilFruit(fruit).getPropertyValueByPropertyID(AffixType.type39);
                  itemOfMgiDef += DevilFruit(fruit).getPropertyValueByPropertyID(AffixType.type40);
               }
               i++;
            }
         }
         if(Boolean(OtherMainData.getInstance().otherSeaSoulData) && this.isRole)
         {
            seaSoulData = OtherMainData.getInstance().otherSeaSoulData;
            itemOfAtt += seaSoulData.getGiftFightValue(AffixType.type35);
            itemOfAttDef += seaSoulData.getGiftFightValue(AffixType.type36);
            itemOfKill += seaSoulData.getGiftFightValue(AffixType.type37);
            itemOfKillDef += seaSoulData.getGiftFightValue(AffixType.type38);
            itemOfMgi += seaSoulData.getGiftFightValue(AffixType.type39);
            itemOfMgiDef += seaSoulData.getGiftFightValue(AffixType.type40);
         }
         if(this.isRole && Boolean(OtherMainData.getInstance().otherManlyData))
         {
            manlyData = OtherMainData.getInstance().otherManlyData;
            itemOfAtt += manlyData.manlyRoleProValue(AffixType.type35);
            itemOfAttDef += manlyData.manlyRoleProValue(AffixType.type36);
            itemOfKill += manlyData.manlyRoleProValue(AffixType.type37);
            itemOfKillDef += manlyData.manlyRoleProValue(AffixType.type38);
            itemOfMgi += manlyData.manlyRoleProValue(AffixType.type39);
            itemOfMgiDef += manlyData.manlyRoleProValue(AffixType.type40);
         }
         if(this.petTelnetObj != null)
         {
            itemOfAtt += int(this.petTelnetObj.phyFDmgRatio);
            itemOfAttDef += int(this.petTelnetObj.phyFEptRatio);
            itemOfKill += int(this.petTelnetObj.killFDmgRatio);
            itemOfKillDef += int(this.petTelnetObj.killFEptRatio);
            itemOfMgi += int(this.petTelnetObj.mgcFDmgRatio);
            itemOfMgiDef += int(this.petTelnetObj.mgcFEptRatio);
         }
         if(this.isRole)
         {
            if(this._talent_st_id != 0)
            {
               starGiftXML = XmlManager.stargift.children().(@giftID == _talent_st_id)[0];
               this._valueOfAtt = (Number(starGiftXML.@phyattFac) + itemOfAtt) / this.BASE;
               this._valueOfAttDef = (Number(starGiftXML.@phydefFac) + itemOfAttDef) / this.BASE;
               this._valueOfKill = (Number(starGiftXML.@ultattFac) + itemOfKill) / this.BASE;
               this._valueOfKillDef = (Number(starGiftXML.@ultdefFac) + itemOfKillDef) / this.BASE;
               this._valueOfMgi = (Number(starGiftXML.@magattFac) + itemOfMgi) / this.BASE;
               this._valueOfMgiDef = (Number(starGiftXML.@magdefFac) + itemOfMgiDef) / this.BASE;
            }
            else
            {
               this._valueOfAtt = (HeroDataUtil.indexTranforPhyAtt(this._transNum,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyDmgRatioIcs(this._htid) + itemOfAtt) / this.BASE;
               this._valueOfAttDef = (HeroDataUtil.indexTranforPhyDef(this._transNum,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyEptRatioIcs(this._htid) + itemOfAttDef) / this.BASE;
               this._valueOfKill = (HeroDataUtil.indexTranforKilAtt(this._transNum,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillDmgRatioIcs(this._htid) + itemOfKill) / this.BASE;
               this._valueOfKillDef = (HeroDataUtil.indexTranforKilDef(this._transNum,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillEptRatioIcs(this._htid) + itemOfKillDef) / this.BASE;
               this._valueOfMgi = (HeroDataUtil.indexTranforMagAtt(this._transNum,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcDmgRatioIcs(this._htid) + itemOfMgi) / this.BASE;
               this._valueOfMgiDef = (HeroDataUtil.indexTranforMagDef(this._transNum,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcEptRatioIcs(this._htid) + itemOfMgiDef) / this.BASE;
            }
         }
         else
         {
            this._valueOfAtt = (HeroDataUtil.getHeroAttGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyDmgRatioIcs(this._htid) + itemOfAtt) / this.BASE;
            this._valueOfAttDef = (HeroDataUtil.getHeroAttDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyEptRatioIcs(this._htid) + itemOfAttDef) / this.BASE;
            this._valueOfKill = (HeroDataUtil.getHeroKillGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillDmgRatioIcs(this._htid) + itemOfKill) / this.BASE;
            this._valueOfKillDef = (HeroDataUtil.getHeroKillDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillEptRatioIcs(this._htid) + itemOfKillDef) / this.BASE;
            this._valueOfMgi = (HeroDataUtil.getHeroMgiGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcDmgRatioIcs(this._htid) + itemOfMgi) / this.BASE;
            this._valueOfMgiDef = (HeroDataUtil.getHeroMgiDefGiftValue(this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcEptRatioIcs(this._htid) + itemOfMgiDef) / this.BASE;
         }
         this._stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfAtt);
         this._stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfAttDef);
         this._stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfKill);
         this._stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfKillDef);
         this._stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfMgi);
         this._stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfMgiDef);
      }
      
      public function setValue(param1:Object) : void
      {
         this._valueOfAtt = param1.phyFDmgRatio / this.BASE;
         this._valueOfAttDef = param1.phyFEptRatio / this.BASE;
         this._valueOfKill = param1.killFDmgRatio / this.BASE;
         this._valueOfKillDef = param1.killFEptRatio / this.BASE;
         this._valueOfMgi = param1.mgcFDmgRatio / this.BASE;
         this._valueOfMgiDef = param1.mgcFEptRatio / this.BASE;
         this._stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfAtt);
         this._stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfAttDef);
         this._stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfKill);
         this._stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfKillDef);
         this._stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfMgi);
         this._stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfMgiDef);
      }
      
      public function setWatchValueMyHero() : void
      {
         var _loc10_:int = 0;
         var _loc13_:DevilFruit = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Array = null;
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
         if(_loc1_.available)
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
         _loc10_ = 0;
         while(_loc10_ < this._partnerDressList.length)
         {
            _loc2_ = PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type35);
            _loc3_ = PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type36);
            _loc4_ = PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type37);
            _loc5_ = PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type38);
            _loc6_ = PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type39);
            _loc7_ = PartnerDress(this._partnerDressList[_loc10_]).getAddValueByPropertyID(AffixType.type40);
            _loc10_++;
         }
         var _loc11_:int = int(this._treasureList.length);
         _loc10_ = 0;
         while(_loc10_ < _loc11_)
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
               _loc13_ = this._fruits.getDevilFruitAt(_loc10_);
               if(_loc13_)
               {
                  _loc2_ += DevilFruit(_loc13_).getPropertyValueByPropertyID(AffixType.type35);
                  _loc3_ += DevilFruit(_loc13_).getPropertyValueByPropertyID(AffixType.type36);
                  _loc4_ += DevilFruit(_loc13_).getPropertyValueByPropertyID(AffixType.type37);
                  _loc5_ += DevilFruit(_loc13_).getPropertyValueByPropertyID(AffixType.type38);
                  _loc6_ += DevilFruit(_loc13_).getPropertyValueByPropertyID(AffixType.type39);
                  _loc7_ += DevilFruit(_loc13_).getPropertyValueByPropertyID(AffixType.type40);
               }
               _loc10_++;
            }
         }
         if(_loc11_ > 0)
         {
            _loc2_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type35);
            _loc3_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type36);
            _loc4_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type37);
            _loc5_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type38);
            _loc6_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type39);
            _loc7_ += TreasureSuitProperty.indexTreausrSuitProperty(this._treasureList,AffixType.type40);
         }
         var _loc12_:SeaSoulData = MainData.getInstance().seaSoulData;
         if(_loc12_.available && this.isRole)
         {
            _loc2_ += _loc12_.getGiftFightValue(AffixType.type35);
            _loc3_ += _loc12_.getGiftFightValue(AffixType.type36);
            _loc4_ += _loc12_.getGiftFightValue(AffixType.type37);
            _loc5_ += _loc12_.getGiftFightValue(AffixType.type38);
            _loc6_ += _loc12_.getGiftFightValue(AffixType.type39);
            _loc7_ += _loc12_.getGiftFightValue(AffixType.type40);
         }
         if(this.isRole || this.checkRole)
         {
            _loc14_ = 0;
            if(this.checkRole)
            {
               if(Boolean(MainData.getInstance().groupData) && Boolean(MainData.getInstance().groupData.roleModle))
               {
                  _loc14_ = MainData.getInstance().groupData.roleModle.transfer_num;
               }
            }
            _loc15_ = MainData.getInstance().astrolabeData.currentTrayId;
            if(Boolean(MainData.getInstance().astrolabeData.giftFac) && _loc15_ != 0)
            {
               _loc16_ = MainData.getInstance().astrolabeData.giftFac[_loc15_];
               this._valueOfAtt = (int(_loc16_[0]) + _loc2_) / this.BASE;
               this._valueOfAttDef = (int(_loc16_[1]) + _loc3_) / this.BASE;
               this._valueOfKill = (int(_loc16_[2]) + _loc4_) / this.BASE;
               this._valueOfKillDef = (int(_loc16_[3]) + _loc5_) / this.BASE;
               this._valueOfMgi = (int(_loc16_[4]) + _loc6_) / this.BASE;
               this._valueOfMgiDef = (int(_loc16_[5]) + _loc7_) / this.BASE;
            }
            else
            {
               this._valueOfAtt = (HeroDataUtil.indexTranforPhyAtt(_loc14_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyDmgRatioIcs(this._htid) + _loc2_) / this.BASE;
               this._valueOfAttDef = (HeroDataUtil.indexTranforPhyDef(_loc14_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfPhyEptRatioIcs(this._htid) + _loc3_) / this.BASE;
               this._valueOfKill = (HeroDataUtil.indexTranforKilAtt(_loc14_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillDmgRatioIcs(this._htid) + _loc4_) / this.BASE;
               this._valueOfKillDef = (HeroDataUtil.indexTranforKilDef(_loc14_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfKillEptRatioIcs(this._htid) + _loc5_) / this.BASE;
               this._valueOfMgi = (HeroDataUtil.indexTranforMagAtt(_loc14_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcDmgRatioIcs(this._htid) + _loc6_) / this.BASE;
               this._valueOfMgiDef = (HeroDataUtil.indexTranforMagDef(_loc14_,this._htid) + this._level * HeroDataUtil.getGiftPropertyOfMgcEptRatioIcs(this._htid) + _loc7_) / this.BASE;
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
      
      public function setGiftProperty(param1:Object, param2:int, param3:int) : void
      {
         var xml:XML = null;
         var value:int = 0;
         var obj:Object = param1;
         var formation:int = param2;
         var lv:int = param3;
         xml = XmlManager.getXml("formation").children().(@id == formation)[0];
         this._valueOfAtt = obj.phyFDmgRatio / this.BASE;
         this._valueOfAttDef = obj.phyFEptRatio / this.BASE;
         this._valueOfKill = obj.killFDmgRatio / this.BASE;
         this._valueOfKillDef = obj.killFEptRatio / this.BASE;
         this._valueOfMgi = obj.mgcFDmgRatio / this.BASE;
         this._valueOfMgiDef = obj.mgcFEptRatio / this.BASE;
         if(xml)
         {
            value = int(xml.@propertyBaseValue) + lv * int(xml.@increaseValue);
            switch(int(xml.@propertyID))
            {
               case 35:
                  this._valueOfAtt = (obj.phyFDmgRatio - value) / this.BASE;
                  break;
               case 36:
                  this._valueOfAttDef = (obj.phyFEptRatio - value) / this.BASE;
                  break;
               case 37:
                  this._valueOfKill = (obj.killFDmgRatio - value) / this.BASE;
                  break;
               case 38:
                  this._valueOfKillDef = (obj.killFEptRatio - value) / this.BASE;
                  break;
               case 39:
                  this._valueOfMgi = (obj.mgcFDmgRatio - value) / this.BASE;
                  break;
               case 40:
                  this._valueOfMgiDef = (obj.mgcFEptRatio - value) / this.BASE;
            }
         }
         this._stringOfAtt = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfAtt);
         this._stringOfAttDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfAttDef);
         this._stringOfKill = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfKill);
         this._stringOfKillDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfKillDef);
         this._stringOfMgi = HeroDataUtil.getHeroAttGiftLevelString(this._valueOfMgi);
         this._stringOfMgiDef = HeroDataUtil.getHeroDefGiftLevelString(this._valueOfMgiDef);
      }
   }
}

