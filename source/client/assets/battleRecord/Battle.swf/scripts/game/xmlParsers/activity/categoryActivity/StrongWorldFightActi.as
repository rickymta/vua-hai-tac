package game.xmlParsers.activity.categoryActivity
{
   import game.Environment;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.xmlParsers.activity.Activity;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class StrongWorldFightActi extends Activity
   {
      
      public function StrongWorldFightActi(param1:XML)
      {
         super(param1);
      }
      
      override public function isShow() : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc2_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         var _loc3_:Number = ModelUtilities.timeStringToNumber(String(_loc1_.@openLimit));
         if(_loc2_ <= _loc3_)
         {
            _loc4_ = MainData.getInstance().groupData.roleModle.level;
            _loc5_ = int(_loc1_.@levelLimit);
            if(_loc4_ < _loc5_)
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      override public function isActive() : Boolean
      {
         var _loc13_:Array = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         if(!this.isShow())
         {
            return false;
         }
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc2_:Number = _loc1_.getDay();
         var _loc3_:String = String(_data.timeInterval.@day);
         var _loc4_:Array = _loc3_.split(",");
         var _loc5_:String = _loc4_[0];
         var _loc6_:String = _loc4_[1];
         var _loc7_:Array = [];
         var _loc8_:Array = [];
         var _loc9_:int = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc7_.push(Number(_loc5_.charAt(_loc9_)));
            _loc9_++;
         }
         var _loc10_:int = 0;
         while(_loc10_ < _loc6_.length)
         {
            _loc8_.push(Number(_loc6_.charAt(_loc10_)));
            _loc10_++;
         }
         var _loc11_:int = _loc7_.indexOf(_loc2_);
         var _loc12_:int = _loc8_.indexOf(_loc2_);
         if(_loc11_ == 2 || _loc12_ == 2)
         {
            _loc13_ = _data.timeInterval.@time.split(",");
            _loc14_ = String(_loc13_[_loc13_.length - 1]);
            if(checkOpenOrendTime(_loc14_,_loc1_))
            {
               return false;
            }
            return true;
         }
         if(_loc11_ == 0 || _loc12_ == 0)
         {
            _loc13_ = _data.timeInterval.@time.split(",");
            _loc15_ = String(_loc13_[0]);
            if(checkOpenOrendTime(_loc15_,_loc1_))
            {
               return true;
            }
            return false;
         }
         if(_loc11_ != -1 || _loc12_ != -1)
         {
            return true;
         }
         return false;
      }
      
      override public function surplusOpenTime() : Number
      {
         var _loc13_:String = null;
         var _loc14_:Date = null;
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         if(this.isActive() || !this.isShow())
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
   }
}

