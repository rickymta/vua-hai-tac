package game.xmlParsers.activity.categoryActivity
{
   import game.Environment;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class BoatChallengeActi extends Activity
   {
      
      public function BoatChallengeActi(param1:XML)
      {
         super(param1);
      }
      
      override public function isShow() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:XML = XmlManager.getXml("worldBoatWar").children()[0];
         var _loc2_:Number = int(_loc1_.@openLimit) * 1000;
         var _loc3_:Date = StringToDate.transferOpenTimeToDate();
         var _loc4_:Number = _loc3_.time;
         var _loc5_:Number = TimeManager.getInstance().getTime();
         if(_loc5_ - _loc4_ < _loc2_)
         {
            return false;
         }
         var _loc6_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc7_:int = int(_loc1_.@level);
         if(_loc6_ < _loc7_)
         {
            return false;
         }
         return true;
      }
      
      override public function isActive() : Boolean
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = _data.timeInterval.@time.split(",");
         var _loc3_:String = String(_loc2_[0] + "," + _loc2_[_loc2_.length - 1]);
         if(!checkTime(_loc3_,_loc1_))
         {
            return false;
         }
         var _loc4_:Number = _loc1_.getDay();
         var _loc5_:String = String(_data.timeInterval.@day);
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
      
      public function isApply() : Boolean
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = _data.timeInterval.@time.split(",");
         var _loc3_:String = _loc2_[0];
         var _loc4_:Date = new Date(TimeManager.getInstance().getTime());
         _loc4_.hours = parseInt(_loc3_.slice(0,2));
         _loc4_.minutes = parseInt(_loc3_.slice(2,4));
         _loc4_.seconds = parseInt(_loc3_.slice(4));
         var _loc5_:Number = _loc4_.time;
         var _loc6_:XML = XmlManager.getXml("worldBoatWar").children()[0];
         var _loc7_:Number = int(_loc6_.@sign.split("|")[1]) * 1000;
         var _loc8_:Number = int(_loc6_.@sign.split("|")[0]) * 1000 + _loc7_;
         var _loc9_:Number = _loc5_ - _loc8_;
         if(_loc1_.time < _loc9_ || _loc1_.time > _loc5_ || Math.abs(_loc5_ - _loc1_.time) <= _loc7_)
         {
            return false;
         }
         var _loc10_:Number = _loc1_.getDay();
         var _loc11_:String = String(_data.timeInterval.@day);
         var _loc12_:Array = [];
         var _loc13_:int = 0;
         while(_loc13_ < _loc11_.length)
         {
            _loc12_.push(Number(_loc11_.charAt(_loc13_)));
            _loc13_++;
         }
         if(_loc12_.indexOf(_loc10_) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function isAssginRoom() : Boolean
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = _data.timeInterval.@time.split(",");
         var _loc3_:String = _loc2_[0];
         var _loc4_:Date = new Date(TimeManager.getInstance().getTime());
         _loc4_.hours = parseInt(_loc3_.slice(0,2));
         _loc4_.minutes = parseInt(_loc3_.slice(2,4));
         _loc4_.seconds = parseInt(_loc3_.slice(4));
         var _loc5_:Number = _loc4_.time;
         var _loc6_:XML = XmlManager.getXml("worldBoatWar").children()[0];
         var _loc7_:Number = int(_loc6_.@sign.split("|")[1]) * 1000;
         if(_loc5_ - _loc1_.time > 0 && _loc5_ - _loc1_.time <= _loc7_)
         {
            return true;
         }
         return false;
      }
      
      public function surplusFickerOpenTime() : Number
      {
         var _loc17_:String = null;
         var _loc18_:Date = null;
         if(this.isApply() || this.isAssginRoom() || this.isActive())
         {
            return Number.MAX_VALUE;
         }
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Number = Number.MAX_VALUE - 1000;
         var _loc3_:Number = 0;
         var _loc4_:Number = _loc1_.getDay();
         var _loc5_:String = String(_data.timeInterval.@day);
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_.push(Number(_loc5_.charAt(_loc7_)));
            _loc7_++;
         }
         if(_loc6_.indexOf(_loc4_) == -1)
         {
            return Number.MAX_VALUE;
         }
         var _loc8_:Array = _data.timeInterval.@time.split(",");
         var _loc9_:String = String(_loc8_[0] + "," + _loc8_[_loc8_.length - 1]);
         var _loc10_:Array = _loc9_.split(",");
         var _loc11_:int = int(_loc10_.length);
         var _loc12_:int = 0;
         while(_loc12_ < _loc11_)
         {
            _loc17_ = _loc10_[_loc12_];
            _loc18_ = new Date(TimeManager.getInstance().getTime());
            _loc18_.hours = parseInt(_loc17_.slice(0,2));
            _loc18_.minutes = parseInt(_loc17_.slice(2,4));
            _loc18_.seconds = parseInt(_loc17_.slice(4));
            _loc10_[_loc12_] = _loc18_;
            _loc12_++;
         }
         var _loc13_:XML = XmlManager.getXml("worldBoatWar").children()[0];
         var _loc14_:Number = int(_loc13_.@sign.split("|")[0]) * 1000;
         var _loc15_:Number = int(_loc13_.@sign.split("|")[1]) * 1000;
         var _loc16_:Number = (_loc10_[0] as Date).time - (_loc14_ + _loc15_);
         _loc3_ = _loc16_ + offSet - _loc1_.time;
         if(_loc3_ > 0 && _loc3_ < _loc2_)
         {
            _loc2_ = _loc3_;
         }
         return _loc2_ + 1000;
      }
      
      public function surplusFlickerTime() : Number
      {
         var _loc11_:String = null;
         var _loc12_:Date = null;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         if(!this.isApply() || !this.isAssginRoom() || !this.isActive())
         {
            return 0;
         }
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = _data.timeInterval.@time.split(",");
         var _loc3_:String = String(_loc2_[0] + "," + _loc2_[_loc2_.length - 1]);
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc11_ = _loc4_[_loc6_];
            _loc12_ = new Date(TimeManager.getInstance().getTime());
            _loc12_.hours = parseInt(_loc11_.slice(0,2));
            _loc12_.minutes = parseInt(_loc11_.slice(2,4));
            _loc12_.seconds = parseInt(_loc11_.slice(4));
            _loc4_[_loc6_] = _loc12_;
            _loc6_++;
         }
         var _loc7_:XML = XmlManager.getXml("worldBoatWar").children()[0];
         var _loc8_:Number = int(_loc7_.@sign.split("|")[0]) * 1000;
         var _loc9_:Number = int(_loc7_.@sign.split("|")[1]) * 1000;
         _loc5_ /= 2;
         var _loc10_:int = 0;
         while(_loc10_ < _loc5_)
         {
            _loc13_ = Number(_loc4_[2 * _loc10_]) - (_loc8_ + _loc9_);
            _loc14_ = Number(_loc4_[2 * _loc10_ + 1]);
            if(_loc13_ + offSet < _loc1_.time && _loc1_.time < _loc14_ + offSet)
            {
               return (_loc14_ + offSet - _loc1_.time) / 1000;
            }
            _loc10_++;
         }
         return 0;
      }
      
      override public function get timeInfo() : String
      {
         var _loc7_:String = null;
         var _loc8_:Date = null;
         var _loc9_:int = 0;
         var _loc1_:Array = String(_data.timeInterval.@time).split(",");
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc7_ = _loc1_[_loc3_];
            _loc8_ = new Date(TimeManager.getInstance().getTime());
            _loc8_.hours = parseInt(_loc7_.slice(0,2));
            _loc8_.minutes = parseInt(_loc7_.slice(2,4)) + offSet / 1000 / 60;
            _loc8_.seconds = parseInt(_loc7_.slice(4));
            _loc1_[_loc3_] = _loc8_;
            _loc3_++;
         }
         var _loc4_:String = String(_data.timeInterval.@day);
         var _loc5_:String = "";
         var _loc6_:int = _loc4_.length;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc9_ = int(_loc4_.charAt(_loc3_));
            _loc5_ += StringUtil.substitute(Globalization.getString("activity.106"),ActivityManager.getDayStr(_loc9_),formatTime(_loc1_[0].hours),formatTime(_loc1_[0].minutes),formatTime(_loc1_[1].hours),formatTime(_loc1_[1].minutes));
            _loc3_++;
         }
         return _loc5_;
      }
      
      override public function surplusOpenTime() : Number
      {
         var _loc13_:String = null;
         var _loc14_:Date = null;
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         if(this.isActive())
         {
            return Number.MAX_VALUE;
         }
         var _loc2_:Number = Number.MAX_VALUE - 1000;
         var _loc3_:Number = 0;
         var _loc4_:Number = _loc1_.getDay();
         var _loc5_:String = String(_data.timeInterval.@day);
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_.push(Number(_loc5_.charAt(_loc7_)));
            _loc7_++;
         }
         if(_loc6_.indexOf(_loc4_) == -1)
         {
            return Number.MAX_VALUE;
         }
         var _loc8_:Array = _data.timeInterval.@time.split(",");
         var _loc9_:String = String(_loc8_[0] + "," + _loc8_[_loc8_.length - 1]);
         var _loc10_:Array = _loc9_.split(",");
         var _loc11_:int = int(_loc10_.length);
         var _loc12_:int = 0;
         while(_loc12_ < _loc11_)
         {
            _loc13_ = _loc10_[_loc12_];
            _loc14_ = new Date(TimeManager.getInstance().getTime());
            _loc14_.hours = parseInt(_loc13_.slice(0,2));
            _loc14_.minutes = parseInt(_loc13_.slice(2,4));
            _loc14_.seconds = parseInt(_loc13_.slice(4));
            _loc10_[_loc12_] = _loc14_;
            _loc12_++;
         }
         _loc3_ = (_loc10_[0] as Date).time + offSet - _loc1_.time;
         if(_loc3_ > 0 && _loc3_ < _loc2_)
         {
            _loc2_ = _loc3_;
         }
         return _loc2_ + 1000;
      }
      
      override public function surplusTime() : Number
      {
         var _loc8_:String = null;
         var _loc9_:Date = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         if(!this.isActive())
         {
            return 0;
         }
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Array = _data.timeInterval.@time.split(",");
         var _loc3_:String = String(_loc2_[0] + "," + _loc2_[_loc2_.length - 1]);
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = _loc4_[_loc6_];
            _loc9_ = new Date(TimeManager.getInstance().getTime());
            _loc9_.hours = parseInt(_loc8_.slice(0,2));
            _loc9_.minutes = parseInt(_loc8_.slice(2,4));
            _loc9_.seconds = parseInt(_loc8_.slice(4));
            _loc4_[_loc6_] = _loc9_;
            _loc6_++;
         }
         _loc5_ = length / 2;
         var _loc7_:int = 0;
         while(_loc7_ < length)
         {
            _loc10_ = Number(_loc4_[2 * _loc7_]);
            _loc11_ = Number(_loc4_[2 * _loc7_ + 1]);
            if(_loc10_ + offSet < _loc1_.time && _loc1_.time < _loc11_ + offSet)
            {
               return (_loc11_ + offSet - _loc1_.time) / 1000;
            }
            _loc7_++;
         }
         return 0;
      }
      
      public function isShowEffect() : Boolean
      {
         if(this.isApply() || this.isAssginRoom() || this.isActive())
         {
            return true;
         }
         return false;
      }
   }
}

