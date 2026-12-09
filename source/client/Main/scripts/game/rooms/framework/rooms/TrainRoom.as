package game.rooms.framework.rooms
{
   import game.rooms.framework.templates.Template_TrainRoom;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TrainRoom extends Room
   {
      
      public function TrainRoom(param1:*)
      {
         super(param1);
      }
      
      public function get rapidNeedBelly() : int
      {
         return Template_TrainRoom(templete).rapid_needResourceBase[0];
      }
      
      public function get rapidNeedExperence() : int
      {
         return Template_TrainRoom(templete).rapid_needResourceBase[1];
      }
      
      public function get rapidNeedGold() : int
      {
         return Template_TrainRoom(templete).rapid_needResourceBase[2];
      }
      
      public function getTrainModelNameByModel(param1:int) : String
      {
         var _loc4_:int = 0;
         var _loc2_:Array = Template_TrainRoom(templete).trainLv_name;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = int(_loc2_[_loc3_].split("|")[0]);
            if(_loc4_ == param1)
            {
               break;
            }
            _loc3_++;
         }
         return _loc2_[_loc3_].split("|")[1];
      }
      
      public function getUserTrainModelListByVip(param1:int) : Array
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(param1);
         var _loc3_:Array = _loc2_.hero_trainLv;
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = int(_loc3_[_loc5_]);
            _loc7_ = this.getTrainModelCostByModel(_loc6_);
            _loc4_.push({
               "model":_loc6_,
               "name":this.getTrainModelNameByModel(_loc6_),
               "rate":this.getExpRateByModel(_loc6_),
               "cost":(_loc7_ == 0 ? "" : StringUtil.substitute(Globalization.getString("sign.7"),_loc7_))
            });
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function getUserTrainTimeByVIP(param1:int) : Array
      {
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(param1);
         var _loc3_:Array = _loc2_.hero_trainTime;
         var _loc4_:Array = Template_TrainRoom(templete).trainTimes;
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = int(_loc3_[_loc6_]);
            _loc8_ = this.getTrainTimeCostByModel(_loc7_);
            _loc9_ = int(_loc8_.belly);
            _loc10_ = int(_loc8_.gold);
            _loc5_.push({
               "model":_loc7_,
               "time":_loc4_[_loc7_ - 1],
               "cost":(_loc10_ == 0 ? StringUtil.substitute(Globalization.getString("sign.5"),_loc9_) : StringUtil.substitute(Globalization.getString("sign.7"),_loc10_))
            });
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function getExpRateByModel(param1:int) : Number
      {
         return Template_TrainRoom(templete).expRate_pergrade[param1 - 1] / 10000;
      }
      
      public function getTrainModelByTrainRate(param1:Number) : int
      {
         var _loc2_:Array = Template_TrainRoom(templete).expRate_pergrade;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == param1 * 10000)
            {
               return _loc3_ + 1;
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function getTrainModelCostByModel(param1:int) : int
      {
         return Template_TrainRoom(templete).gold__pergrade[param1 - 1];
      }
      
      public function getTrainTimeCostByModel(param1:int) : Object
      {
         var _loc2_:String = Template_TrainRoom(templete).trainTime_bellyAndGold[param1 - 1];
         var _loc3_:int = int(_loc2_.split("|")[0]);
         var _loc4_:int = int(_loc2_.split("|")[1]);
         return {
            "belly":_loc3_,
            "gold":_loc4_
         };
      }
      
      public function getTrainTimeByTimeModel(param1:int) : int
      {
         return Template_TrainRoom(templete).trainTimes[param1 - 1];
      }
   }
}

