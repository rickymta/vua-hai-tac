package game.data.group
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.data.tech.AffixType;
   import game.data.user.UserAstrolabeData;
   import game.items.*;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroNatureSkillData;
   
   public class HeroPropertyCalculator
   {
      
      public static const STRENGTH:String = "strength";
      
      public static const AGILE:String = "agile";
      
      public static const INTELLIGENCE:String = "intelligence";
      
      public static const PHYSICALATTACK:String = "physicalAttack";
      
      public static const PHYSICALDEFEND:String = "physicalDefend";
      
      public static const KILLATTACK:String = "killAttack";
      
      public static const KILLDEFEND:String = "killDefend";
      
      public static const MAGICATTACK:String = "magicAttack";
      
      public static const MAGICDEFEND:String = "magicDefend";
      
      public static const WIND_ATTACK:String = "windAttack";
      
      public static const FIRE_ATTACK:String = "fireAttack";
      
      public static const THUNDER_ATTACK:String = "thunderAttack";
      
      public static const WATER_ATTACK:String = "waterAttack";
      
      public static const WIND_DEFEND:String = "windDefend";
      
      public static const FIRE_DEFEND:String = "fireDefend";
      
      public static const THUNDER_DEFEND:String = "thunderDefend";
      
      public static const WATER_DEFEND:String = "waterDefend";
      
      public var uid:uint;
      
      public var tid:uint;
      
      public var transforNum:int;
      
      public var heroData:HeroData;
      
      public var caculatePetAndTec:Boolean = true;
      
      protected var _goodWillProperties:Object = new Object();
      
      private var heroNatureSkillData:HeroNatureSkillData;
      
      private var heroNatureSkillSaveHeroHtid:int;
      
      public function HeroPropertyCalculator()
      {
         super();
      }
      
      public function getStgRebirth(param1:uint) : int
      {
         var _loc2_:XML = HeroDataUtil.getElementPropertyById(param1);
         if(_loc2_)
         {
            return int(_loc2_.@stgRebirth);
         }
         return 0;
      }
      
      public function getAglRebirth(param1:uint) : int
      {
         var _loc2_:XML = HeroDataUtil.getElementPropertyById(param1);
         if(_loc2_)
         {
            return int(_loc2_.@aglRebirth);
         }
         return 0;
      }
      
      public function getItgRebirth(param1:uint) : int
      {
         var _loc2_:XML = HeroDataUtil.getElementPropertyById(param1);
         if(_loc2_)
         {
            return int(_loc2_.@itgRebirth);
         }
         return 0;
      }
      
      public function getName() : String
      {
         var _loc1_:Object = this.indexXMLDataByHeroId(HeroDetailPropertyTagName.name);
         return _loc1_.toString();
      }
      
      public function getBaseStrength() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc2_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.strength));
         }
         else
         {
            _loc2_ = int(this.indexRoleHeroBaseStrength(this.transforNum));
         }
         return Math.floor(_loc2_ / 100);
      }
      
      public function getStrength(param1:int, param2:int, param3:int = 0) : Number
      {
         var _loc9_:Number = NaN;
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc5_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.strength));
         }
         else
         {
            _loc5_ = int(this.indexRoleHeroBaseStrength(this.transforNum + param3));
         }
         var _loc6_:Number = this.getEquipmentAdditionValue(HeroDetailPropertyTagName.strength);
         var _loc7_:int = this.getTreasureAdditionValue(HeroDetailPropertyTagName.strength,AffixType.type3);
         var _loc8_:Number = param1 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.stgIcs));
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc9_ = param2 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.stgRebirth));
         }
         else
         {
            _loc9_ = (this.transforNum + param3) * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.stgRebirth));
         }
         var _loc10_:int = this.indexElementAddtionValue(AffixType.type3);
         var _loc11_:int = this.indexFriutProperty(AffixType.type3);
         var _loc12_:int = this.indexTitleProperty(AffixType.type3);
         var _loc13_:int = this.indexFormationsProperty(AffixType.type3);
         var _loc14_:int = this.indexFashionRoomProperty(AffixType.type3);
         var _loc15_:int = this.indexPetDrawingProperty(AffixType.type3);
         var _loc16_:int = this.indexSpiritBookProperty(AffixType.type3);
         var _loc17_:int = this.indexSpiritPetProperty(AffixType.type3);
         var _loc18_:int = this.indexSpiritPetSkillProperty(AffixType.type3);
         var _loc19_:int = this.indexDeputPetCollection(AffixType.type3);
         var _loc20_:int = this.indexRidePetProperty(AffixType.type3);
         var _loc21_:int = this.indexAstrolabeProperty(AffixType.type3) * 100;
         var _loc22_:int = this.indexFashionDressProperty(AffixType.type3);
         var _loc23_:int = this.indexPartnerDressPropety(AffixType.type3);
         var _loc24_:int = this.indexTreausrSuitProperty(AffixType.type3);
         var _loc25_:int = this.indexEquipSuitProperty(AffixType.type3);
         var _loc26_:Number = this.indexPalaceProperty(AffixType.type3);
         var _loc27_:Number = this.indexDecotationCollection(AffixType.type3);
         var _loc28_:Number = this.indexDecotationSmith(AffixType.type3);
         var _loc29_:Number = this.indexRoleManly(AffixType.type3);
         var _loc30_:Number = this.indexHeroNatureSkillProperValue(AffixType.type3);
         _loc4_ = (_loc5_ + _loc6_ + _loc8_ + _loc9_ + _loc11_ + _loc21_ + _loc12_ + _loc22_ + _loc23_ + _loc7_ + _loc13_ + _loc14_ + _loc15_ + _loc16_ + _loc17_ + _loc18_ + _loc24_ + _loc20_ + _loc26_ + _loc19_ + _loc27_ + _loc28_ + _loc29_ + _loc10_ + _loc30_) / 100;
         var _loc31_:Number = 10000;
         _loc31_ = _loc31_ + this.getEquipmentEnhancePercent(HeroDetailPropertyTagName.strength);
         _loc31_ = _loc31_ + this.indexElementAddtionValue(AffixType.type43);
         _loc31_ = _loc31_ + this.indexFriutProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexTitleProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexFormationsProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexFashionRoomProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexPetDrawingProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexSpiritBookProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexSpiritPetProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexSpiritPetSkillProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexDeputPetCollection(AffixType.type43);
         _loc31_ = _loc31_ + this.indexRidePetProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.getTreasureAdditionValue(HeroDetailPropertyTagName.strength,AffixType.type43);
         _loc31_ = _loc31_ + this.indexAstrolabeProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexTreausrSuitProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexPartnerDressPropety(AffixType.type43);
         _loc31_ = _loc31_ + this.indexEquipSuitProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexPalaceProperty(AffixType.type43);
         _loc31_ = _loc31_ + this.indexDecotationCollection(AffixType.type43);
         _loc31_ = _loc31_ + this.indexDecotationSmith(AffixType.type43);
         _loc31_ = _loc31_ + this.indexRoleManly(AffixType.type43);
         _loc31_ = _loc31_ + this.indexHeroNatureSkillProperValue(AffixType.type43);
         _loc31_ = _loc31_ / 10000;
         return _loc4_ * _loc31_;
      }
      
      public function getIntelligence(param1:int, param2:int, param3:int = 0) : Number
      {
         var _loc9_:Number = NaN;
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc5_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.intelligence));
         }
         else
         {
            _loc5_ = int(this.indexRoleHeroBaseIntelligence(this.transforNum + param3));
         }
         var _loc6_:Number = this.getEquipmentAdditionValue(HeroDetailPropertyTagName.intelligence);
         var _loc7_:int = this.getTreasureAdditionValue(HeroDetailPropertyTagName.intelligence,AffixType.type5);
         var _loc8_:int = param1 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.itgIcs));
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc9_ = param2 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.itgRebirth));
         }
         else
         {
            _loc9_ = (this.transforNum + param3) * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.itgRebirth));
         }
         var _loc10_:int = this.indexElementAddtionValue(AffixType.type5);
         var _loc11_:int = this.indexFriutProperty(AffixType.type5);
         var _loc12_:int = this.indexTitleProperty(AffixType.type5);
         var _loc13_:int = this.indexFormationsProperty(AffixType.type5);
         var _loc14_:int = this.indexFashionRoomProperty(AffixType.type5);
         var _loc15_:int = this.indexPetDrawingProperty(AffixType.type5);
         var _loc16_:int = this.indexSpiritBookProperty(AffixType.type5);
         var _loc17_:int = this.indexSpiritPetProperty(AffixType.type5);
         var _loc18_:int = this.indexSpiritPetSkillProperty(AffixType.type5);
         var _loc19_:int = this.indexDeputPetCollection(AffixType.type5);
         var _loc20_:Number = this.indexRidePetProperty(AffixType.type5);
         var _loc21_:int = this.indexAstrolabeProperty(AffixType.type5) * 100;
         var _loc22_:int = this.indexFashionDressProperty(AffixType.type5);
         var _loc23_:int = this.indexPartnerDressPropety(AffixType.type5);
         var _loc24_:int = this.indexTreausrSuitProperty(AffixType.type5);
         var _loc25_:int = this.indexEquipSuitProperty(AffixType.type5);
         var _loc26_:Number = this.indexPalaceProperty(AffixType.type5);
         var _loc27_:Number = this.indexDecotationCollection(AffixType.type5);
         var _loc28_:Number = this.indexDecotationSmith(AffixType.type5);
         var _loc29_:Number = this.indexRoleManly(AffixType.type5);
         var _loc30_:Number = this.indexHeroNatureSkillProperValue(AffixType.type5);
         _loc4_ = (_loc5_ + _loc6_ + _loc8_ + _loc9_ + _loc11_ + _loc21_ + _loc12_ + _loc22_ + _loc23_ + _loc7_ + _loc13_ + _loc14_ + _loc15_ + _loc16_ + _loc17_ + _loc18_ + _loc24_ + _loc25_ + _loc20_ + _loc26_ + _loc19_ + _loc27_ + _loc28_ + _loc29_ + _loc10_ + _loc30_) / 100;
         var _loc31_:Number = 10000;
         _loc31_ = _loc31_ + this.getEquipmentEnhancePercent(HeroDetailPropertyTagName.intelligence);
         _loc31_ = _loc31_ + this.indexElementAddtionValue(AffixType.type45);
         _loc31_ = _loc31_ + this.indexFriutProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexTitleProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexFormationsProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexFashionRoomProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexPetDrawingProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexSpiritBookProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexSpiritPetProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexSpiritPetSkillProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexDeputPetCollection(AffixType.type45);
         _loc31_ = _loc31_ + this.indexRidePetProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.getTreasureAdditionValue(HeroDetailPropertyTagName.intelligence,AffixType.type45);
         _loc31_ = _loc31_ + this.indexAstrolabeProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexTreausrSuitProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexPartnerDressPropety(AffixType.type45);
         _loc31_ = _loc31_ + this.indexEquipSuitProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexPalaceProperty(AffixType.type45);
         _loc31_ = _loc31_ + this.indexDecotationCollection(AffixType.type45);
         _loc31_ = _loc31_ + this.indexDecotationSmith(AffixType.type45);
         _loc31_ = _loc31_ + this.indexRoleManly(AffixType.type45);
         _loc31_ = _loc31_ + this.indexHeroNatureSkillProperValue(AffixType.type45);
         _loc31_ = _loc31_ / 10000;
         return _loc4_ * _loc31_;
      }
      
      public function getBaseIntelligence() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc2_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.intelligence));
         }
         else
         {
            _loc2_ = int(this.indexRoleHeroBaseIntelligence(this.transforNum));
         }
         return Math.floor(_loc2_ / 100);
      }
      
      public function getAgile(param1:int, param2:int, param3:int = 0) : Number
      {
         var _loc9_:int = 0;
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc5_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.agile));
         }
         else
         {
            _loc5_ = int(this.indexRoleHeroBaseAgile(this.transforNum + param3));
         }
         var _loc6_:Number = this.getEquipmentAdditionValue(HeroDetailPropertyTagName.agile);
         var _loc7_:int = this.getTreasureAdditionValue(HeroDetailPropertyTagName.agile,AffixType.type4);
         var _loc8_:int = param1 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.aglIcs));
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc9_ = param2 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.aglRebirth));
         }
         else
         {
            _loc9_ = (this.transforNum + param3) * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.aglRebirth));
         }
         var _loc10_:int = this.indexElementAddtionValue(AffixType.type4);
         var _loc11_:int = this.indexFriutProperty(AffixType.type4);
         var _loc12_:int = this.indexTitleProperty(AffixType.type4);
         var _loc13_:int = this.indexFormationsProperty(AffixType.type4);
         var _loc14_:int = this.indexFashionRoomProperty(AffixType.type4);
         var _loc15_:int = this.indexPetDrawingProperty(AffixType.type4);
         var _loc16_:int = this.indexSpiritBookProperty(AffixType.type4);
         var _loc17_:int = this.indexSpiritPetProperty(AffixType.type4);
         var _loc18_:int = this.indexSpiritPetSkillProperty(AffixType.type4);
         var _loc19_:int = this.indexDeputPetCollection(AffixType.type4);
         var _loc20_:Number = this.indexRidePetProperty(AffixType.type4);
         var _loc21_:int = this.indexAstrolabeProperty(AffixType.type4) * 100;
         var _loc22_:int = this.indexFashionDressProperty(AffixType.type4);
         var _loc23_:int = this.indexPartnerDressPropety(AffixType.type4);
         var _loc24_:int = this.indexTreausrSuitProperty(AffixType.type4);
         var _loc25_:int = this.indexEquipSuitProperty(AffixType.type4);
         var _loc26_:Number = this.indexPalaceProperty(AffixType.type4);
         var _loc27_:Number = this.indexDecotationCollection(AffixType.type4);
         var _loc28_:Number = this.indexDecotationSmith(AffixType.type4);
         var _loc29_:Number = this.indexRoleManly(AffixType.type4);
         var _loc30_:Number = this.indexHeroNatureSkillProperValue(AffixType.type4);
         _loc4_ = (_loc5_ + _loc6_ + _loc8_ + _loc9_ + _loc11_ + _loc21_ + _loc12_ + _loc22_ + _loc23_ + _loc7_ + _loc13_ + _loc14_ + _loc15_ + _loc16_ + _loc17_ + _loc18_ + _loc24_ + _loc25_ + _loc20_ + _loc26_ + _loc19_ + _loc27_ + _loc28_ + _loc29_ + _loc10_ + _loc30_) / 100;
         var _loc31_:Number = 10000;
         _loc31_ = _loc31_ + this.getEquipmentEnhancePercent(HeroDetailPropertyTagName.agile);
         _loc31_ = _loc31_ + this.indexElementAddtionValue(AffixType.type44);
         _loc31_ = _loc31_ + this.indexFriutProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexTitleProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexFormationsProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexFashionRoomProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexPetDrawingProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexSpiritBookProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexSpiritPetProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexSpiritPetSkillProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexDeputPetCollection(AffixType.type44);
         _loc31_ = _loc31_ + this.indexRidePetProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.getTreasureAdditionValue(HeroDetailPropertyTagName.agile,AffixType.type44);
         _loc31_ = _loc31_ + this.indexAstrolabeProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexTreausrSuitProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexPartnerDressPropety(AffixType.type44);
         _loc31_ = _loc31_ + this.indexEquipSuitProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexPalaceProperty(AffixType.type44);
         _loc31_ = _loc31_ + this.indexDecotationCollection(AffixType.type44);
         _loc31_ = _loc31_ + this.indexDecotationSmith(AffixType.type44);
         _loc31_ = _loc31_ + this.indexRoleManly(AffixType.type44);
         _loc31_ = _loc31_ + this.indexHeroNatureSkillProperValue(AffixType.type44);
         _loc31_ = _loc31_ / 10000;
         return _loc4_ * _loc31_;
      }
      
      public function getBaseAgile() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            _loc2_ = int(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.agile));
         }
         else
         {
            _loc2_ = int(this.indexRoleHeroBaseAgile(this.transforNum));
         }
         return Math.floor(_loc2_ / 100);
      }
      
      public function getDamageTypePropertyValue(param1:int, param2:int, param3:String, param4:Number = 0) : int
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:String = null;
         var _loc11_:uint = 0;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc16_:uint = 0;
         var _loc17_:uint = 0;
         var _loc18_:String = null;
         var _loc19_:String = null;
         var _loc20_:uint = 0;
         var _loc21_:uint = 0;
         switch(param3)
         {
            case PHYSICALATTACK:
               _loc5_ = HeroDetailPropertyTagName.stgPhyAtkRatio;
               _loc6_ = HeroDetailPropertyTagName.phyAttack;
               _loc7_ = HeroDetailPropertyTagName.phyAtkIcs;
               _loc8_ = 6;
               _loc9_ = 6;
               _loc10_ = HeroDetailPropertyTagName.phyAttack;
               _loc11_ = 6;
               _loc12_ = 6;
               _loc13_ = 6;
               _loc14_ = HeroDetailPropertyTagName.phyAtkRatio;
               _loc15_ = HeroDetailPropertyTagName.phyAtkRatioIcs;
               _loc16_ = 25;
               _loc17_ = 25;
               _loc18_ = HeroDetailPropertyTagName.phyAttack;
               _loc20_ = 25;
               _loc21_ = 25;
               break;
            case PHYSICALDEFEND:
               _loc5_ = HeroDetailPropertyTagName.stgPhyDfsRatio;
               _loc6_ = HeroDetailPropertyTagName.phyDefend;
               _loc7_ = HeroDetailPropertyTagName.phyDfsIcs;
               _loc8_ = 9;
               _loc9_ = 9;
               _loc10_ = HeroDetailPropertyTagName.phyDefend;
               _loc11_ = 9;
               _loc12_ = 9;
               _loc13_ = 9;
               _loc14_ = HeroDetailPropertyTagName.phyDfsRatio;
               _loc15_ = HeroDetailPropertyTagName.phyDfsRatioIcs;
               _loc16_ = 26;
               _loc17_ = 26;
               _loc18_ = HeroDetailPropertyTagName.phyDefend;
               _loc20_ = 26;
               _loc21_ = 26;
               break;
            case KILLATTACK:
               _loc5_ = HeroDetailPropertyTagName.aglKillAtkRatio;
               _loc6_ = HeroDetailPropertyTagName.killAttack;
               _loc7_ = HeroDetailPropertyTagName.killAtkIcs;
               _loc8_ = 7;
               _loc9_ = 7;
               _loc10_ = HeroDetailPropertyTagName.killAttack;
               _loc11_ = 7;
               _loc12_ = 7;
               _loc13_ = 7;
               _loc14_ = HeroDetailPropertyTagName.killAtkRatio;
               _loc15_ = HeroDetailPropertyTagName.killAtkRatioIcs;
               _loc16_ = 27;
               _loc17_ = 27;
               _loc18_ = HeroDetailPropertyTagName.killAttack;
               _loc20_ = 27;
               _loc21_ = 27;
               break;
            case KILLDEFEND:
               _loc5_ = HeroDetailPropertyTagName.aglKillDfsRatio;
               _loc6_ = HeroDetailPropertyTagName.killDefend;
               _loc7_ = HeroDetailPropertyTagName.killDfsIcs;
               _loc8_ = 10;
               _loc9_ = 10;
               _loc10_ = HeroDetailPropertyTagName.killDefend;
               _loc11_ = 10;
               _loc12_ = 10;
               _loc13_ = 10;
               _loc14_ = HeroDetailPropertyTagName.killDfsRatio;
               _loc15_ = HeroDetailPropertyTagName.killDfsRatioIcs;
               _loc16_ = 28;
               _loc17_ = 28;
               _loc18_ = HeroDetailPropertyTagName.killDefend;
               _loc20_ = 28;
               _loc21_ = 28;
               break;
            case MAGICATTACK:
               _loc5_ = HeroDetailPropertyTagName.itgMgcAtkRatio;
               _loc6_ = HeroDetailPropertyTagName.mgcAttack;
               _loc7_ = HeroDetailPropertyTagName.mgcAtkIcs;
               _loc8_ = 8;
               _loc9_ = 8;
               _loc10_ = HeroDetailPropertyTagName.mgcAttack;
               _loc11_ = 8;
               _loc12_ = 8;
               _loc13_ = 8;
               _loc14_ = HeroDetailPropertyTagName.mgcAtkRatio;
               _loc15_ = HeroDetailPropertyTagName.mgcAtkRatioIcs;
               _loc16_ = 29;
               _loc17_ = 29;
               _loc18_ = HeroDetailPropertyTagName.mgcAttack;
               _loc20_ = 29;
               _loc21_ = 29;
               break;
            case MAGICDEFEND:
               _loc5_ = HeroDetailPropertyTagName.itgMgcDfsRatio;
               _loc6_ = HeroDetailPropertyTagName.mgcDefend;
               _loc7_ = HeroDetailPropertyTagName.mgcDfsIcs;
               _loc8_ = 11;
               _loc9_ = 11;
               _loc10_ = HeroDetailPropertyTagName.mgcDefend;
               _loc11_ = 11;
               _loc12_ = 11;
               _loc13_ = 11;
               _loc14_ = HeroDetailPropertyTagName.mgcDfsRatio;
               _loc15_ = HeroDetailPropertyTagName.mgcDfsRatioIcs;
               _loc16_ = 30;
               _loc17_ = 30;
               _loc18_ = HeroDetailPropertyTagName.mgcDefend;
               _loc20_ = 30;
               _loc21_ = 30;
         }
         var _loc22_:Number = 0;
         _loc22_ = _loc22_ + param4 * Number(this.indexXMLDataByHeroId(_loc5_));
         _loc22_ = _loc22_ + int(this.indexXMLDataByHeroId(_loc6_));
         _loc22_ = _loc22_ + param1 * Number(this.indexXMLDataByHeroId(_loc7_));
         _loc22_ = _loc22_ + this.indexElementAddtionValue(_loc8_);
         _loc22_ = _loc22_ + this.indexTecProperty(_loc8_);
         _loc22_ = _loc22_ + this.getEquipmentAdditionValue(_loc10_);
         _loc22_ = _loc22_ + this.indexFriutProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexTitleProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexFormationsProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexFashionRoomProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexPetDrawingProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexSpiritBookProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexSpiritPetProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexSpiritPetSkillProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexDeputPetCollection(_loc9_);
         _loc22_ = _loc22_ + this.indexRidePetProperty(_loc9_);
         _loc22_ = _loc22_ + this.indexPetProperty(_loc11_);
         _loc22_ = _loc22_ + this.indexDeputPetProperty(_loc11_);
         _loc22_ = _loc22_ + this.indexGoodWillProperty(_loc12_);
         _loc22_ = _loc22_ + this.indexAstrolabeProperty(_loc13_);
         _loc22_ = _loc22_ + this.indexFashionDressProperty(_loc13_);
         _loc22_ = _loc22_ + this.indexPartnerDressPropety(_loc13_);
         _loc22_ = _loc22_ + this.getTreasureAdditionValue(_loc10_,_loc13_);
         _loc22_ = _loc22_ + this.indexTreausrSuitProperty(_loc13_);
         _loc22_ = _loc22_ + this.indexEquipSuitProperty(_loc13_);
         _loc22_ = _loc22_ + this.indexStarfishProperty(_loc13_);
         _loc22_ = _loc22_ + this.indexMountsProperty(_loc13_);
         _loc22_ = _loc22_ + this.indexDecotationCollection(_loc13_);
         _loc22_ = _loc22_ + this.indexDecotationEuqip(_loc13_);
         _loc22_ = _loc22_ + this.indexDecotationSmith(_loc13_);
         _loc22_ = _loc22_ + this.indexUnionSkill(_loc13_);
         _loc22_ = _loc22_ + this.indexRoleManly(_loc13_);
         _loc22_ = _loc22_ + this.indexHeroNatureSkillProperValue(_loc13_);
         var _loc23_:Number = 10000;
         _loc23_ = _loc23_ + int(this.indexXMLDataByHeroId(_loc14_));
         _loc23_ = _loc23_ + param1 * Number(this.indexXMLDataByHeroId(_loc15_));
         _loc23_ = _loc23_ + this.indexElementAddtionValue(_loc16_);
         _loc23_ = _loc23_ + this.indexTecProperty(_loc16_);
         _loc23_ = _loc23_ + this.getEquipmentEnhancePercent(_loc18_);
         _loc23_ = _loc23_ + this.indexFriutProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexTitleProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexFormationsProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexFashionRoomProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexPetDrawingProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexSpiritBookProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexSpiritPetProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexSpiritPetSkillProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexDeputPetCollection(_loc17_);
         _loc23_ = _loc23_ + this.indexRidePetProperty(_loc17_);
         _loc23_ = _loc23_ + this.indexPartnerDressPropety(_loc17_);
         _loc23_ = _loc23_ + this.indexPetProperty(_loc20_);
         _loc23_ = _loc23_ + this.indexDeputPetProperty(_loc20_);
         _loc23_ = _loc23_ + this.indexAstrolabeProperty(_loc21_) * 10000;
         _loc23_ = _loc23_ + this.getTreasureAdditionValue("",_loc21_);
         _loc23_ = _loc23_ + this.indexTreausrSuitProperty(_loc21_);
         _loc23_ = _loc23_ + this.indexEquipSuitProperty(_loc21_);
         _loc23_ = _loc23_ + this.indexStarfishProperty(_loc21_);
         _loc23_ = _loc23_ + this.indexMountsProperty(_loc21_);
         _loc23_ = _loc23_ + this.indexDecotationCollection(_loc21_);
         _loc23_ = _loc23_ + this.indexDecotationEuqip(_loc21_);
         _loc23_ = _loc23_ + this.indexDecotationSmith(_loc21_);
         _loc23_ = _loc23_ + this.indexRoleManly(_loc21_);
         _loc23_ = _loc23_ + this.indexUnionSkill(_loc21_);
         _loc23_ = _loc23_ + this.indexHeroNatureSkillProperValue(_loc21_);
         _loc23_ = _loc23_ / 10000;
         var _loc24_:int = Math.floor(this.indexPetQualityProperty(_loc11_) + this.indexDeputPetQualityProperty(_loc11_));
         return Math.floor(Math.floor(_loc22_) * _loc23_) + _loc24_;
      }
      
      public function getMaxHp(param1:int, param2:int) : int
      {
         var _loc3_:Number = 0;
         _loc3_ += Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.hp));
         _loc3_ += param1 * Number(this.indexXMLDataByHeroId(HeroDetailPropertyTagName.hpIcs));
         _loc3_ += this.getEquipmentAdditionValue(HeroDetailPropertyTagName.hp);
         _loc3_ += this.getTreasureAdditionValue(HeroDetailPropertyTagName.hp,AffixType.type1);
         _loc3_ += this.indexElementAddtionValue(AffixType.type1);
         _loc3_ += this.indexTecProperty(AffixType.type1);
         _loc3_ += this.indexFriutProperty(AffixType.type1);
         _loc3_ += this.indexTitleProperty(AffixType.type1);
         _loc3_ += this.indexFormationsProperty(AffixType.type1);
         _loc3_ += this.indexFashionRoomProperty(AffixType.type1);
         _loc3_ += this.indexPetDrawingProperty(AffixType.type1);
         _loc3_ += this.indexSpiritBookProperty(AffixType.type1);
         _loc3_ += this.indexSpiritPetProperty(AffixType.type1);
         _loc3_ += this.indexSpiritPetSkillProperty(AffixType.type1);
         _loc3_ += this.indexDeputPetCollection(AffixType.type1);
         _loc3_ += this.indexRidePetProperty(AffixType.type1);
         _loc3_ += this.indexPetProperty(AffixType.type1);
         _loc3_ += this.indexDeputPetProperty(AffixType.type1);
         _loc3_ += this.indexGoodWillProperty(AffixType.type1);
         _loc3_ += this.indexAstrolabeProperty(AffixType.type1);
         _loc3_ += this.indexFashionDressProperty(AffixType.type1);
         _loc3_ += this.indexPartnerDressPropety(AffixType.type1);
         _loc3_ += this.indexTreausrSuitProperty(AffixType.type1);
         _loc3_ += this.indexEquipSuitProperty(AffixType.type1);
         _loc3_ += MainData.getInstance().manlyData.proPertyValue(this.tid,AffixType.type1);
         _loc3_ += this.indexStarfishProperty(AffixType.type1);
         _loc3_ += this.indexMountsProperty(AffixType.type1);
         _loc3_ += this.indexDecotationCollection(AffixType.type1);
         _loc3_ += this.indexDecotationEuqip(AffixType.type1);
         _loc3_ += this.indexDecotationSmith(AffixType.type1);
         _loc3_ += this.indexUnionSkill(AffixType.type1);
         _loc3_ += this.indexRoleManly(AffixType.type1);
         _loc3_ += this.indexHeroNatureSkillProperValue(AffixType.type1);
         var _loc4_:Number = 10000;
         _loc4_ = _loc4_ + this.getEquipmentEnhancePercent(HeroDetailPropertyTagName.hp);
         _loc4_ = _loc4_ + this.indexElementAddtionValue(AffixType.type2);
         _loc4_ = _loc4_ + this.indexTecProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexFriutProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexTitleProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexFormationsProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexFashionRoomProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexPetDrawingProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexSpiritBookProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexSpiritPetProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexSpiritPetSkillProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexDeputPetCollection(AffixType.type2);
         _loc4_ = _loc4_ + this.indexRidePetProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexPetProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexDeputPetProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexAstrolabeProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.getTreasureAdditionValue("",AffixType.type2);
         _loc4_ = _loc4_ + this.indexFashionDressProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexPartnerDressPropety(AffixType.type2);
         _loc4_ = _loc4_ + this.indexTreausrSuitProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexEquipSuitProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexStarfishProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexMountsProperty(AffixType.type2);
         _loc4_ = _loc4_ + this.indexDecotationCollection(AffixType.type2);
         _loc4_ = _loc4_ + this.indexDecotationEuqip(AffixType.type2);
         _loc4_ = _loc4_ + this.indexDecotationSmith(AffixType.type2);
         _loc4_ = _loc4_ + this.indexRoleManly(AffixType.type2);
         _loc4_ = _loc4_ + this.indexHeroNatureSkillProperValue(AffixType.type2);
         _loc4_ = _loc4_ / 10000;
         var _loc5_:int = Math.floor(this.indexPetQualityProperty(AffixType.type1) + this.indexDeputPetQualityProperty(AffixType.type1));
         var _loc6_:uint = this.indexGoodWillProperty(AffixType.type46);
         return Math.floor(_loc3_ * _loc4_ + _loc6_ + _loc5_);
      }
      
      public function indexGoodWillProperty(param1:uint) : uint
      {
         if(Boolean(this._goodWillProperties) && this._goodWillProperties[param1] != null)
         {
            return this._goodWillProperties[param1];
         }
         return 0;
      }
      
      public function getElementAttack(param1:int, param2:int, param3:String, param4:int) : int
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:uint = 0;
         var _loc11_:String = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:uint = 0;
         var _loc15_:uint = 0;
         var _loc16_:uint = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc17_:int = 0;
         switch(param3)
         {
            case HeroPropertyCalculator.WIND_ATTACK:
               _loc5_ = HeroDetailPropertyTagName.windAttack;
               _loc6_ = HeroDetailPropertyTagName.windAtkIcs;
               _loc7_ = HeroDetailPropertyTagName.windAttack;
               _loc8_ = 17;
               _loc9_ = 17;
               _loc10_ = 17;
               _loc11_ = HeroDetailPropertyTagName.windAtkRatio;
               _loc12_ = HeroDetailPropertyTagName.windAtkRatioIcs;
               _loc13_ = HeroDetailPropertyTagName.windAttack;
               _loc14_ = 31;
               _loc15_ = 31;
               _loc16_ = 31;
               break;
            case HeroPropertyCalculator.FIRE_ATTACK:
               _loc5_ = HeroDetailPropertyTagName.fireAttack;
               _loc6_ = HeroDetailPropertyTagName.fireRstIcs;
               _loc7_ = HeroDetailPropertyTagName.fireAttack;
               _loc8_ = 20;
               _loc9_ = 20;
               _loc10_ = 20;
               _loc11_ = HeroDetailPropertyTagName.fireAtkRatio;
               _loc12_ = HeroDetailPropertyTagName.fireAtkRatioIcs;
               _loc13_ = HeroDetailPropertyTagName.fireAttack;
               _loc14_ = 34;
               _loc15_ = 34;
               _loc16_ = 34;
               break;
            case HeroPropertyCalculator.THUNDER_ATTACK:
               _loc5_ = HeroDetailPropertyTagName.thdAttack;
               _loc6_ = HeroDetailPropertyTagName.thdAtkIcs;
               _loc7_ = HeroDetailPropertyTagName.thdAttack;
               _loc8_ = 18;
               _loc9_ = 18;
               _loc10_ = 18;
               _loc11_ = HeroDetailPropertyTagName.thdAtkRatio;
               _loc12_ = HeroDetailPropertyTagName.thdAtkRatioIcs;
               _loc13_ = HeroDetailPropertyTagName.thdAttack;
               _loc14_ = 32;
               _loc15_ = 32;
               _loc16_ = 32;
               break;
            case HeroPropertyCalculator.WATER_ATTACK:
               _loc5_ = HeroDetailPropertyTagName.wtrAttack;
               _loc6_ = HeroDetailPropertyTagName.wtrAtkIcs;
               _loc7_ = HeroDetailPropertyTagName.wtrAttack;
               _loc8_ = 19;
               _loc9_ = 19;
               _loc10_ = 19;
               _loc11_ = HeroDetailPropertyTagName.wtrAtkRatio;
               _loc12_ = HeroDetailPropertyTagName.wtrAtkRatioIcs;
               _loc13_ = HeroDetailPropertyTagName.wtrAttack;
               _loc14_ = 33;
               _loc15_ = 33;
               _loc16_ = 33;
               break;
            default:
               return 0;
         }
         var _loc18_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(param4);
         if(_loc18_)
         {
            _loc19_ = int(_loc18_.skillInfo.nomalSkill.id);
            _loc20_ = int(_loc18_.skillInfo.killSkill.id);
         }
         _loc17_ += int(this.indexXMLDataByHeroId(_loc5_));
         _loc17_ = _loc17_ + param1 * int(this.indexXMLDataByHeroId(_loc6_));
         _loc17_ = _loc17_ + this.indexTecProperty(_loc9_);
         _loc17_ = _loc17_ + this.indexFriutProperty(_loc8_);
         _loc17_ = _loc17_ + this.indexElementAddtionValue(_loc8_);
         _loc17_ = _loc17_ + this.indexDeputPetProperty(_loc10_);
         _loc17_ = _loc17_ + this.indexPetProperty(_loc10_);
         _loc17_ = _loc17_ + this.indexSpiritBookProperty(_loc10_);
         _loc17_ = _loc17_ + this.indexSpiritPetProperty(_loc10_);
         _loc17_ = _loc17_ + this.indexSpiritPetSkillProperty(_loc10_);
         var _loc21_:Number = 10000;
         _loc21_ = _loc21_ + Number(this.indexXMLDataByHeroId(_loc11_));
         _loc21_ = _loc21_ + param1 * Number(this.indexXMLDataByHeroId(_loc12_));
         _loc21_ = _loc21_ + this.indexTecProperty(_loc15_);
         _loc21_ = _loc21_ + this.indexFriutProperty(_loc14_);
         _loc21_ = _loc21_ + this.indexElementAddtionValue(_loc14_);
         _loc21_ = _loc21_ + this.indexPetProperty(_loc16_);
         _loc21_ = _loc21_ + this.indexDeputPetProperty(_loc16_);
         _loc21_ = _loc21_ + this.indexSpiritBookProperty(_loc16_);
         _loc21_ = _loc21_ + this.indexSpiritPetProperty(_loc16_);
         _loc21_ = _loc21_ + this.indexSpiritPetSkillProperty(_loc16_);
         _loc21_ = _loc21_ / 10000;
         return Math.floor(_loc17_ * _loc21_);
      }
      
      public function getElementResistance(param1:int, param2:int, param3:String) : int
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:int = 0;
         switch(param3)
         {
            case HeroPropertyCalculator.WIND_DEFEND:
               _loc4_ = HeroDetailPropertyTagName.windResistance;
               _loc5_ = HeroDetailPropertyTagName.windRstIcs;
               _loc6_ = HeroDetailPropertyTagName.windResistance;
               _loc7_ = 21;
               _loc8_ = 21;
               _loc9_ = 21;
               break;
            case HeroPropertyCalculator.FIRE_DEFEND:
               _loc4_ = HeroDetailPropertyTagName.fireResistance;
               _loc5_ = HeroDetailPropertyTagName.fireRstIcs;
               _loc6_ = HeroDetailPropertyTagName.fireResistance;
               _loc7_ = 24;
               _loc8_ = 24;
               _loc9_ = 24;
               break;
            case HeroPropertyCalculator.THUNDER_DEFEND:
               _loc4_ = HeroDetailPropertyTagName.thdResistance;
               _loc5_ = HeroDetailPropertyTagName.thdRstIcs;
               _loc6_ = HeroDetailPropertyTagName.thdResistance;
               _loc7_ = 22;
               _loc8_ = 22;
               _loc9_ = 22;
               break;
            case HeroPropertyCalculator.WATER_DEFEND:
               _loc4_ = HeroDetailPropertyTagName.wtrResistance;
               _loc5_ = HeroDetailPropertyTagName.wtrRstIcs;
               _loc6_ = HeroDetailPropertyTagName.wtrResistance;
               _loc7_ = 23;
               _loc8_ = 23;
               _loc9_ = 23;
               break;
            default:
               return 0;
         }
         _loc10_ += int(this.indexXMLDataByHeroId(_loc4_));
         _loc10_ = _loc10_ + param1 * Number(this.indexXMLDataByHeroId(_loc5_));
         _loc10_ = _loc10_ + this.indexTecProperty(_loc8_);
         _loc10_ = _loc10_ + this.indexFriutProperty(_loc7_);
         _loc10_ = _loc10_ + this.indexElementAddtionValue(_loc7_);
         _loc10_ = _loc10_ + this.indexPetProperty(_loc9_);
         _loc10_ = _loc10_ + this.indexDeputPetProperty(_loc9_);
         _loc10_ = _loc10_ + this.indexSpiritBookProperty(_loc9_);
         _loc10_ = _loc10_ + this.indexSpiritPetProperty(_loc9_);
         return int(_loc10_ + this.indexSpiritPetSkillProperty(_loc9_));
      }
      
      public function getEquipmentAdditionValue(param1:String) : Number
      {
         var _loc6_:Equipment = null;
         if(!this.heroData || !this.heroData.hasEquipment)
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.equipsList;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_] as Equipment;
            switch(param1)
            {
               case HeroDetailPropertyTagName.hp:
                  _loc4_ += _loc6_.getLife();
                  _loc4_ = _loc4_ + _loc6_.getGemLife();
                  _loc4_ = _loc4_ + _loc6_.getPotentialLife();
                  break;
               case HeroDetailPropertyTagName.strength:
                  _loc4_ += _loc6_.getGemStr();
                  _loc4_ = _loc4_ + _loc6_.getPotentialStr();
                  break;
               case HeroDetailPropertyTagName.agile:
                  _loc4_ += _loc6_.getGemAgi();
                  _loc4_ = _loc4_ + _loc6_.getPotentialAgi();
                  break;
               case HeroDetailPropertyTagName.intelligence:
                  _loc4_ += _loc6_.getGemIntel();
                  _loc4_ = _loc4_ + _loc6_.getPotentialIntel();
                  break;
               case HeroDetailPropertyTagName.phyAttack:
                  _loc4_ += _loc6_.getPhyAtt();
                  _loc4_ = _loc4_ + _loc6_.getGemPhyAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialPhyAtt();
                  break;
               case HeroDetailPropertyTagName.phyDefend:
                  _loc4_ += _loc6_.getPhyDef();
                  _loc4_ = _loc4_ + _loc6_.getGemPhyDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialPhyDef();
                  break;
               case HeroDetailPropertyTagName.mgcAttack:
                  _loc4_ += _loc6_.getMagAtt();
                  _loc4_ = _loc4_ + _loc6_.getGemMagAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialMagAtt();
                  break;
               case HeroDetailPropertyTagName.mgcDefend:
                  _loc4_ += _loc6_.getMagDef();
                  _loc4_ = _loc4_ + _loc6_.getGemMagDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialMagDef();
                  break;
               case HeroDetailPropertyTagName.killAttack:
                  _loc4_ += _loc6_.getKillAtt();
                  _loc4_ = _loc4_ + _loc6_.getGemKilAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialKilAtt();
                  break;
               case HeroDetailPropertyTagName.killDefend:
                  _loc4_ += _loc6_.getKilDef();
                  _loc4_ = _loc4_ + _loc6_.getGemKilDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialKilDef();
                  break;
               case HeroDetailPropertyTagName.windAttack:
                  _loc4_ += _loc6_.getGemWinAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialWinAtt();
                  break;
               case HeroDetailPropertyTagName.windResistance:
                  _loc4_ += _loc6_.getGemWinDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialWinDef();
                  break;
               case HeroDetailPropertyTagName.thdAttack:
                  _loc4_ += _loc6_.getGemThuAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialThuAtt();
                  break;
               case HeroDetailPropertyTagName.windResistance:
                  _loc4_ += _loc6_.getGemThuDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialThuDef();
                  break;
               case HeroDetailPropertyTagName.wtrAttack:
                  _loc4_ += _loc6_.getGemWatAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialWatAtt();
                  break;
               case HeroDetailPropertyTagName.wtrResistance:
                  _loc4_ += _loc6_.getGemWatDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialWatDef();
                  break;
               case HeroDetailPropertyTagName.fireAttack:
                  _loc4_ += _loc6_.getGemFirAtt();
                  _loc4_ = _loc4_ + _loc6_.getPotentialFirAtt();
                  break;
               case HeroDetailPropertyTagName.fireResistance:
                  _loc4_ += _loc6_.getGemFirDef();
                  _loc4_ = _loc4_ + _loc6_.getPotentialFirDef();
            }
            _loc5_++;
         }
         return Math.floor(_loc4_);
      }
      
      public function getTreasureAdditionValue(param1:String, param2:int) : Number
      {
         var _loc7_:TreasureItem = null;
         if(!this.heroData || !this.heroData.hasTreasure())
         {
            return 0;
         }
         var _loc3_:Array = this.heroData.treasureList;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Number = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = _loc3_[_loc6_] as TreasureItem;
            switch(param1)
            {
               case HeroDetailPropertyTagName.hp:
                  _loc5_ += _loc7_.getLife(HeroDataUtil.indexHeroModelID(this.heroData.htid));
                  break;
               case HeroDetailPropertyTagName.phyAttack:
                  _loc5_ += _loc7_.getPhyAtt(HeroDataUtil.indexHeroModelID(this.heroData.htid));
                  break;
               case HeroDetailPropertyTagName.phyDefend:
                  _loc5_ += _loc7_.getPhyDef(HeroDataUtil.indexHeroModelID(this.heroData.htid));
                  break;
               case HeroDetailPropertyTagName.mgcAttack:
                  _loc5_ += _loc7_.getMagAtt(HeroDataUtil.indexHeroModelID(this.heroData.htid));
                  break;
               case HeroDetailPropertyTagName.mgcDefend:
                  _loc5_ += _loc7_.getMagDef(HeroDataUtil.indexHeroModelID(this.heroData.htid));
                  break;
               case HeroDetailPropertyTagName.killAttack:
                  _loc5_ += _loc7_.getKillAtt(HeroDataUtil.indexHeroModelID(this.heroData.htid));
                  break;
               case HeroDetailPropertyTagName.killDefend:
                  _loc5_ += _loc7_.getKilDef(HeroDataUtil.indexHeroModelID(this.heroData.htid));
            }
            _loc5_ += _loc7_.getSealAddValueByType(param2,HeroDataUtil.indexHeroModelID(this.heroData.htid));
            _loc5_ = _loc5_ + _loc7_.getWakeAddValueByType(param2,HeroDataUtil.indexHeroModelID(this.heroData.htid));
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function treasureAddBodyInfoRate() : int
      {
         return 0;
      }
      
      public function getEquipmentEnhancePercent(param1:String) : Number
      {
         var _loc6_:Equipment = null;
         if(!this.heroData || !this.heroData.hasEquipment)
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.equipsList;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_] as Equipment;
            switch(param1)
            {
               case HeroDetailPropertyTagName.hp:
                  _loc4_ += _loc6_.getGemLifeRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialLifeRate() * 100;
                  break;
               case HeroDetailPropertyTagName.strength:
                  _loc4_ += _loc6_.getGemStrRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialStrRate() * 100;
                  break;
               case HeroDetailPropertyTagName.agile:
                  _loc4_ += _loc6_.getGemAgiRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialAgiRate() * 100;
                  break;
               case HeroDetailPropertyTagName.intelligence:
                  _loc4_ += _loc6_.getGemIntelRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialIntelRate() * 100;
                  break;
               case HeroDetailPropertyTagName.phyAttack:
                  _loc4_ += _loc6_.getGemPhyAttRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialPhyAttRate() * 100;
                  break;
               case HeroDetailPropertyTagName.phyDefend:
                  _loc4_ += _loc6_.getGemPhyDefRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialPhyDefRate() * 100;
                  break;
               case HeroDetailPropertyTagName.mgcAttack:
                  _loc4_ += _loc6_.getGemMagAttRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialMagAttRate() * 100;
                  break;
               case HeroDetailPropertyTagName.mgcDefend:
                  _loc4_ += _loc6_.getGemMagDefRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialMagDefRate() * 100;
                  break;
               case HeroDetailPropertyTagName.killAttack:
                  _loc4_ += _loc6_.getGemKilAttRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialKilAttRate() * 100;
                  break;
               case HeroDetailPropertyTagName.killDefend:
                  _loc4_ += _loc6_.getGemKilDefRate() * 100;
                  _loc4_ = _loc4_ + _loc6_.getPotentialKilDefRate() * 100;
                  break;
               case HeroDetailPropertyTagName.windAttack:
                  break;
               case HeroDetailPropertyTagName.windResistance:
                  break;
               case HeroDetailPropertyTagName.thdAttack:
                  break;
               case HeroDetailPropertyTagName.thdResistance:
                  break;
               case HeroDetailPropertyTagName.wtrAttack:
                  break;
               case HeroDetailPropertyTagName.wtrResistance:
                  break;
               case HeroDetailPropertyTagName.fireAttack:
                  break;
               case HeroDetailPropertyTagName.fireResistance:
            }
            _loc5_++;
         }
         return Math.floor(_loc4_);
      }
      
      private function indexFriutProperty(param1:uint) : Number
      {
         var _loc3_:DevilFruit = null;
         var _loc2_:Number = 0;
         if(this.heroData != null)
         {
            _loc3_ = this.heroData.devilFruits.getDevilFruitAt(0);
            if(_loc3_ != null)
            {
               _loc2_ += _loc3_.getPropertyValueByPropertyID(param1);
            }
            _loc3_ = this.heroData.devilFruits.getDevilFruitAt(1);
            if(_loc3_ != null)
            {
               _loc2_ += _loc3_.getPropertyValueByPropertyID(param1);
            }
            _loc3_ = this.heroData.devilFruits.getDevilFruitAt(2);
            if(_loc3_ != null)
            {
               _loc2_ += _loc3_.getPropertyValueByPropertyID(param1);
            }
         }
         return _loc2_;
      }
      
      private function indexTitleProperty(param1:uint) : Number
      {
         return MainData.getInstance().titeList.getAddValueByPropertyID(param1);
      }
      
      private function indexFormationsProperty(param1:uint) : Number
      {
         return MainData.getInstance().ownFormationsData.getPropertyValueByID(param1,this.heroData ? this.heroData.hid : 0);
      }
      
      private function indexFashionRoomProperty(param1:uint) : Number
      {
         return MainData.getInstance().fashionRoomData.proPertyValue(param1);
      }
      
      private function indexPetDrawingProperty(param1:uint) : Number
      {
         return MainData.getInstance().petRoomData.proPertyValue(param1);
      }
      
      private function indexSpiritBookProperty(param1:uint) : Number
      {
         if(!MainData.getInstance().spiritBookData.available)
         {
            return 0;
         }
         return MainData.getInstance().spiritBookData.fightForceSpiritBookAdd(param1);
      }
      
      private function indexSpiritPetProperty(param1:uint) : Number
      {
         if(!MainData.getInstance().spiritGroupData.available)
         {
            return 0;
         }
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            return MainData.getInstance().spiritGroupData.otherHeroFightForceAddValue(param1,this.heroData);
         }
         return MainData.getInstance().spiritGroupData.spiritFightForceAddValue(param1);
      }
      
      private function indexSpiritPetSkillProperty(param1:uint) : Number
      {
         if(!MainData.getInstance().spiritGroupData.available)
         {
            return 0;
         }
         if(!HeroDataUtil.isRoleHero(this.tid))
         {
            return MainData.getInstance().spiritGroupData.spiritHeroNatureSkillAddData(param1,this.heroData);
         }
         return MainData.getInstance().spiritGroupData.spiritNatureSkillAddData(param1);
      }
      
      private function indexRidePetProperty(param1:uint) : Number
      {
         var _loc4_:int = 0;
         var _loc5_:XML = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         if(!MainData.getInstance().rideHouseData.available)
         {
            return 0;
         }
         var _loc2_:Array = MainData.getInstance().rideHouseData.ridids;
         if(!_loc2_)
         {
            return 0;
         }
         var _loc3_:Number = 0;
         var _loc10_:Object = null;
         var _loc11_:* = undefined;
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = XmlManager.mountsRidingHash[_loc4_];
            _loc10_ = ridePropertyMap(_loc5_);
            _loc11_ = _loc10_[param1];
            if(_loc11_ !== undefined)
            {
               _loc3_ += int(_loc11_);
            }
         }
         return _loc3_;
      }

      // Ruffle patch: indexRidePetProperty is called ~50 times per hero (every property of
      // every stat) and split the mount's "id|value,id|value" string each time; with 140+
      // heroes that took several seconds under Ruffle. Each mount node is now parsed once into
      // id -> value, keeping only the first entry of an id exactly like the original loop.
      private static var _ridePropertyCache:Dictionary = new Dictionary(true);

      private static function ridePropertyMap(param1:XML) : Object
      {
         var _loc2_:Object = _ridePropertyCache[param1];
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         if(_loc2_ == null)
         {
            _loc3_ = String(param1.@property).split(",");
            _loc2_ = {};
            _loc4_ = int(_loc3_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc3_[_loc5_].split("|");
               _loc7_ = int(_loc6_[0]);
               if(!_loc2_.hasOwnProperty(_loc7_))
               {
                  _loc2_[_loc7_] = int(_loc6_[1]);
               }
               _loc5_++;
            }
            _ridePropertyCache[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      private function indexTecProperty(param1:uint) : Number
      {
         if(param1 > 0 && this.caculatePetAndTec)
         {
            return MainData.getInstance().techData.getIncvalue(param1);
         }
         return 0;
      }
      
      private function indexPetProperty(param1:uint) : Number
      {
         var _loc2_:PetData = MainData.getInstance().petGroupData.curPet;
         if(_loc2_)
         {
            return _loc2_.getPetAddValueByPropertyID(param1);
         }
         return 0;
      }
      
      public function indexPetQualityProperty(param1:uint) : Number
      {
         var _loc2_:PetData = MainData.getInstance().petGroupData.curPet;
         if(Boolean(_loc2_) && this.caculatePetAndTec)
         {
            return _loc2_.getPetaQualityaddValueByPropertyID(param1);
         }
         return 0;
      }
      
      public function indexDeputPetQualityProperty(param1:uint) : Number
      {
         var _loc2_:PetData = MainData.getInstance().petDeputyData.curPet;
         if(Boolean(_loc2_) && this.caculatePetAndTec)
         {
            return _loc2_.getPetaQualityaddValueByPropertyID(param1);
         }
         return 0;
      }
      
      private function indexDeputPetProperty(param1:uint) : Number
      {
         var _loc2_:PetData = MainData.getInstance().petDeputyData.curPet;
         if(_loc2_)
         {
            return _loc2_.getPetAddValueByPropertyID(param1);
         }
         return 0;
      }
      
      private function getItemPropertyValue(param1:Template_Equipment, param2:String) : int
      {
         var _loc3_:int = 0;
         switch(param2)
         {
            case AGILE:
               _loc3_ = 10;
               break;
            case STRENGTH:
               _loc3_ = 20;
               break;
            case INTELLIGENCE:
               _loc3_ = 30;
         }
         return _loc3_;
      }
      
      private function indexXMLDataBySkillId(param1:int, param2:String) : Object
      {
         var _loc3_:XML = SkillAndBuffXMLManager.indexSkillXML(param1);
         var _loc4_:Object = {};
         if(Boolean(_loc3_) && _loc3_.attribute(param2).toString() != "")
         {
            _loc4_ = _loc3_.attribute(param2).toString();
         }
         return _loc4_;
      }
      
      private function indexXMLDataByHeroId(param1:String) : Object
      {
         var _loc2_:XML = HeroDataUtil.getElementPropertyById(this.tid);
         var _loc3_:Object = {};
         if(Boolean(_loc2_) && _loc2_.attribute(param1).toString() != "")
         {
            _loc3_ = _loc2_.attribute(param1).toString();
         }
         return _loc3_;
      }
      
      public function indexRoleHeroTransferAddValue(param1:uint, param2:String) : int
      {
         var _loc3_:XML = HeroDataUtil.getTranforXMLNode(param1,this.tid);
         if(_loc3_)
         {
            return int(_loc3_.attribute(param2));
         }
         throw new Error("角色转生表不存在::bug id : 2012-2-10 15:07:03");
      }
      
      public function indexRoleHeroBaseStrength(param1:uint) : int
      {
         var _loc2_:XML = HeroDataUtil.getTranforXMLNode(param1,this.tid);
         if(_loc2_)
         {
            return int(_loc2_.@transfer_baseStr);
         }
         throw new Error("角色转生表不存在::bug id : 2012-2-10 15:07:03");
      }
      
      public function indexRoleHeroBaseAgile(param1:uint) : int
      {
         var _loc2_:XML = HeroDataUtil.getTranforXMLNode(param1,this.tid);
         if(_loc2_)
         {
            return int(_loc2_.@transfer_baseAgi);
         }
         throw new Error("角色转生表不存在::bug id : 2012-2-10 15:07:04");
      }
      
      public function indexRoleHeroBaseIntelligence(param1:uint) : int
      {
         var _loc2_:XML = HeroDataUtil.getTranforXMLNode(param1,this.tid);
         if(_loc2_)
         {
            return int(_loc2_.@transfer_baseInt);
         }
         throw new Error("角色转生表不存在::bug id : 2012-2-10 15:07:05");
      }
      
      public function get goodWillProperties() : Object
      {
         return this._goodWillProperties;
      }
      
      public function setGoodWillProperties(param1:Vector.<HeroPropertyADT>) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this._goodWillProperties = {};
         if(Boolean(param1) && param1.length > 0)
         {
            _loc2_ = int(param1.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               this._goodWillProperties[param1[_loc3_].propertyType] = param1[_loc3_].propertyValue;
               _loc3_++;
            }
         }
      }
      
      public function indexAstrolabeProperty(param1:int) : Number
      {
         var _loc2_:UserAstrolabeData = MainData.getInstance().astrolabeData;
         if(!_loc2_.available)
         {
            return 0;
         }
         var _loc3_:Number = _loc2_.mainAddAll[param1] ? Number(_loc2_.mainAddAll[param1]) : 0;
         if(Boolean(HeroDataUtil.isRoleHero(this.tid) && _loc2_.currentTrayId != 0) && Boolean(_loc2_.giftAddAll[_loc2_.currentTrayId]) && Boolean(_loc2_.giftAddAll[_loc2_.currentTrayId][param1]))
         {
            _loc3_ += Number(_loc2_.giftAddAll[_loc2_.currentTrayId][param1]);
         }
         return _loc3_;
      }
      
      public function indexPartnerDressPropety(param1:int) : Number
      {
         var _loc6_:PartnerDress = null;
         if(!this.heroData || !this.heroData.hasPartnerDress)
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.partnerDressList;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_] as PartnerDress;
            _loc4_ += _loc6_.getAddValueByPropertyID(param1);
            _loc5_++;
         }
         return Math.floor(_loc4_);
      }
      
      public function indexFashionDressProperty(param1:int) : Number
      {
         var _loc6_:FashionDress = null;
         if(!this.heroData || !this.heroData.hasDress)
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.dressList;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_] as FashionDress;
            _loc4_ += _loc6_.getAddValueByPropertyID(param1);
            _loc5_++;
         }
         return Math.floor(_loc4_);
      }
      
      public function indexEquipSuitProperty(param1:int) : Number
      {
         if(!this.heroData || !this.heroData.hasEquip())
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.equipsList;
         return HeroEquipmens.indexEquipSuitProperty(_loc2_,param1);
      }
      
      public function indexTreausrSuitProperty(param1:int) : Number
      {
         if(!this.heroData || !this.heroData.hasTreasure())
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.treasureList;
         return TreasureSuitProperty.indexTreausrSuitProperty(_loc2_,param1);
      }
      
      public function indexStarfishProperty(param1:int) : Number
      {
         if(MainData.getInstance().seaSoulData.available && HeroDataUtil.isRoleHero(this.tid))
         {
            return MainData.getInstance().seaSoulData.getNormalFightValue(param1);
         }
         return 0;
      }
      
      public function indexPalaceProperty(param1:int) : Number
      {
         if(MainData.getInstance().seaSoulData.available && HeroDataUtil.isRoleHero(this.tid))
         {
            return MainData.getInstance().seaSoulData.getGiftFightValue(param1);
         }
         return 0;
      }
      
      public function indexMountsProperty(param1:int) : Number
      {
         var xml:XML = null;
         var propertyArr:Array = null;
         var total:Number = NaN;
         var proStr:String = null;
         var proArr:Array = null;
         var propertyType:int = param1;
         return 0;
      }
      
      public function indexDeputPetCollection(param1:int) : Number
      {
         return MainData.getInstance().copetRoomData.addPropertyValue(param1);
      }
      
      public function indexDecotationCollection(param1:int) : Number
      {
         if(MainData.getInstance().rideDecorationData.available)
         {
            return MainData.getInstance().rideDecorationData.getIllusFight(param1);
         }
         return 0;
      }
      
      public function indexDecotationEuqip(param1:int) : Number
      {
         if(MainData.getInstance().rideDecorationData.available)
         {
            return MainData.getInstance().rideDecorationData.getEquipFight(param1);
         }
         return 0;
      }
      
      public function indexDecotationSmith(param1:int) : Number
      {
         if(MainData.getInstance().rideDecorationData.available)
         {
            return MainData.getInstance().rideDecorationData.getEquipSmithFight(param1);
         }
         return 0;
      }
      
      public function indexUnionSkill(param1:int) : Number
      {
         if(MainData.getInstance().unionSkillData.available)
         {
            return MainData.getInstance().unionSkillData.proPertyValue(param1);
         }
         return 0;
      }
      
      public function indexRoleManly(param1:int) : Number
      {
         if(HeroDataUtil.isRoleHero(this.tid) && MainData.getInstance().groupData.available)
         {
            return MainData.getInstance().manlyData.manlyRoleProValue(param1);
         }
         return 0;
      }
      
      public function indexElementAddtionValue(param1:int) : Number
      {
         var _loc6_:ElementItem = null;
         if(!this.heroData || !this.heroData.hasElement())
         {
            return 0;
         }
         var _loc2_:Array = this.heroData.elementList;
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Number = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_] as ElementItem;
            if(_loc6_)
            {
               _loc4_ += _loc6_.getPropertyValueById(param1);
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function indexHeroNatureSkillProperValue(param1:int) : Number
      {
         if(!this.heroData || this.heroData.heroNatureSkillId == 0)
         {
            return 0;
         }
         if(this.heroNatureSkillSaveHeroHtid != 0)
         {
            if(this.heroNatureSkillData != null)
            {
               this.heroNatureSkillData = null;
            }
            this.heroNatureSkillData = new HeroNatureSkillData();
            this.heroNatureSkillData.setInfo(this.heroData.htid,this.heroData.heroNatureSkillId);
            this.heroNatureSkillSaveHeroHtid = this.heroData.hid;
            return this.heroNatureSkillData.getHeroNatureSkillPropertyValue(param1);
         }
         this.heroNatureSkillData = new HeroNatureSkillData();
         this.heroNatureSkillData.setInfo(this.heroData.htid,this.heroData.heroNatureSkillId);
         this.heroNatureSkillSaveHeroHtid = this.heroData.hid;
         return this.heroNatureSkillData.getHeroNatureSkillPropertyValue(param1);
      }
   }
}

