package game.modules.elves.manager
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import util.time.TimeManager;
   
   public class ElvesManager
   {
      
      private static var _instance:ElvesManager = null;
      
      private var _ordTime:Number;
      
      private var _fishTime:Number;
      
      private var _treasureTime:Number;
      
      private var _faceTime:Number;
      
      private var timer:Timer;
      
      private var _exp:int;
      
      private var _current_mode:int;
      
      private var _levelExp:int;
      
      public function ElvesManager(param1:Singleton)
      {
         super();
      }
      
      public static function getInstance() : ElvesManager
      {
         return _instance = _instance || new ElvesManager(new Singleton());
      }
      
      public function get current_mode() : int
      {
         return this._current_mode;
      }
      
      public function set current_mode(param1:int) : void
      {
         this._current_mode = param1;
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function set exp(param1:int) : void
      {
         this._exp = param1;
      }
      
      public function getNextLevelNeedExp() : int
      {
         return XmlManager.elves_level.elves_level.(@level == level + 1).@exp;
      }
      
      public function get level() : int
      {
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:XMLList = XmlManager.elves_level.elves_level;
         var _loc3_:int = 0;
         this._levelExp = this.exp;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length())
         {
            _loc5_ = this._levelExp - int(XML(_loc2_[_loc4_]).@exp);
            if(_loc5_ < 0)
            {
               break;
            }
            this._levelExp -= int(XML(_loc2_[_loc4_]).@exp);
            _loc1_ = ++_loc3_;
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function get levelExp() : int
      {
         return this._levelExp;
      }
      
      public function isOpenOrd() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Number = this.getOpenOrd();
         return _loc1_ > 0 ? true : false;
      }
      
      public function isOpenFish() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Number = this.getOpenFish();
         return _loc1_ > 0 ? true : false;
      }
      
      public function isOpenTreasure() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Number = this.getOpenTreasure();
         return _loc1_ > 0 ? true : false;
      }
      
      public function isOpenFace() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Number = this.getOpenFace();
         return _loc1_ > 0 ? true : false;
      }
      
      public function getOpenOrd() : Number
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = this._ordTime - _loc1_;
         return _loc2_ < 0 ? 0 : _loc2_;
      }
      
      public function getOpenFish() : Number
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = this._fishTime - _loc1_;
         return _loc2_ < 0 ? 0 : _loc2_;
      }
      
      public function getOpenTreasure() : Number
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = this._treasureTime - _loc1_;
         return _loc2_ < 0 ? 0 : _loc2_;
      }
      
      public function getOpenFace() : Number
      {
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = this._faceTime - _loc1_;
         return _loc2_ < 0 ? 0 : _loc2_;
      }
      
      public function set ordTime(param1:Number) : void
      {
         this._ordTime = param1;
      }
      
      public function set fishTime(param1:Number) : void
      {
         this._fishTime = param1;
      }
      
      public function set treasureTime(param1:Number) : void
      {
         this._treasureTime = param1;
      }
      
      public function set faceTime(param1:Number) : void
      {
         this._faceTime = param1;
      }
      
      public function setPanelDate() : void
      {
         var _loc1_:Number = this.getMinTime();
         if(_loc1_ > 5000000)
         {
            _loc1_ = 5000000;
         }
         if(this.timer)
         {
            if(_loc1_ > 0)
            {
               this.timer.delay = _loc1_;
               this.timer.start();
            }
         }
         else if(_loc1_ > 0)
         {
            this.timer = new Timer(_loc1_);
            this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
            this.timer.start();
         }
         AppFacade.instance.sendNotification(NoticeConst.ELVES_SETSTATE,this.isAllClose());
      }
      
      public function getMinTime() : Number
      {
         var _loc1_:Number = Number.MAX_VALUE;
         if(this.isOpenOrd())
         {
            _loc1_ = this.getOpenOrd();
         }
         if(this.isOpenFish())
         {
            if(_loc1_ > this.getOpenFish())
            {
               _loc1_ = this.getOpenFish();
            }
         }
         if(this.isOpenTreasure())
         {
            if(_loc1_ > this.getOpenTreasure())
            {
               _loc1_ = this.getOpenTreasure();
            }
         }
         if(this.isOpenFace())
         {
            if(_loc1_ > this.getOpenFace())
            {
               _loc1_ = this.getOpenFace();
            }
         }
         if(_loc1_ == Number.MAX_VALUE)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      private function isAllClose() : Boolean
      {
         if(!this.isOpenFish() && !this.isOpenOrd() && !this.isOpenTreasure() && !this.isOpenFace())
         {
            return true;
         }
         return false;
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         this.setPanelDate();
      }
      
      public function isFirstDay() : Boolean
      {
         var dayExp:int = 0;
         if(this.isOpenOrd())
         {
            dayExp += int(XmlManager.elves_function.elves_function.(@id == "1")[0].@exp);
         }
         if(this.isOpenFish())
         {
            dayExp += int(XmlManager.elves_function.elves_function.(@id == "2")[0].@exp);
         }
         if(this.isOpenTreasure())
         {
            dayExp += int(XmlManager.elves_function.elves_function.(@id == "3")[0].@exp);
         }
         if(this.isOpenFace())
         {
            dayExp += int(XmlManager.elves_function.elves_function.(@id == "4")[0].@exp);
         }
         if(this.isOpenNewPic(this.level))
         {
            if(this.levelExp < dayExp)
            {
               return true;
            }
         }
         return false;
      }
      
      private function isOpenNewPic(param1:int) : Boolean
      {
         var level:int = param1;
         if(XmlManager.elves_level.elves_level.(@level == level)[0].@picture != "" && XmlManager.elves_level.elves_level.(@level == level)[0].@level != "1")
         {
            return true;
         }
         return false;
      }
      
      public function getAllPic() : XMLList
      {
         var xmlList:XMLList = null;
         xmlList = XmlManager.elves_level.elves_level.(@level <= level && @picture != "");
         return xmlList;
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
