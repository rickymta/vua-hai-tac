package game.modules.pirateArena
{
   import game.manager.XmlManager;
   import util.time.TimeManager;
   
   public class PirateArenaManager
   {
      
      private static var _instance:PirateArenaManager;
      
      public static var _InspireLevel:int;
      
      public static var creditsList:Array = [];
      
      public static var winstreakList:Array = [];
      
      public static var myRankIntegralNum:Number = 0;
      
      public static var mySuccessRankNum:Number = 0;
      
      public static var myRankIntegral:Number = 0;
      
      public static var myRyNum:Number = 0;
      
      public static var mySuccessNum:Number = 0;
      
      public static var myKillNum:Number = 0;
      
      public static var overRyNum:Number = 0;
      
      public static var isAutoAttack:Boolean = false;
      
      public var pirateArenaUid:int;
      
      public function PirateArenaManager()
      {
         super();
         this.getStartTime();
         this.getEndTime();
         this.returnIsOk();
      }
      
      public static function get instance() : PirateArenaManager
      {
         if(!_instance)
         {
            _instance = new PirateArenaManager();
         }
         return _instance;
      }
      
      public function getStartTime() : Number
      {
         var _loc7_:Array = null;
         var _loc1_:Number = 0;
         var _loc2_:Number = XmlManager.arena.elements().@prepareTime / 60;
         var _loc3_:Array = String(XmlManager.arena.elements().@openTime).split(",");
         var _loc4_:Object = null;
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc6_].toString().split("|");
            if(_loc5_.day == int(_loc7_[0]))
            {
               _loc4_ = new Object();
               _loc4_.hours = int(_loc7_[1].toString().slice(0,2));
               _loc4_.minutes = int(_loc7_[1].toString().slice(2,4));
               _loc4_.seconds = int(_loc7_[1].toString().substr(4,2));
               _loc4_.minutes += _loc2_;
               if(_loc4_.minutes / 60 >= 1)
               {
                  _loc4_.hours += int(_loc4_.minutes / 60);
                  _loc4_.minutes -= int(_loc4_.minutes / 60) * 60;
               }
               break;
            }
            _loc6_++;
         }
         if(_loc4_ != null)
         {
            _loc5_ = new Date(TimeManager.getInstance().getTime());
            _loc1_ = (_loc4_.hours - _loc5_.hours) * 60 * 60 + (_loc4_.minutes - _loc5_.minutes) * 60 + (_loc4_.seconds - _loc5_.seconds);
         }
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function getEndTime() : Number
      {
         var _loc7_:Array = null;
         var _loc1_:Number = 0;
         var _loc2_:Number = XmlManager.arena.elements().@prepareTime / 60;
         var _loc3_:Array = String(XmlManager.arena.elements().@openTime).split(",");
         var _loc4_:Object = null;
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc6_].toString().split("|");
            if(_loc5_.day == int(_loc7_[0]))
            {
               _loc4_ = new Object();
               _loc4_.hours = int(_loc7_[2].toString().slice(0,2));
               _loc4_.minutes = int(_loc7_[2].toString().slice(2,4));
               _loc4_.seconds = int(_loc7_[2].toString().substr(4,2));
               break;
            }
            _loc6_++;
         }
         if(_loc4_ != null)
         {
            _loc5_ = new Date(TimeManager.getInstance().getTime());
            _loc1_ = (_loc4_.hours - _loc5_.hours) * 60 * 60 + (_loc4_.minutes - _loc5_.minutes) * 60 + (_loc4_.seconds - _loc5_.seconds);
            if(_loc1_ < 0)
            {
               _loc1_ = 0;
            }
         }
         return _loc1_;
      }
      
      public function returnIsOk() : Boolean
      {
         var _loc10_:Array = null;
         var _loc1_:Boolean = false;
         var _loc2_:Number = 0;
         var _loc3_:XML = XmlManager.getXml("arena").children()[0];
         var _loc4_:Number = int(_loc3_.@prepareTime) / 60;
         var _loc5_:Array = String(_loc3_.@openTime).split(",");
         var _loc6_:Object = null;
         var _loc7_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc8_:int = int(_loc5_.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            _loc10_ = _loc5_[_loc9_].toString().split("|");
            if(_loc7_.day == int(_loc10_[0]))
            {
               _loc6_ = {};
               _loc6_.hours = int(_loc10_[1].toString().slice(0,2));
               _loc6_.minutes = int(_loc10_[1].toString().slice(2,4));
               _loc6_.seconds = int(_loc10_[1].toString().substr(4,2));
               _loc6_.minutes += _loc4_;
               if(_loc6_.minutes / 60 >= 1)
               {
                  _loc6_.hours += int(_loc6_.minutes / 60);
                  _loc6_.minutes -= int(_loc6_.minutes / 60) * 60;
               }
               break;
            }
            _loc9_++;
         }
         if(_loc6_ != null)
         {
            _loc2_ = (_loc6_.hours - _loc7_.hours) * 60 * 60 + (_loc6_.minutes - _loc7_.minutes) * 60 + (_loc6_.seconds - _loc7_.seconds);
            if(_loc2_ <= 0 && this.getEndTime() > 0)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      public function returnIsOver() : Boolean
      {
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:Number = XmlManager.arena.elements().@prepareTime / 60;
         var _loc3_:Array = String(XmlManager.arena.elements().@openTime).split(",");
         var _loc4_:Object = null;
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc6_].toString().split("|");
            if(_loc5_.day == int(_loc7_[0]))
            {
               _loc4_ = new Object();
               _loc4_.hours = int(_loc7_[2].toString().slice(0,2));
               _loc4_.minutes = int(_loc7_[2].toString().slice(2,4));
               _loc4_.seconds = int(_loc7_[2].toString().substr(4,2));
               break;
            }
            _loc6_++;
         }
         if(_loc4_ != null)
         {
            _loc5_ = TimeManager.setTimezoneOffset(TimeManager.getInstance().getTime());
            _loc8_ = (_loc4_.hours - _loc5_.hours) * 60 * 60 + (_loc4_.minutes - _loc5_.minutes) * 60 + (_loc4_.seconds - _loc5_.seconds);
            if(_loc8_ < 0)
            {
               _loc1_ = true;
            }
         }
         else
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
   }
}

