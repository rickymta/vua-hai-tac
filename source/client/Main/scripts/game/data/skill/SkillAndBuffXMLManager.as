package game.data.skill
{
   import flash.events.EventDispatcher;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   
   public class SkillAndBuffXMLManager extends EventDispatcher
   {
      
      private static var _buff:XML;
      
      private static var _skill:XML;
      
      private static var skillMap:Object;
      
      private static var buffMap:Object;
      
      private static var _instance:SkillAndBuffXMLManager;
      
      public function SkillAndBuffXMLManager()
      {
         super();
      }
      
      private static function index(param1:uint, param2:XML) : XML
      {
         var _loc3_:XMLList = param2.children();
         var _loc4_:uint = uint(_loc3_.length());
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            if(uint(_loc3_[_loc5_].@id) == param1)
            {
               return _loc3_[_loc5_];
            }
            _loc5_++;
         }
         throw new Error("未检索到对应技能id:" + param1);
      }
      
      private static function getTag(param1:XML, param2:String) : XMLList
      {
         return param1.attribute(param2);
      }
      
      public static function hasSkill(param1:uint) : Boolean
      {
         var _loc2_:XML = indexSkillXML(param1);
         return int(_loc2_.@id) != 0;
      }
      
      public static function indexSkillHitTipEffect(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@hitTipEffect);
      }
      
      public static function isDevilFriutSkill(param1:uint) : Boolean
      {
         var _loc2_:int = indexSkillWeight(param1);
         return _loc2_ > 0;
      }
      
      public static function indexSkillWeight(param1:uint) : int
      {
         var _loc2_:XML = indexSkillXML(param1);
         return int(_loc2_.@skillWeight);
      }
      
      public static function indexSkillAddEffectPostion(param1:uint) : int
      {
         var _loc2_:XML = indexSkillXML(param1);
         return int(_loc2_.@attackEffctPosition);
      }
      
      public static function indexSkillDamageRoleAction(param1:uint) : int
      {
         var _loc2_:XML = indexSkillXML(param1);
         return int(_loc2_.@showDamageAction);
      }
      
      public static function indexSkillXML(param1:uint) : XML
      {
         var _loc2_:XML = null;
         if(_skill == null)
         {
            Config.clientDebug && PopUpCenter.alertWin("SkillAndBuffDataManager->前台问题->未初始化skill的XML::bug id : 2012-1-16 11:47:34");
            throw new Error("SkillAndBuffDataManager-- >未初始化skill的XML::bug id : 2012-1-16 11:47:34");
         }
         if(param1 > 0)
         {
            _loc2_ = skillMap[param1];
         }
         else
         {
            _loc2_ = <skill id="0" modelName="" name="" icon="" mpostionType="" distancePath="" actionid="" skillEffect="" fullScreen="" attackEffct="" hitEffct="" showDamageAction="" skipAble="" isFix="" effectOder="" meffectType="" mattackNumberType="" des="" functionWay="" class="" magicCost="" range="" isComplexSkill="" skillRangeImg=""/>;
         }
         if(Config.clientDebug && _loc2_ == null)
         {
            PopUpCenter.alertWin("SkillAndBuffDataManager->未找到指定技能:" + param1);
         }
         return _loc2_;
      }
      
      public static function indexSkillName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@name);
      }
      
      public static function indexSkillAttackName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@attackEffct);
      }
      
      public static function indexSkillHitName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@hitEffct);
      }
      
      public static function indexSkillUnderHitName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@underHitEffect);
      }
      
      public static function indexSkillDes(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@des);
      }
      
      public static function indexSkillRangeImg(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@skillRangeImg);
      }
      
      public static function indexSkillTip(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@skillTip);
      }
      
      public static function indexSkillIconName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@icon);
      }
      
      public static function indexRemoteSkillActionName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(_loc2_.@distancePath);
      }
      
      public static function indexSkillActionPotion(param1:uint) : uint
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:String = String(getTag(_loc2_,"mpostionType"));
         if(_loc3_ != "")
         {
            return uint(_loc3_);
         }
         return 0;
      }
      
      public static function indexSkillSongActionName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(getTag(_loc2_,"mpostionType"));
      }
      
      public static function indexSkillIsComplex(param1:uint) : Boolean
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:uint = uint(getTag(_loc2_,"isComplexSkill"));
         return _loc3_ > 0;
      }
      
      public static function indexSkillWillSkipSpace(param1:uint) : Boolean
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:uint = uint(getTag(_loc2_,"skipAble"));
         return _loc3_ == 1;
      }
      
      public static function indexSkillIsFixSkill(param1:uint) : Boolean
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:uint = uint(getTag(_loc2_,"isFix"));
         return _loc3_ == 1;
      }
      
      public static function indexSkillIsFullScreenSkill(param1:uint) : Boolean
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:uint = uint(getTag(_loc2_,"fullScreen"));
         return _loc3_ == 1;
      }
      
      public static function indexSkillPlayCommand(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(getTag(_loc2_,"effectOder"));
      }
      
      public static function indexSkillMagicAttackType(param1:uint) : uint
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:String = String(getTag(_loc2_,"meffectType"));
         if(Boolean(_loc3_) && _loc3_ != "")
         {
            return uint(_loc3_);
         }
         return 0;
      }
      
      public static function indexSkillMagicAttackNumberType(param1:uint) : uint
      {
         var _loc2_:XML = indexSkillXML(param1);
         return uint(getTag(_loc2_,"mattackNumberType"));
      }
      
      public static function indexSkillType(param1:uint) : uint
      {
         var _loc2_:XML = indexSkillXML(param1);
         return int(getTag(_loc2_,"functionWay"));
      }
      
      public static function indexSkillFireUpEffectName(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         return String(getTag(_loc2_,"skillEffect"));
      }
      
      public static function indexRageSkillType(param1:uint) : uint
      {
         var _loc2_:XML = indexSkillXML(param1);
         return int(getTag(_loc2_,"Ragetype"));
      }
      
      public static function isLinkEletric(param1:uint) : Boolean
      {
         return indexRageSkillType(param1) == 3;
      }
      
      public static function skillNeedRemove(param1:uint) : Boolean
      {
         var _loc2_:uint = indexSkillActionPotion(param1);
         if(_loc2_ == 1 || _loc2_ == 3 || _loc2_ == 5 || _loc2_ == 6 || _loc2_ == 10)
         {
            return true;
         }
         return false;
      }
      
      public static function indexPlayerUnderAttackAction(param1:uint) : String
      {
         var _loc2_:XML = indexSkillXML(param1);
         var _loc3_:uint = uint(getTag(_loc2_,"showDamageAction"));
         if(_loc3_ == 1)
         {
            return "beAttack";
         }
         return "";
      }
      
      public static function hasBuff(param1:uint) : Boolean
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         return int(_loc2_.@id) != 0;
      }
      
      public static function indexBuffHitTipEffect(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         return String(_loc2_.@hitTipEffect);
      }
      
      public static function indexBuffXMLList(param1:uint) : XML
      {
         if(_buff == null)
         {
            Config.clientDebug && PopUpCenter.alertWin("SkillAndBuffDataManager->前台问题->未初始化buff的XML::bug id : 2012-1-16 11:45:29");
            throw new Error("SkillAndBuffDataManager-- >未初始化buff的XM::bug id : 2012-1-16 11:45:29");
         }
         return buffMap[param1];
      }
      
      public static function indexBuffName(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@name);
         }
         return null;
      }
      
      public static function indexBuffClassName(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@icon);
         }
         return null;
      }
      
      public static function indexBuffDes(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@des);
         }
         return "";
      }
      
      public static function indexBuffDamageClassName(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@damageEff);
         }
         return null;
      }
      
      public static function indexBuffDamageTime(param1:uint) : uint
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return int(_loc2_.@damageTimeType);
         }
         return 0;
      }
      
      public static function indexBuffInfo(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@info);
         }
         return "";
      }
      
      public static function indexBuffsmallIcon(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@smallIcon);
         }
         return "";
      }
      
      public static function indexBuffAddTime(param1:uint) : uint
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@addTimeType);
         }
         return 0;
      }
      
      public static function indexBuffDamagePostion(param1:uint) : uint
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@damagePosition);
         }
         return 0;
      }
      
      public static function indexBuffAddPostion(param1:uint) : uint
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@addPosition);
         }
         return 0;
      }
      
      public static function indexBuffRemoveTime(param1:uint) : uint
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@removeTimeType);
         }
         return 0;
      }
      
      public static function indexBuffAddEffectClassName(param1:uint) : String
      {
         var _loc2_:XML = indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@addEff);
         }
         return null;
      }
      
      public static function iniBuff(param1:XML) : void
      {
         var _loc3_:XML = null;
         _buff = param1;
         buffMap = new Object();
         var _loc2_:int = _buff.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = _buff.children()[_loc4_];
            buffMap[uint(_loc3_.@id)] = _loc3_;
            _loc4_++;
         }
      }
      
      public static function iniSkill(param1:XML) : void
      {
         var _loc3_:XML = null;
         _skill = param1;
         skillMap = new Object();
         var _loc2_:int = _skill.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = _skill.children()[_loc4_];
            skillMap[uint(_loc3_.@id)] = _loc3_;
            _loc4_++;
         }
      }
      
      public function get buff() : XML
      {
         return _buff;
      }
      
      public function get skill() : XML
      {
         return _skill;
      }
   }
}

