package manager
{
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import game.data.group.HeroDataUtil;
   import mmo.ui.control.PopUpCenter;
   
   public class ConfigerManagerOfTW extends EventDispatcher
   {
      
      private static var _instance:ConfigerManagerOfTW;
      
      public static var mode:String = MODE_DEBUG;
      
      public static const MODE_RELEASE:String = "MODE_RELEASE";
      
      public static const MODE_DEBUG:String = "MODE_DEBUG";
      
      public var buff:XML;
      
      public var skill:XML;
      
      public var roleMoedel:XML;
      
      public var animation:XML;
      
      public var backGroundImage:XML;
      
      public var requireSource:XML;
      
      public function ConfigerManagerOfTW()
      {
         super();
      }
      
      public static function get instance() : ConfigerManagerOfTW
      {
         if(!_instance)
         {
            _instance = new ConfigerManagerOfTW();
         }
         return _instance;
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
         PopUpCenter.alertWin("BattleConfiger->未检美工素材模型xml::bug id : 2012-1-16 14:43:26");
         return null;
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
      
      public function indexBuffClassName(param1:uint) : String
      {
         var _loc2_:XML = this.indexBuffXMLList(param1);
         if(_loc2_)
         {
            return String(_loc2_.@icon);
         }
         return null;
      }
      
      public function indexBuffXMLList(param1:uint) : XML
      {
         return index(param1,this.buff);
      }
      
      public function getRoleMaterialid(param1:uint) : String
      {
         var _loc2_:String = HeroDataUtil.uintToStringFormat(param1);
         return HeroDataUtil.getHeroModelid(HeroDataUtil.stringToUintFormat(_loc2_));
      }
      
      public function indexPlayerHeartPoint(param1:String) : Point
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc2_:XML = indexRoleData(param1,this.roleMoedel);
         if(Boolean(_loc2_) && Boolean(_loc2_.@heartPoint))
         {
            _loc4_ = _loc2_.@heartPoint;
            _loc5_ = _loc4_.split(",");
            _loc3_ = new Point(_loc5_[0],_loc5_[1]);
         }
         return _loc3_;
      }
   }
}

