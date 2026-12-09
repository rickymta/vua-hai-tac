package game.xmlParsers.battle
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.manager.UrlManager;
   import mmo.ui.control.PopUpCenter;
   
   public class BattleConfigerXMLManager
   {
      
      private static var _backGroundImage:XML;
      
      private static var _roleMoedel:XML;
      
      private static var _backGroundImgNumber:uint = 0;
      
      private static var _backGroundImageMap:Dictionary = new Dictionary();
      
      public function BattleConfigerXMLManager()
      {
         super();
      }
      
      public static function get backGroundImage() : XML
      {
         return _backGroundImage;
      }
      
      public static function inibackGroundImageXML(param1:XML) : void
      {
         var _loc2_:XMLList = null;
         var _loc3_:int = 0;
         _backGroundImage = param1;
         if(_backGroundImage)
         {
            _loc2_ = _backGroundImage.children();
            _backGroundImgNumber = _loc2_.length();
            _loc3_ = 0;
            while(_loc3_ < _backGroundImgNumber)
            {
               _backGroundImageMap[int(_loc2_[_loc3_].@id)] = _loc2_[_loc3_];
               _loc3_++;
            }
         }
      }
      
      public static function iniBattleRoleConfigXML(param1:XML) : void
      {
         _roleMoedel = param1;
      }
      
      private static function indexRoleData(param1:String, param2:XML) : XML
      {
         var _loc3_:XMLList = param2.children();
         var _loc4_:uint = uint(_loc3_.length());
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            if(String(_loc3_[_loc5_].@id) == param1)
            {
               return _loc3_[_loc5_];
            }
            _loc5_++;
         }
         PopUpCenter.alertWin("BattleConfiger->未检美工素材模型xml" + param1 + "::bug id : 2012-1-16 14:43:26");
         return null;
      }
      
      public static function isMovieClipAnimationOfRole(param1:String) : Boolean
      {
         var _loc2_:XML = indexRoleModelXML(param1);
         return Boolean(int(_loc2_.@isMovieClipAnimation));
      }
      
      public static function isRoleAnimation(param1:String) : Boolean
      {
         if(param1 != null)
         {
            if(param1.indexOf("_stand") > 0 || param1.indexOf("_block") > 0 || param1.indexOf("_attacks") > 0 || param1.indexOf("_rageSkill") > 0 || param1.indexOf("_shan") > 0 || param1.indexOf("_beAttack") > 0 || param1.indexOf("_jump") > 0)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function indexPlayerAttackRemotePoint(param1:String) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleModelXML(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.@heartPoint))
         {
            _loc4_ = _loc2_.@attack;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
      
      public static function indexPlayerRageSkillRemotePoint(param1:String) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleModelXML(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.@heartPoint))
         {
            _loc4_ = _loc2_.@rageSkill;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
      
      public static function indexPlayerHeartPoint(param1:String) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleModelXML(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.@heartPoint))
         {
            _loc4_ = _loc2_.@heartPoint;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
      
      public static function indexPlayerHeadPoint(param1:String) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleModelXML(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.@headPoint))
         {
            _loc4_ = _loc2_.@headPoint;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
      
      public static function indexRoleModelXML(param1:String) : XML
      {
         return indexRoleData(param1,_roleMoedel);
      }
      
      public static function indexPlayerRageAttackPoint(param1:uint) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleModelXML(param1.toString());
         if(Boolean(_loc2_) && Boolean(_loc2_.@attack1))
         {
            _loc4_ = _loc2_.@rageSkill;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
      
      public static function indexPlayerSimpleAttackPoint(param1:uint) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleModelXML(param1.toString());
         if(Boolean(_loc2_) && Boolean(_loc2_.@attack1))
         {
            _loc4_ = _loc2_.@attack1;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
      
      public static function getBackGroundPathByid(param1:uint) : String
      {
         var _loc2_:XML = _backGroundImageMap[param1];
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc3_ = String(_loc2_.@path);
         }
         return _loc3_;
      }
      
      public static function getAllBackGroundPath() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in _backGroundImageMap)
         {
            _loc1_.push(UrlManager.getBattleBackGroundImgUrl(String(_backGroundImageMap[_loc2_].@path)));
         }
         return _loc1_;
      }
      
      public static function get backGroundImgNumber() : uint
      {
         return _backGroundImgNumber;
      }
      
      public static function get roleMoedel() : XML
      {
         return _roleMoedel;
      }
   }
}

