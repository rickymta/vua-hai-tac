package game.data.group
{
   import flash.utils.Dictionary;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.data.skill.SkillInfoADT;
   import game.items.ItemQualityInfo;
   import game.manager.XmlManager;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class HeroDataUtil
   {
      
      private static var _map:Object;
      
      private static var _materialToHtidMap:Object;
      
      private static var _cardMap:Object;
      
      private static var _learnSkillCost:Object;
      
      private static var _equipSkillCost:Object;
      
      private static var heroGiftLevel:XML;
      
      private static var heroPreciouseProperty:XML;
      
      private static var heroPreciouseLevelToInfoDic:Dictionary;
      
      private static var heroPreciouseExpConf:XML;
      
      private static var heroPreciouseExpDic:Dictionary;
      
      private static var giftELevelAttValue:Number;
      
      private static var giftEMinusLevelAttValue:Number;
      
      private static var giftEPlusLevelAttValue:Number;
      
      private static var giftDLevelAttValue:Number;
      
      private static var giftDMinusLevelAttValue:Number;
      
      private static var giftDPlusLevelAttValue:Number;
      
      private static var giftCLevelAttValue:Number;
      
      private static var giftCMinusLevelAttValue:Number;
      
      private static var giftCPlusLevelAttValue:Number;
      
      private static var giftBLevelAttValue:Number;
      
      private static var giftBMinusLevelAttValue:Number;
      
      private static var giftBPlusLevelAttValue:Number;
      
      private static var giftALevelAttValue:Number;
      
      private static var giftAMinusLevelAttValue:Number;
      
      private static var giftAPlusLevelAttValue:Number;
      
      private static var giftSLevelAttValue:Number;
      
      private static var giftSMinusLevelAttValue:Number;
      
      private static var giftSPlusLevelAttValue:Number;
      
      private static var giftSSLevelAttValue:Number;
      
      private static var giftSSMinusLevelAttValue:Number;
      
      private static var giftSSPlusLevelAttValue:Number;
      
      private static var giftSSSLevelAttValue:Number;
      
      private static var giftSSSMinusLevelAttValue:Number;
      
      private static var giftSSSPlusLevelAttValue:Number;
      
      private static var giftELevelDefValue:Number;
      
      private static var giftEMinusLevelDefValue:Number;
      
      private static var giftEPlusLevelDefValue:Number;
      
      private static var giftDLevelDefValue:Number;
      
      private static var giftDMinusLevelDefValue:Number;
      
      private static var giftDPlusLevelDefValue:Number;
      
      private static var giftCLevelDefValue:Number;
      
      private static var giftCMinusLevelDefValue:Number;
      
      private static var giftCPlusLevelDefValue:Number;
      
      private static var giftBLevelDefValue:Number;
      
      private static var giftBMinusLevelDefValue:Number;
      
      private static var giftBPlusLevelDefValue:Number;
      
      private static var giftALevelDefValue:Number;
      
      private static var giftMinusALevelDefValue:Number;
      
      private static var giftAPlusLevelDefValue:Number;
      
      private static var giftSLevelDefValue:Number;
      
      private static var giftSMinusLevelDefValue:Number;
      
      private static var giftSPlusLevelDefValue:Number;
      
      private static var giftSSLevelDefValue:Number;
      
      private static var giftSSMinusLevelDefValue:Number;
      
      private static var giftSSPlusLevelDefValue:Number;
      
      private static var giftSSSLevelDefValue:Number;
      
      private static var giftSSSMinusLevelDefValue:Number;
      
      private static var giftSSSPlusLevelDefValue:Number;
      
      public static var monstersHash:Object;
      
      private static var giftAttackLevelValue:Array = [];
      
      private static var giftAttackLevelStringValue:Array = [];
      
      private static var giftDefLevelValue:Array = [];
      
      private static var giftDefLevelStringValue:Array = [];
      
      private static var regNonNegativeInteger:RegExp = /^\d+$/;
      
      private static var fakeidStart:uint = 0;
      
      public function HeroDataUtil()
      {
         super();
      }
      
      public static function isRoleHero(param1:int) : Boolean
      {
         return param1 >= 11001 && param1 <= 11006;
      }
      
      public static function indexHeroNameColor(param1:uint) : uint
      {
         var _loc2_:String = null;
         var _loc3_:XML = getElementPropertyById(param1);
         if(_loc3_)
         {
            _loc2_ = _loc3_.@nameColor;
         }
         else
         {
            _loc2_ = "";
         }
         if(_loc2_ != null && _loc2_ != "")
         {
            return ItemQualityInfo.getQualityColor(int(_loc2_));
         }
         return 16777215;
      }
      
      public static function getHeroDes(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@desc;
         }
         return "";
      }
      
      public static function getHeroLevel(param1:uint) : uint
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@level;
         }
         return 0;
      }
      
      public static function getGiftPropertyOfPhyDmgRatioIcs(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@phyDmgRatioIcs;
         }
         return 0;
      }
      
      public static function getGiftPropertyOfPhyEptRatioIcs(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@phyEptRatioIcs;
         }
         return 0;
      }
      
      public static function getGiftPropertyOfKillDmgRatioIcs(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@killDmgRatioIcs;
         }
         return 0;
      }
      
      public static function getGiftPropertyOfKillEptRatioIcs(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@killEptRatioIcs;
         }
         return 0;
      }
      
      public static function getGiftPropertyOfMgcDmgRatioIcs(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@mgcDmgRatioIcs;
         }
         return 0;
      }
      
      public static function getGiftPropertyOfMgcEptRatioIcs(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@mgcEptRatioIcs;
         }
         return 0;
      }
      
      public static function getHeroGiftInfoADT(param1:uint, param2:uint) : HeroGiftInfoADT
      {
         var _loc3_:HeroGiftInfoADT = new HeroGiftInfoADT();
         _loc3_.ini(param1,param2,[],[],null,0,true,[],[]);
         return _loc3_;
      }
      
      public static function getHeroAttGiftValue(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@phyFDmgRatio;
         }
         return 0;
      }
      
      public static function getHeroAttDefGiftValue(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@phyFEptRatio;
         }
         return 0;
      }
      
      public static function getHeroKillGiftValue(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@killFDmgRatio;
         }
         return 0;
      }
      
      public static function getHeroKillDefGiftValue(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@killFEptRatio;
         }
         return 0;
      }
      
      public static function getHeroMgiGiftValue(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@mgcFDmgRatio;
         }
         return 0;
      }
      
      public static function getHeroMgiDefGiftValue(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@mgcFEptRatio;
         }
         return 0;
      }
      
      public static function getHeroParticalerType(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@particular;
         }
         return "";
      }
      
      public static function getElementPropertyById(param1:uint) : XML
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_;
         }
         Config.clientDebug && PopUpCenter.alertWin("未检索到英雄模板:" + param1);
         return null;
      }
      
      public static function getCardHeroByCardId(param1:uint) : XML
      {
         var _loc2_:XML = _cardMap[param1];
         if(_loc2_)
         {
            return _loc2_;
         }
         Config.clientDebug && PopUpCenter.alertWin("未检索到卡牌模板:" + param1);
         return null;
      }
      
      public static function getHeroModelid(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@atctionId;
         }
         return "";
      }
      
      public static function getHeroExpListid(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return getPropertyIntValue(_loc2_,"expId");
         }
         return -1;
      }
      
      public static function getHeroStarLevel(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return String(_loc2_.@starLevel);
         }
         return "";
      }
      
      public static function getElementPropertyByString(param1:String) : XML
      {
         return _map[param1];
      }
      
      public static function getReBirthBaseLevel(param1:uint = 1) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:XML = XmlManager.rebirth;
         if(_loc2_)
         {
            _loc3_ = _loc2_.children().length();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               if(int(_loc2_.children()[_loc4_].@num) == param1)
               {
                  return int(_loc2_.children()[_loc4_].@level);
               }
               _loc4_++;
            }
         }
         return -1;
      }
      
      public static function getReBirthLevelGrow(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return getPropertyIntValue(_loc2_,"lvlGapRebirth");
         }
         return -1;
      }
      
      public static function getHeroReBirthRequireLevel(param1:uint) : int
      {
         var num:int = 0;
         var needLevel:int = 0;
         var rebirthNum:uint = param1;
         num = rebirthNum + 1;
         needLevel = int(XmlManager.rebirth.children().(@num == num).@level);
         return needLevel;
      }
      
      public static function getHeroLevelMaxReBirth(param1:uint) : int
      {
         var xml:XML = null;
         var maxRebirth:int = 0;
         var result:XMLList = null;
         var level:uint = param1;
         xml = XmlManager.rebirth;
         result = xml.children().(@level >= level);
         if(Boolean(result) && result.length() >= 1)
         {
            maxRebirth = int(result[0].@num);
         }
         else
         {
            maxRebirth = 1;
         }
         return maxRebirth;
      }
      
      public static function getHeroRebirthRequireItems(param1:uint) : Array
      {
         var items:Array = null;
         var rebirthNum:uint = param1;
         items = String(XmlManager.rebirth.children().(@num == rebirthNum).need_item).split(",");
         return items;
      }
      
      public static function initHeroPreciousePropertyData(param1:XML) : void
      {
         var _loc4_:XML = null;
         heroPreciouseProperty = param1;
         heroPreciouseLevelToInfoDic = new Dictionary();
         var _loc2_:int = heroPreciouseProperty.children().length();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = heroPreciouseProperty.children()[_loc3_];
            heroPreciouseLevelToInfoDic[int(heroPreciouseProperty.children()[_loc3_].@level)] = _loc4_;
            _loc3_++;
         }
      }
      
      public static function initHeroPreciouseExpList(param1:XML) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         heroPreciouseExpConf = param1;
         heroPreciouseExpDic = new Dictionary();
         if(heroPreciouseExpConf)
         {
            _loc2_ = param1.children().length();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = uint(param1.children()[_loc3_].@id);
               heroPreciouseExpDic[_loc4_] = param1.children();
               _loc3_++;
            }
         }
      }
      
      public static function initHeroGiftLevelData(param1:XML) : void
      {
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         heroGiftLevel = param1;
         var _loc2_:String = heroGiftLevel.children()[0].@giftatt;
         var _loc3_:String = heroGiftLevel.children()[0].@giftdef;
         var _loc4_:Array = _loc2_.split(",");
         _loc4_.reverse();
         var _loc5_:Array = _loc3_.split(",");
         _loc5_.reverse();
         var _loc6_:int = int(_loc4_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = String(_loc4_[_loc7_]).split("|");
            giftAttackLevelValue.push(_loc8_[0]);
            giftAttackLevelStringValue.push(_loc8_[1]);
            _loc9_ = String(_loc5_[_loc7_]).split("|");
            giftDefLevelValue.push(_loc9_[0]);
            giftDefLevelStringValue.push(_loc9_[1]);
            _loc7_++;
         }
      }
      
      public static function getHeroAttGiftLevelString(param1:Number) : String
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(heroGiftLevel == null)
         {
            throw new Error("getHeroAttGiftLevelString 天赋配置xml未配置::bug id : 2012-1-16 17:44:44");
         }
         var _loc5_:int = int(giftAttackLevelValue.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = Number(giftAttackLevelValue[_loc6_]);
            if(_loc6_ != _loc5_ - 1)
            {
               _loc4_ = Number(giftAttackLevelValue[_loc6_ + 1]);
               if(_loc3_ > param1 && param1 >= _loc4_)
               {
                  _loc2_ = giftAttackLevelStringValue[_loc6_];
                  break;
               }
            }
            else
            {
               _loc2_ = giftAttackLevelStringValue[_loc6_];
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      public static function getHeroDefGiftLevelString(param1:Number) : String
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(heroGiftLevel == null)
         {
            throw new Error("getHeroAttGiftLevelString 天赋配置xml未配置::bug id : 2012-1-16 17:44:44");
         }
         var _loc5_:int = int(giftDefLevelValue.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = Number(giftDefLevelValue[_loc6_]);
            if(_loc6_ != _loc5_ - 1)
            {
               _loc4_ = Number(giftDefLevelValue[_loc6_ + 1]);
               if(_loc3_ > param1 && param1 >= _loc4_)
               {
                  _loc2_ = giftAttackLevelStringValue[_loc6_];
                  break;
               }
            }
            else
            {
               _loc2_ = giftDefLevelStringValue[_loc6_];
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      public static function initHeroDictionaryData(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         _map = {};
         _materialToHtidMap = {};
         for each(_loc2_ in param1.children())
         {
            _loc3_ = _loc2_.@htid;
            _map[_loc3_] = _loc2_;
            _materialToHtidMap[_loc2_.@atctionId] = _loc3_;
         }
         _learnSkillCost = {};
         _equipSkillCost = {};
         for each(param1 in XmlManager.zhuanzhiConf.children())
         {
            _loc4_ = [];
            _loc5_ = param1.@transfer_kilSkills;
            if(_loc5_.indexOf(",") >= 0)
            {
               _loc4_ = _loc5_.split(",");
            }
            else
            {
               _loc4_.push(_loc5_);
            }
            _loc6_ = int(_loc4_.length);
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = String(_loc4_[_loc7_]).split("|");
               if(!((Boolean(_loc8_)) && _loc8_.length == 3))
               {
                  throw new Error("zhuanzhibiao.xml中的transfer_kilSkills 格式不正确,应该有2个 |  前端本地运行->更新asset/xml文件夹,策划服 or 测试服 ->找策划 你懂的...");
               }
               _learnSkillCost[_loc8_[0]] = _loc8_[1];
               _equipSkillCost[_loc8_[0]] = _loc8_[2];
               _loc7_++;
            }
         }
      }
      
      public static function initMonsterDictionaryData(param1:XML, param2:XML, param3:Boolean = false) : void
      {
         var _loc4_:XML = null;
         var _loc5_:String = null;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         if(monstersHash == null)
         {
            monstersHash = XmlManager.initXmlToObj(param2,"@htid");
         }
         for each(_loc4_ in param1.children())
         {
            _loc5_ = _loc4_.@htid;
            if(_map[_loc5_] == null)
            {
               _loc6_ = monstersHash[_loc5_];
               if(!(_loc6_ == null || _loc6_.toXMLString() == ""))
               {
                  for each(_loc7_ in _loc6_.attributes())
                  {
                     if(_loc7_.toString() != "")
                     {
                        _loc4_["@" + _loc7_.name()] = _loc7_;
                     }
                  }
                  _loc4_.@htid = _loc5_;
                  _map[_loc5_] = _loc4_;
                  _materialToHtidMap[_loc6_.@atctionId] = _loc5_;
               }
            }
         }
      }
      
      public static function initCardHeroDictionaryData(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         _cardMap = {};
         for each(_loc2_ in param1.children())
         {
            _loc3_ = _loc2_.@htid;
            _loc4_ = _loc2_.@cardid;
            _map[_loc3_] = _loc2_;
            _cardMap[_loc4_] = _loc2_;
            _materialToHtidMap[_loc2_.@atctionId] = _loc3_;
         }
      }
      
      public static function initAttackTeamFight(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         for each(_loc2_ in param1.children())
         {
            _loc3_ = _loc2_.@htid;
            _map[_loc3_] = _loc2_;
         }
      }
      
      public static function initPushHeroDictionaryData(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         for each(_loc2_ in param1.children())
         {
            _loc3_ = _loc2_.@htid;
            _map[_loc3_] = _loc2_;
         }
      }
      
      public static function indexHeroRecruitPriceById(param1:uint) : uint
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return getPropertyUintValue(_loc2_,"price");
         }
         return 0;
      }
      
      public static function indexHeroSmallHeadImgBytid(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@headId;
         }
         return "";
      }
      
      public static function indexHeroSmallHeadImgByString(param1:String) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@headId;
         }
         return "";
      }
      
      public static function indexHeroBigHeadImgBytid(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@bigHeadImg;
         }
         return "";
      }
      
      public static function indexHeroBigHeadImgByString(param1:String) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@bigHeadImg;
         }
         return "";
      }
      
      public static function indexHeroCircleImageNameBytid(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@icon;
         }
         return "";
      }
      
      public static function indexHeroImgBytid(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@photoId;
         }
         return "";
      }
      
      public static function indexHeroImgByString(param1:String) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@photoId;
         }
         return "";
      }
      
      public static function indexHeroNameBytid(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return _loc2_.@name;
         }
         return "";
      }
      
      public static function indexHeroDevilApple(param1:uint) : Array
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:uint = 0;
         var _loc2_:Array = [];
         var _loc3_:XML = getElementPropertyById(param1);
         if(_loc3_)
         {
            _loc4_ = String(_loc3_.@devilFruitSkill);
            if(Boolean((_loc4_) && _loc4_ != "" && _loc4_.indexOf(",") > 0) && Boolean(_loc4_.indexOf("|") > 0) && _loc4_.length >= 11)
            {
               _loc5_ = _loc4_.split(",");
               _loc6_ = int(_loc5_.length);
               _loc7_ = 0;
               while(_loc7_ < _loc6_)
               {
                  _loc8_ = uint(int(String(_loc5_[_loc7_]).split("|")[1]));
                  if(_loc8_ != 0)
                  {
                     _loc2_.push(_loc8_);
                  }
                  _loc7_++;
               }
               return _loc2_;
            }
            throw new Error(param1 + "模板devilFruitSkill属性未按商议格式书写,找郑琛::bug id : 2012-3-22 14:06:58");
         }
         return _loc2_;
      }
      
      public static function indexHeroInnateFruitWithPosition(param1:uint, param2:uint) : int
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:XML = getElementPropertyById(param1);
         if(_loc3_)
         {
            _loc4_ = String(_loc3_.@devilFruitSkill);
            if(Boolean((_loc4_) && _loc4_ != "" && _loc4_.indexOf(",") > 0) && Boolean(_loc4_.indexOf("|") > 0) && _loc4_.length >= 11)
            {
               _loc5_ = _loc4_.split(",");
               return int(String(_loc5_[param2]).split("|")[0]);
            }
            throw new Error(param1 + "模板devilFruitSkill属性未按商议格式书写,找郑琛::bug id : 2012-3-22 14:06:58");
         }
         return 9999;
      }
      
      public static function indexHeroDevilAppleOpenNeedNum(param1:uint, param2:uint) : int
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:XML = getElementPropertyById(param1);
         if(_loc3_)
         {
            _loc4_ = String(_loc3_.@devilFruitSkill);
            if(Boolean((_loc4_) && _loc4_ != "" && _loc4_.indexOf(",") > 0) && Boolean(_loc4_.indexOf("|") > 0) && _loc4_.length >= 11)
            {
               _loc5_ = _loc4_.split(",");
               return int(String(_loc5_[param2]).split("|")[0]);
            }
            throw new Error(param1 + "模板devilFruitSkill属性未按商议格式书写,找郑琛::bug id : 2012-3-22 14:06:58");
         }
         return 999;
      }
      
      public static function indexHeroDevilOpenNeedItem(param1:uint, param2:uint) : Array
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc3_:XML = getElementPropertyById(param1);
         if(_loc3_)
         {
            _loc4_ = String(_loc3_.@devilFruitPos);
            _loc5_ = _loc4_.split(",");
            if(_loc4_ != "" && Boolean(_loc5_[param2]))
            {
               return String(_loc5_[param2]).split("|");
            }
         }
         return null;
      }
      
      public static function indexHeroLevel(param1:uint) : int
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return getPropertyIntValue(_loc2_,"level");
         }
         return 0;
      }
      
      public static function indexHeroDesc(param1:uint) : String
      {
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            return String(_loc2_.@desc);
         }
         return "";
      }
      
      public static function indexHeroNormalSkillInfoADT(param1:uint) : SkillInfoADT
      {
         var _loc3_:String = null;
         var _loc4_:uint = 0;
         var _loc5_:SkillInfoADT = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:XML = getElementPropertyById(param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.@normalAtk;
            if(_loc3_ != "" && _loc3_ != null && _loc3_.indexOf(",") >= 0)
            {
               _loc6_ = _loc3_.split(",");
               _loc7_ = int(_loc6_.length);
               _loc8_ = 0;
               while(_loc8_ < _loc7_)
               {
                  if(!regNonNegativeInteger.test(_loc6_[_loc8_]))
                  {
                     throw new Error(param1 + "英雄普通技能(normalAtk)夹带了其他符号::bug id : 2012-3-29 16:38:34");
                  }
                  _loc4_ = uint(_loc6_[_loc8_]);
                  if(!SkillAndBuffXMLManager.isDevilFriutSkill(_loc4_))
                  {
                     _loc5_ = new SkillInfoADT();
                     _loc5_.id = _loc4_;
                     break;
                  }
                  _loc8_++;
               }
               if(_loc5_ == null)
               {
                  throw new Error(param1 + "英雄普通技能(normalAtk)没有非恶魔果实技能" + _loc3_ + "::bug id : 2012-3-29 16:41:27");
               }
            }
            else
            {
               _loc5_ = new SkillInfoADT();
               if(!regNonNegativeInteger.test(_loc3_))
               {
                  throw new Error(param1 + "英雄普通技能(normalAtk)夹带了其他符号::bug id : 2012-3-29 16:38:34");
               }
               _loc4_ = uint(_loc3_);
               if(SkillAndBuffXMLManager.isDevilFriutSkill(_loc4_))
               {
                  throw new Error(param1 + "英雄普通技能(normalAtk)没有非恶魔果实技能:" + _loc3_ + "::bug id : 2012-3-29 16:41:27");
               }
               _loc5_ = new SkillInfoADT();
               _loc5_.id = _loc4_;
            }
         }
         return _loc5_;
      }
      
      public static function indexHeroKillSkillInfoADT(param1:uint) : SkillInfoADT
      {
         var _loc2_:XML = getElementPropertyById(param1);
         var _loc3_:uint = 0;
         if(_loc2_)
         {
            _loc3_ = getPropertyUintValue(_loc2_,"rageAtkSkill");
         }
         var _loc4_:SkillInfoADT = new SkillInfoADT();
         _loc4_.id = _loc3_;
         return _loc4_;
      }
      
      public static function indexHeroNameByString(param1:String) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@name;
         }
         return "";
      }
      
      public static function indexHeroQualityColor(param1:uint) : int
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return int(_loc2_.@quality);
         }
         return 0;
      }
      
      public static function uintToStringFormat(param1:uint) : String
      {
         var _loc2_:String = null;
         if(param1 <= 100000)
         {
            _loc2_ = "A" + param1 % 10000;
         }
         else
         {
            _loc2_ = "B" + param1 % 100000;
         }
         return _loc2_;
      }
      
      public static function stringToUintFormat(param1:String) : uint
      {
         var _loc3_:uint = 0;
         var _loc2_:String = param1.slice(1);
         if(Boolean(param1) && param1.charAt(0) == "A")
         {
            _loc3_ = 10000;
         }
         else if(Boolean(param1) && param1.charAt(0) == "B")
         {
            _loc3_ = 100000;
         }
         return uint(_loc3_ + uint(_loc2_));
      }
      
      public static function getStandActionName(param1:String) : String
      {
         return param1 + "_stand";
      }
      
      public static function getAttackActionName(param1:String) : String
      {
         return param1 + "_attacks";
      }
      
      public static function getRageAttackActionName(param1:String) : String
      {
         return param1 + "_rageSkill";
      }
      
      public static function indexTranforPhyAtt(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyUintValue(_loc3_,"transfer_phyAtt");
         }
         return 0;
      }
      
      public static function indexTranforPhyDef(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyUintValue(_loc3_,"transfer_phyDef");
         }
         return 0;
      }
      
      public static function indexTranforKilAtt(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyUintValue(_loc3_,"transfer_kilAtt");
         }
         return 0;
      }
      
      public static function indexTranforKilDef(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyUintValue(_loc3_,"transfer_kilDef");
         }
         return 0;
      }
      
      public static function indexTranforMagAtt(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyUintValue(_loc3_,"transfer_magAtt");
         }
         return 0;
      }
      
      public static function indexTranforMagDef(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyUintValue(_loc3_,"transfer_magDef");
         }
         return 0;
      }
      
      public static function getTranforNameColor(param1:int, param2:uint) : uint
      {
         var _loc4_:int = 0;
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_)
         {
            _loc4_ = int(_loc3_.@nameColor);
            if(_loc4_ > 0)
            {
               return ItemQualityInfo.getQualityColor(_loc4_);
            }
         }
         return 16777215;
      }
      
      public static function getTranforXMLNode(param1:int, param2:uint) : XML
      {
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:XML = null;
         if(XmlManager.zhuanzhiConf)
         {
            _loc3_ = uint(XmlManager.zhuanzhiConf.children().length());
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = XmlManager.zhuanzhiConf.children()[_loc4_];
               if(uint(_loc5_.@htid) == param2)
               {
                  if(uint(_loc5_.@transfer_num) == param1)
                  {
                     return _loc5_;
                  }
               }
               _loc4_++;
            }
            return XmlManager.zhuanzhiConf.children()[param1];
         }
         throw new Error("XmlManager中转职表为空::bug id : 2012-2-9 17:48:17");
      }
      
      public static function indexNextTranforNeedLevel(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyIntValue(_loc3_,"need_lv");
         }
         return 0;
      }
      
      public static function indexNextTranforNeedPrestige(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyIntValue(_loc3_,"need_prestige");
         }
         return 0;
      }
      
      public static function indexNextTranforNeedMoney(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyIntValue(_loc3_,"cost_belly");
         }
         return 0;
      }
      
      public static function indexNextTranforNeedExp(param1:int, param2:uint) : int
      {
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         if(_loc3_ != null)
         {
            return getPropertyIntValue(_loc3_,"cost_experence");
         }
         return 0;
      }
      
      public static function indexCurrentTranforGetNewSkills(param1:int, param2:uint) : Vector.<SkillInfoADT>
      {
         var _loc8_:String = null;
         var _loc9_:SkillInfoADT = null;
         var _loc3_:XML = getTranforXMLNode(param1,param2);
         var _loc4_:Vector.<SkillInfoADT> = new Vector.<SkillInfoADT>();
         var _loc5_:Array = [];
         if(_loc3_ != null)
         {
            _loc8_ = _loc3_.@transfer_kilSkills;
            if(_loc8_.indexOf(",") >= 0)
            {
               _loc5_ = _loc8_.split(",");
            }
            else
            {
               _loc5_.push(_loc8_);
            }
         }
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc9_ = new SkillInfoADT();
            _loc9_.id = uint(String(_loc5_[_loc7_]).split("|")[0]);
            _loc9_.indexPrice = param1;
            if(_loc9_.id > 0)
            {
               _loc4_.push(_loc9_);
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public static function indexTranforAllSkills(param1:int, param2:uint) : Vector.<SkillInfoADT>
      {
         var _loc4_:int = 0;
         var _loc3_:Vector.<SkillInfoADT> = new Vector.<SkillInfoADT>();
         if(XmlManager.zhuanzhiConf)
         {
            _loc4_ = 0;
            while(_loc4_ <= param1)
            {
               _loc3_ = _loc3_.concat(indexCurrentTranforGetNewSkills(_loc4_,param2));
               _loc4_++;
            }
         }
         return _loc3_;
      }
      
      public static function indexNextTranforGetTitle(param1:int, param2:uint) : String
      {
         var _loc3_:XML = null;
         if(XmlManager.zhuanzhiConf)
         {
            _loc3_ = getTranforXMLNode(param1,param2);
            if(_loc3_ != null)
            {
               return String(_loc3_.@transfer_title);
            }
         }
         return null;
      }
      
      public static function indexNextTranforNeedItems(param1:int, param2:uint) : Vector.<SlotTemplete>
      {
         var _loc4_:XML = null;
         var _loc5_:SlotTemplete = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc3_:Vector.<SlotTemplete> = new Vector.<SlotTemplete>();
         if(XmlManager.zhuanzhiConf)
         {
            _loc4_ = getTranforXMLNode(param1,param2);
            if(_loc4_ != null)
            {
               _loc6_ = "";
               _loc7_ = 0;
               _loc6_ = _loc4_.@cost_item1;
               if(_loc6_ != null && _loc6_ != "")
               {
                  _loc7_ = int(uint(_loc4_.@cost_num1));
                  _loc5_ = new SlotTemplete();
                  _loc5_.tempID = uint(_loc6_);
                  _loc5_.num = _loc7_;
                  _loc3_.push(_loc5_);
               }
               _loc6_ = _loc4_.cost_item2;
               if(_loc6_ != null && _loc6_ != "")
               {
                  _loc7_ = int(uint(_loc4_.@cost_num2));
                  _loc5_ = new SlotTemplete();
                  _loc5_.tempID = uint(_loc6_);
                  _loc5_.num = _loc7_;
                  _loc3_.push(_loc5_);
               }
            }
         }
         return _loc3_;
      }
      
      public static function getModelStringID(param1:uint, param2:uint) : String
      {
         if(Boolean(param1) && isMonster(param2))
         {
            return param2.toString();
         }
         return param1.toString();
      }
      
      public static function isMonster(param1:uint) : Boolean
      {
         if(param1 < 10000000)
         {
            return true;
         }
         return false;
      }
      
      public static function indexLearnSkillMoney(param1:int) : int
      {
         return _learnSkillCost[param1.toString()];
      }
      
      public static function indexEquipSkillMoney(param1:int) : int
      {
         return _equipSkillCost[param1.toString()];
      }
      
      public static function materialToHtid(param1:String) : uint
      {
         var _loc3_:XML = null;
         var _loc2_:uint = uint(_materialToHtidMap[param1]);
         if(_loc2_ == 0)
         {
            _loc3_ = new XML(<heroes htid="0" tname="自定义英雄" name="自定义英雄" level="1" birthday="0" desc="自定义英雄" atctionId="A009" headId="10001.png" bustId="0" photoId="0" rageHeadId="0" expId="1" vocation="0" rageGetBase="0" rageGetAmend="0" rageGetRatio="0" parryID="3" charmID="9" choasID="7" immuneBufferID="0" normalAtk="153" rageAtkSkill="154" devilFruitSkill="0|0,0|0,0|0" price="1500" hp="240" rage="0" strength="7300" agile="7700" intelligence="6800" phyAttack="219" killAttack="231" mgcAttack="204" phyDefend="73" killDefend="77" mgcDefend="68" ftlAtkRatio="2310" hitRatingRatio="9000" dgeRatio="1500" pryRatio="1000" phyAtkRatio="0" killAtkRatio="0" mgcAtkRatio="0" phyDfsRatio="0" killDfsRatio="0" mgcDfsRatio="0" phyFDmgRatio="7500" killFDmgRatio="6250" mgcFDmgRatio="4000" phyFEptRatio="3000" killFEptRatio="2500" mgcFEptRatio="1750" windAttack="0" thdAttack="0" wtrAttack="0" fireAttack="0" windAtkRatio="0" thdAtkRatio="0" wtrAtkRatio="0" fireAtkRatio="0" windResistance="0" thdResistance="0" wtrResistance="0" fireResistance="0" absoluteDamage="0" absoluteDefend="0" stgPhyAtkRatio="0" stgPhyDmgRatio="100" aglKillAtkRatio="0" aglKillDmgRatio="100" itgMgcAtkRatio="0" itgMgcDmgRatio="100" stgPhyDfsRatio="0" stgPhyEptRatio="100" aglKillDfsRatio="0" aglKillEptDmgRatio="100" itgMgcDfsRatio="0" itgMgcEptDmgRatio="100" stgRebirth="140" aglRebirth="150" itgRebirth="130" initLvlRebirth="50" lvlGapRebirth="5" hpIcs="80" stgIcs="0" aglIcs="0" itgIcs="0" ftlIcs="0" hitrIncs="0" dgeIcs="0" pryIcs="0" phyAtkIcs="0" killAtkIcs="0" mgcAtkIcs="0" phyDfsIcs="0" killDfsIcs="0" mgcDfsIcs="0" phyAtkRatioIcs="0" killAtkRatioIcs="0" mgcAtkRatioIcs="0" phyDfsRatioIcs="0" killDfsRatioIcs="0" mgcDfsRatioIcs="0" phyDmgRatioIcs="0" killDmgRatioIcs="0" mgcDmgRatioIcs="0" phyEptRatioIcs="0" killEptRatioIcs="0" mgcEptRatioIcs="0" windAtkIcs="0" thdAtkIcs="0" wtrAtkIcs="0" fireAtkIcs="0" windAtkRatioIcs="0" thdAtkRatioIcs="0" wtrAtkRatioIcs="0" fireAtkRatioIcs="0" windRstIcs="0" thdRstIcs="0" wtrRstIcs="0" fireRstIcs="0" particular="" devilApple="" starlevel=""/>);
            _loc3_.@atctionId = param1;
            _materialToHtidMap[param1] = fakeidStart;
            _map[fakeidStart] = _loc3_;
            var _loc5_:Number = fakeidStart + 1;
            fakeidStart = _loc5_;
         }
         return _loc2_;
      }
      
      public static function get map() : Object
      {
         return _map;
      }
      
      public static function indexIDOfHeroPreciouseExpList(param1:uint) : int
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return int(_loc2_.@good_will_exp_id);
         }
         return -1;
      }
      
      public static function indexHeroPreciouseSkillInfo(param1:uint, param2:uint) : SkillInfoADT
      {
         var _loc6_:Array = null;
         var _loc3_:uint = uint(HeroDataUtil.getHeroSkillIndexByhtid(param2));
         var _loc4_:String = indexHeroPreciouseSkillString(param1);
         var _loc5_:SkillInfoADT = new SkillInfoADT();
         if(Boolean(_loc4_) && Boolean(_loc4_ != "") && _loc4_.indexOf("|") >= 0)
         {
            _loc6_ = _loc4_.split("|");
            if(Boolean(_loc6_[_loc3_]) && uint(_loc6_[_loc3_]) > 0)
            {
               _loc5_.id = uint(_loc6_[_loc3_]);
            }
         }
         return _loc5_;
      }
      
      public static function isHeroHasLearnAbleSkill(param1:uint) : Boolean
      {
         var _loc2_:String = indexHeroPreciouseSkillString(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_ != "") && _loc2_.indexOf("|") >= 0)
         {
            return true;
         }
         return false;
      }
      
      public static function indexHeroPreciouseSkillNeedLevel(param1:uint) : uint
      {
         var _loc2_:String = indexHeroPreciouseSkillString(param1);
         var _loc3_:SkillInfoADT = new SkillInfoADT();
         var _loc4_:Array = _loc2_.split("|");
         return uint(_loc4_[0]);
      }
      
      public static function indexHeroPreciouseSkillString(param1:uint) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@good_will_skill;
         }
         return "";
      }
      
      public static function indexHeroPreciouseItemInfo(param1:uint) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@good_will_like;
         }
         return "";
      }
      
      public static function indexHeroPreciouseItemType(param1:uint) : int
      {
         var _loc3_:Array = null;
         var _loc2_:String = indexHeroPreciouseItemInfo(param1);
         if(_loc2_ != null && _loc2_.indexOf("|") >= 0)
         {
            _loc3_ = _loc2_.split("|");
            return uint(_loc3_[0]);
         }
         return -1;
      }
      
      public static function indexHeroModelID(param1:uint) : int
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@modelId;
         }
         return 0;
      }
      
      public static function indexHeroPreciouseItemPercent(param1:uint) : int
      {
         var _loc3_:Array = null;
         var _loc2_:String = indexHeroPreciouseItemInfo(param1);
         if(_loc2_ != null && _loc2_.indexOf("|") >= 0)
         {
            _loc3_ = _loc2_.split("|");
            return int(_loc3_[1]);
         }
         return 0;
      }
      
      public static function indexHeroPreciouseItemTempleteid(param1:uint) : uint
      {
         var _loc3_:Array = null;
         var _loc2_:String = indexHeroPreciouseItemInfo(param1);
         if(_loc2_ != null && _loc2_.indexOf("|") >= 0)
         {
            _loc3_ = _loc2_.split("|");
            return uint(_loc3_[2]);
         }
         return 0;
      }
      
      public static function indexHeroHateItemInfo(param1:uint) : String
      {
         var _loc2_:XML = _map[param1];
         if(_loc2_)
         {
            return _loc2_.@good_will_mislike;
         }
         return "";
      }
      
      public static function indexHeroHateItemType(param1:uint) : int
      {
         var _loc3_:Array = null;
         var _loc2_:String = indexHeroHateItemInfo(param1);
         if(_loc2_ != null && _loc2_.indexOf("|") >= 0)
         {
            _loc3_ = _loc2_.split("|");
            return int(_loc3_[0]);
         }
         return -1;
      }
      
      public static function indexHeroHateItemPercent(param1:uint) : int
      {
         var _loc3_:Array = null;
         var _loc2_:String = indexHeroHateItemInfo(param1);
         if(_loc2_ != null && _loc2_.indexOf("|") >= 0)
         {
            _loc3_ = _loc2_.split("|");
            return int(_loc3_[1]);
         }
         return 0;
      }
      
      public static function indexHeroHateItemTempleteid(param1:uint) : int
      {
         var _loc3_:Array = null;
         var _loc2_:String = indexHeroHateItemInfo(param1);
         if(_loc2_ != null && _loc2_.indexOf("|") >= 0)
         {
            _loc3_ = _loc2_.split("|");
            return int(_loc3_[2]);
         }
         return 0;
      }
      
      public static function indexPreciouseLevelAddPropertyList(param1:int) : Vector.<HeroPropertyADT>
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:HeroPropertyADT = null;
         var _loc2_:Vector.<HeroPropertyADT> = new Vector.<HeroPropertyADT>();
         var _loc3_:XML = heroPreciouseLevelToInfoDic[param1];
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.@info;
            _loc5_ = [];
            if(Boolean(_loc4_) && _loc4_ != "")
            {
               if(_loc4_.indexOf(",") >= 0)
               {
                  _loc5_ = _loc4_.split(",");
               }
               else
               {
                  _loc5_.push(_loc4_);
               }
            }
            _loc6_ = int(_loc5_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc6_)
            {
               _loc9_ = (_loc5_[_loc8_] as String).split("|");
               _loc10_ = new HeroPropertyADT();
               _loc10_.propertyType = int(_loc9_[0]);
               _loc10_.propertyValue = uint(_loc9_[1]);
               _loc10_.propertyName = affixToPreciouseName(_loc10_.propertyType);
               _loc2_.push(_loc10_);
               _loc8_++;
            }
         }
         return _loc2_;
      }
      
      public static function indexPreciouseAddPropertyList(param1:int, param2:int) : int
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc3_:XML = heroPreciouseLevelToInfoDic[param1];
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.@info;
            _loc5_ = [];
            if(Boolean(_loc4_) && _loc4_ != "")
            {
               if(_loc4_.indexOf(",") >= 0)
               {
                  _loc5_ = _loc4_.split(",");
               }
               else
               {
                  _loc5_.push(_loc4_);
               }
            }
            _loc6_ = int(_loc5_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc6_)
            {
               _loc9_ = (_loc5_[_loc8_] as String).split("|");
               if(int(_loc9_[0]) == param2)
               {
                  _loc7_ += int(_loc9_[1]);
               }
               _loc8_++;
            }
            return _loc7_;
         }
         return 0;
      }
      
      public static function indexPreciouseUpLevelNeed(param1:uint, param2:uint) : int
      {
         var _loc3_:uint = 0;
         var _loc4_:XML = null;
         if(heroPreciouseLevelToInfoDic)
         {
            _loc3_ = 0;
            _loc4_ = heroPreciouseLevelToInfoDic[param2 + 1];
            if(_loc4_)
            {
               if(isRoleHero(param1))
               {
                  return int(_loc4_.@needLevel);
               }
               return int(_loc4_.@needRebirth);
            }
         }
         return -1;
      }
      
      public static function indexPreciouseLevelNeedExp(param1:uint, param2:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc4_:XML = null;
         var _loc5_:uint = 0;
         if(heroPreciouseExpDic)
         {
            _loc3_ = uint(indexIDOfHeroPreciouseExpList(param1));
            _loc4_ = XML(heroPreciouseExpDic[_loc3_]);
            if(_loc4_)
            {
               if(String(_loc4_["@" + "lv_" + (param2 + 1)]) != "" && String(_loc4_["@" + "lv_" + (param2 + 1)]) != null)
               {
                  return uint(getPropertyIntValue(_loc4_,"lv_" + (param2 + 1)));
               }
               return uint.MAX_VALUE;
            }
         }
         return 0;
      }
      
      public static function indexPreciouseLevelNeedTotalExp(param1:uint, param2:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         while(_loc4_ <= param2)
         {
            _loc3_ += indexPreciouseLevelNeedExp(param1,_loc4_);
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function preciouseExpToLevel(param1:uint, param2:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:Boolean = true;
         while(_loc5_)
         {
            _loc4_ += indexPreciouseLevelNeedExp(param1,_loc3_);
            if(_loc4_ > param2)
            {
               _loc5_ = false;
            }
            else
            {
               _loc3_++;
            }
         }
         return _loc3_;
      }
      
      public static function affixToPreciouseName(param1:uint) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.getString("hero.96");
               break;
            case 6:
               _loc2_ = Globalization.getString("trainHero.11");
               break;
            case 7:
               _loc2_ = Globalization.getString("trainHero.12");
               break;
            case 8:
               _loc2_ = Globalization.getString("trainHero.13");
               break;
            case 9:
               _loc2_ = Globalization.getString("trainHero.14");
               break;
            case 10:
               _loc2_ = Globalization.getString("trainHero.15");
               break;
            case 11:
               _loc2_ = Globalization.getString("trainHero.16");
               break;
            case 46:
               _loc2_ = Globalization.getString("hero.97");
               break;
            default:
               _loc2_ = "";
         }
         return _loc2_;
      }
      
      public static function getHeroSkillIndexByhtid(param1:uint) : int
      {
         var _loc2_:uint = 1;
         switch(param1)
         {
            case 11002:
               _loc2_ = 1;
               break;
            case 11001:
               _loc2_ = 2;
               break;
            case 11003:
               _loc2_ = 3;
               break;
            case 11006:
               _loc2_ = 4;
               break;
            case 11005:
               _loc2_ = 5;
               break;
            case 11004:
               _loc2_ = 6;
         }
         return _loc2_;
      }
      
      public static function indexMonserterHp(param1:uint) : int
      {
         var _loc2_:XML = _map[param1];
         var _loc3_:uint = 0;
         if(_loc2_)
         {
            _loc3_ = uint(_loc2_.@hp);
         }
         return _loc3_;
      }
      
      public static function getPropertyIntValue(param1:XML, param2:String) : int
      {
         var _loc3_:String = int(param1["@" + param2]).toString();
         if(regNonNegativeInteger.test(_loc3_))
         {
            return int(_loc3_);
         }
         throw new Error(param1.toString() + ",的属性:" + _loc3_ + "是负数,找策划 或 更新asset中xml文件夹");
      }
      
      public static function getPropertyUintValue(param1:XML, param2:String) : uint
      {
         var _loc3_:String = String(param1["@" + param2]);
         if(regNonNegativeInteger.test(_loc3_))
         {
            return uint(_loc3_);
         }
         throw new Error(param2 + ",的属性:" + _loc3_ + "是负数,找策划 或 更新asset中xml文件夹");
      }
      
      public static function getRoleManlyEffect(param1:int) : String
      {
         return "roleManlyEffect" + param1;
      }
      
      public static function getRoleManlyEffectArr(param1:int) : Array
      {
         return ["roleManlyEffect" + param1,"roleManlyEffect" + param1 + "_bottom"];
      }
      
      public function dispose() : void
      {
         _map = null;
         _learnSkillCost = null;
         _equipSkillCost = null;
      }
   }
}

