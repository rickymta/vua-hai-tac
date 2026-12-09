package game.xmlParsers.activity
{
   import game.manager.XmlManager;
   import mmo.Config;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class Activity
   {
      
      protected var _data:XML;
      
      public var offSet:Number = 0;
      
      public function Activity(param1:XML)
      {
         super();
         this._data = param1;
      }
      
      public static function formatTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      public static function transferTime(param1:String) : String
      {
         var _loc6_:String = null;
         var _loc7_:Date = null;
         var _loc2_:Array = param1.split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:String = "";
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_];
            _loc7_ = new Date(TimeManager.getInstance().getTime());
            _loc7_.hours = parseInt(_loc6_.slice(0,2));
            _loc7_.minutes = parseInt(_loc6_.slice(2,4));
            _loc7_.seconds = parseInt(_loc6_.slice(4));
            _loc4_ += formatTime(_loc7_.hours) + ":" + formatTime(_loc7_.minutes);
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function get type() : int
      {
         return int(this._data.config.@type);
      }
      
      public function get name() : String
      {
         return this._data.config.@name;
      }
      
      public function get id() : int
      {
         return int(this._data.config.@id);
      }
      
      public function get titleInfo() : String
      {
         return Globalization.huodongkaiqishijian;
      }
      
      public function get description() : String
      {
         return decodeURIComponent(this._data.config.@description.toString());
      }
      
      public function get icon() : String
      {
         return this._data.config.@icon;
      }
      
      public function get bg() : String
      {
         return this._data.config.@bg;
      }
      
      public function get action() : String
      {
         return this._data.config.@action;
      }
      
      public function get actionID() : String
      {
         return this._data.config.@actionID;
      }
      
      public function get timeInfo() : String
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Date = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         if(this.offSet != 0)
         {
            _loc1_ = String(this._data.timeInterval.@time).split(",");
            _loc2_ = int(_loc1_.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = _loc1_[_loc3_];
               _loc5_ = new Date(TimeManager.getInstance().getTime());
               _loc5_.hours = parseInt(_loc4_.slice(0,2));
               _loc5_.minutes = parseInt(_loc4_.slice(2,4)) + this.offSet / 1000 / 60;
               _loc5_.seconds = parseInt(_loc4_.slice(4));
               _loc1_[_loc3_] = _loc5_;
               _loc3_++;
            }
            _loc3_ = 0;
            if(this.type == ActivityType.BATTLE_GROUND)
            {
               _loc6_ = String(this._data.timeInterval.@day);
               _loc7_ = "";
               while(_loc3_ < _loc6_.length)
               {
                  _loc8_ = int(_loc6_.charAt(_loc3_));
                  _loc7_ += StringUtil.substitute(Globalization.getString("activity.23"),ActivityManager.getDayStr(_loc8_),formatTime(_loc1_[0].hours),formatTime(_loc1_[0].minutes),formatTime(_loc1_[1].hours),formatTime(_loc1_[1].minutes),formatTime(_loc1_[2].hours),formatTime(_loc1_[2].minutes),formatTime(_loc1_[3].hours),formatTime(_loc1_[3].minutes));
                  _loc3_++;
               }
               return _loc7_;
            }
            return Globalization.getString("activity.20") + formatTime(_loc1_[0].hours) + ":" + formatTime(_loc1_[0].minutes) + " - " + formatTime(_loc1_[1].hours) + ":" + formatTime(_loc1_[1].minutes);
         }
         return this._data.config.@timeInfo;
      }
      
      public function isActive() : Boolean
      {
         if(this.type == ActivityType.BATTLE_GROUND)
         {
            return this.pirateIsActive();
         }
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         if(!this.checkYear(this._data.timeInterval.@years,_loc1_.fullYear))
         {
            return false;
         }
         if(!this.checkMonth(this._data.timeInterval.@months,_loc1_.month + 1))
         {
            return false;
         }
         if(!this.checkDate(this._data.timeInterval.@date,_loc1_.date))
         {
            return false;
         }
         if(!this.checkDay(this._data.timeInterval.@day,_loc1_.day))
         {
            return false;
         }
         if(!this.checkTime(this._data.timeInterval.@time,_loc1_))
         {
            return false;
         }
         return true;
      }
      
      public function pirateIsActive() : Boolean
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = this._data.timeInterval.@time.split(",");
         var _loc3_:String = String(_loc2_[0] + "," + _loc2_[_loc2_.length - 1]);
         if(!this.checkTime(_loc3_,_loc1_))
         {
            return false;
         }
         var _loc4_:Number = _loc1_.getDay();
         var _loc5_:String = String(this._data.timeInterval.@day);
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_.push(Number(_loc5_.charAt(_loc7_)));
            _loc7_++;
         }
         if(_loc6_.indexOf(_loc4_) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function isInSecondBattle() : Boolean
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = this._data.timeInterval.@time.split(",");
         var _loc3_:String = String(_loc2_[1] + "," + _loc2_[2]);
         if(!this.checkTime(_loc3_,_loc1_))
         {
            return false;
         }
         return true;
      }
      
      public function secondStartTime() : Number
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = this._data.timeInterval.@time.split(",");
         _loc1_.hours = parseInt(_loc2_[2].slice(0,2));
         _loc1_.minutes = parseInt(_loc2_[2].slice(2,4));
         _loc1_.seconds = parseInt(_loc2_[2].slice(4));
         var _loc3_:Number = _loc1_.getTime();
         return (_loc3_ + this.offSet - TimeManager.getInstance().getTime()) / 1000;
      }
      
      public function checkCardIsCanMatch() : Boolean
      {
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc8_:Array = null;
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Number = _loc1_.getDay();
         _loc2_ = _loc2_ == 0 ? 7 : _loc2_;
         var _loc3_:XMLList = XmlManager.getXml("card_config").card_config;
         var _loc4_:Array = _loc3_.@openTime.split(",");
         for each(_loc6_ in _loc4_)
         {
            _loc8_ = _loc6_.split("|");
            if(Number(_loc8_[0]) == _loc2_)
            {
               _loc5_ = _loc8_;
               break;
            }
         }
         if(_loc5_ == null)
         {
            return false;
         }
         if(_loc5_[1] != 1)
         {
            return false;
         }
         var _loc7_:String = String(_loc5_[2] + "," + _loc5_[3]);
         return this.checkTime(_loc7_,_loc1_);
      }
      
      public function surplusTime() : Number
      {
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc8_:XMLList = null;
         var _loc9_:String = null;
         var _loc10_:Date = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         if(!this.isActive())
         {
            return 0;
         }
         if(this.type == ActivityType.BATTLE_GROUND)
         {
            _loc6_ = this._data.timeInterval.@time.split(",");
            _loc7_ = String(_loc6_[0] + "," + _loc6_[_loc6_.length - 1]);
            _loc2_ = _loc7_.split(",");
         }
         else if(this.type == ActivityType.ROB_MONSTER)
         {
            _loc8_ = XmlManager.getXml("randomboss").randomboss;
            _loc2_ = [_loc8_.@daystarttime,_loc8_.@dayendtime];
         }
         else
         {
            _loc2_ = this._data.timeInterval.@time.split(",");
         }
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc9_ = _loc2_[_loc4_];
            _loc10_ = new Date(TimeManager.getInstance().getTime());
            _loc10_.hours = parseInt(_loc9_.slice(0,2));
            _loc10_.minutes = parseInt(_loc9_.slice(2,4));
            _loc10_.seconds = parseInt(_loc9_.slice(4));
            _loc2_[_loc4_] = _loc10_;
            _loc4_++;
         }
         _loc3_ /= 2;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc11_ = Number(_loc2_[2 * _loc5_]);
            _loc12_ = Number(_loc2_[2 * _loc5_ + 1]);
            if(_loc11_ + this.offSet < _loc1_.time && _loc1_.time < _loc12_ + this.offSet)
            {
               return (_loc12_ + this.offSet - _loc1_.time) / 1000;
            }
            _loc5_++;
         }
         return 0;
      }
      
      public function surplusOpenTime() : Number
      {
         var _loc2_:Array = null;
         var _loc8_:Number = NaN;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:Date = null;
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         if(this.isActive())
         {
            return Number.MAX_VALUE;
         }
         var _loc3_:Number = Number.MAX_VALUE - 1000;
         var _loc4_:Number = 0;
         if(this.type == ActivityType.BATTLE_GROUND)
         {
            _loc8_ = _loc1_.getDay();
            _loc9_ = String(this._data.timeInterval.@day);
            _loc10_ = [];
            _loc11_ = 0;
            while(_loc11_ < _loc9_.length)
            {
               _loc10_.push(Number(_loc9_.charAt(_loc11_)));
               _loc11_++;
            }
            if(_loc10_.indexOf(_loc8_) == -1)
            {
               return Number.MAX_VALUE;
            }
            _loc12_ = this._data.timeInterval.@time.split(",");
            _loc13_ = String(_loc12_[0] + "," + _loc12_[_loc12_.length - 1]);
            _loc2_ = _loc13_.split(",");
         }
         else
         {
            _loc2_ = this._data.timeInterval.@time.split(",");
         }
         var _loc5_:int = int(_loc2_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc14_ = _loc2_[_loc6_];
            _loc15_ = new Date(TimeManager.getInstance().getTime());
            _loc15_.hours = parseInt(_loc14_.slice(0,2));
            _loc15_.minutes = parseInt(_loc14_.slice(2,4));
            _loc15_.seconds = parseInt(_loc14_.slice(4));
            _loc2_[_loc6_] = _loc15_;
            _loc6_++;
         }
         _loc5_ /= 2;
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = Number(_loc2_[2 * _loc7_]) + this.offSet - _loc1_.time;
            if(_loc4_ > 0 && _loc4_ < _loc3_)
            {
               _loc3_ = _loc4_;
            }
            _loc7_++;
         }
         return _loc3_ + 1000;
      }
      
      protected function checkYear(param1:String, param2:Number) : Boolean
      {
         if(param1 == "0")
         {
            return true;
         }
         var _loc3_:Array = param1.split(",");
         return _loc3_.indexOf(param2.toString()) != -1;
      }
      
      protected function checkMonth(param1:String, param2:int) : Boolean
      {
         if(param1 == "0")
         {
            return true;
         }
         var _loc3_:uint = parseInt(param1);
         return _loc3_ == param2;
      }
      
      protected function checkWeeks(param1:String, param2:int) : Boolean
      {
         if(param1 == "0")
         {
            return true;
         }
         var _loc3_:uint = parseInt(param1);
         return _loc3_ == param2;
      }
      
      protected function checkDate(param1:String, param2:int) : Boolean
      {
         if(param1 == "0")
         {
            return true;
         }
         var _loc3_:uint = parseInt(param1);
         return _loc3_ == param2;
      }
      
      protected function checkDay(param1:String, param2:int) : Boolean
      {
         if(param1 == "0")
         {
            return true;
         }
         var _loc3_:uint = parseInt(param1);
         return _loc3_ == param2;
      }
      
      protected function checkOpenOrendTime(param1:String, param2:Date) : Boolean
      {
         var _loc3_:Date = null;
         if(param1 == "0")
         {
            return true;
         }
         var _loc4_:String = param1;
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         _loc5_.hours = parseInt(_loc4_.slice(0,2));
         _loc5_.minutes = parseInt(_loc4_.slice(2,4));
         _loc5_.seconds = parseInt(_loc4_.slice(4));
         _loc3_ = _loc5_;
         if(Number(_loc3_.time) + this.offSet < param2.time)
         {
            return true;
         }
         return false;
      }
      
      protected function checkTime(param1:String, param2:Date) : Boolean
      {
         var _loc7_:String = null;
         var _loc8_:Date = null;
         if(param1 == "0")
         {
            return true;
         }
         var _loc3_:Array = param1.split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc7_ = _loc3_[_loc5_];
            _loc8_ = new Date(TimeManager.getInstance().getTime());
            _loc8_.hours = parseInt(_loc7_.slice(0,2));
            _loc8_.minutes = parseInt(_loc7_.slice(2,4));
            _loc8_.seconds = parseInt(_loc7_.slice(4));
            _loc3_[_loc5_] = _loc8_;
            _loc5_++;
         }
         _loc4_ /= 2;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(Number(_loc3_[2 * _loc6_]) + this.offSet < param2.time && param2.time < Number(_loc3_[2 * _loc6_ + 1]) + this.offSet && Number(_loc3_[2 * _loc6_ + 1]) + this.offSet - Number(param2.time) > 1000)
            {
               return true;
            }
            _loc6_++;
         }
         return false;
      }
      
      protected function isInserverList(param1:Array) : Boolean
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            param1[_loc3_] = int(param1[_loc3_]);
            _loc3_++;
         }
         var _loc4_:int = Config.serverID ? int(Config.serverID.replace("game","")) : 0;
         if(_loc2_ == 0 || param1.indexOf(_loc4_) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function isShow() : Boolean
      {
         return true;
      }
      
      public function isApplyStep() : Boolean
      {
         return false;
      }
   }
}

