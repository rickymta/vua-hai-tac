package partner.mvc.proxy
{
   import game.data.MainData;
   import game.data.group.TrainingHeroData;
   import game.data.user.UserData;
   import game.manager.XmlManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.TrainRoom;
   import game.rooms.framework.templates.Template_TrainRoom;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.time.TimeManager;
   
   public class TrainingHeroDataProxy extends Proxy
   {
      
      public static const NAME:String = "partner.mvc.proxy.TrainingHeroDataProxy";
      
      public var upgradeLvArr:Array;
      
      public function TrainingHeroDataProxy()
      {
         var upgradeStr:String = null;
         var upgradeArr:Array = null;
         var t:int = 0;
         var curArr:Array = null;
         this.upgradeLvArr = [];
         super(NAME);
         upgradeStr = XmlManager.trainHeroRoomXml.children().(@id == 3).attribute("upgrade");
         upgradeArr = upgradeStr.split(",");
         t = 0;
         while(t < upgradeArr.length)
         {
            curArr = String(upgradeArr[t]).split("|");
            this.upgradeLvArr.push(curArr);
            t++;
         }
      }
      
      public function getRapidByGoldNeedGold() : int
      {
         var _loc1_:Template_TrainRoom = Template_TrainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM).templete);
         return (_loc1_.basegold_num + _loc1_.growgold_num * MainData.getInstance().trainHeroGroup.rapid_times) * 10;
      }
      
      public function getRapidGetExp() : int
      {
         var _loc1_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         var _loc2_:Template_TrainRoom = Template_TrainRoom(_loc1_.templete);
         return _loc2_.rapid_getExpBase * _loc1_.level;
      }
      
      public function getRapidNeedExperence(param1:int = 1) : int
      {
         var _loc2_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc2_.rapidNeedExperence * _loc2_.level * param1;
      }
      
      public function removeCDNeedGold() : int
      {
         var _loc1_:Template_TrainRoom = Template_TrainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM).templete);
         var _loc2_:int = MainData.getInstance().trainHeroGroup.cd_time - TimeManager.getInstance().getTime() / 1000;
         return Math.ceil(_loc2_ / _loc1_.timepergold);
      }
      
      public function addCDTime(param1:int = 1) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Template_TrainRoom = Template_TrainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM).templete);
         var _loc3_:int = MainData.getInstance().trainHeroGroup.cd_time - int(TimeManager.getInstance().getTime() / 1000);
         var _loc4_:int = _loc2_.growCD_num * param1;
         if(_loc3_ <= 0)
         {
            MainData.getInstance().trainHeroGroup.cd_time = int(TimeManager.getInstance().getTime() / 1000) + _loc4_;
         }
         else
         {
            MainData.getInstance().trainHeroGroup.cd_time = MainData.getInstance().trainHeroGroup.cd_time + _loc4_;
         }
         if(MainData.getInstance().trainHeroGroup.cd_upgrade == 0)
         {
            if(_loc3_ + _loc4_ >= _loc2_.maxCD_num)
            {
               MainData.getInstance().trainHeroGroup.cd_status = "B";
            }
         }
         else
         {
            _loc5_ = this.getGradeMaxCD_num();
            if(_loc3_ + _loc4_ >= _loc5_)
            {
               MainData.getInstance().trainHeroGroup.cd_status = "B";
            }
         }
      }
      
      public function getGradeMaxCD_num() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(MainData.getInstance().trainHeroGroup.cd_upgrade);
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < this.upgradeLvArr.length)
         {
            _loc3_.push(int(this.upgradeLvArr[_loc4_][0]));
            _loc4_++;
         }
         var _loc5_:int = _loc3_.indexOf(_loc2_);
         return int(this.upgradeLvArr[_loc5_][2]);
      }
      
      public function getCDTime() : int
      {
         return MainData.getInstance().trainHeroGroup.cd_time;
      }
      
      public function canRapid() : Boolean
      {
         return !MainData.getInstance().trainHeroGroup.isFreeze();
      }
      
      public function getRapidTenCanRapidNum() : int
      {
         var _loc4_:int = 0;
         var _loc1_:Template_TrainRoom = Template_TrainRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM).templete);
         var _loc2_:int = MainData.getInstance().trainHeroGroup.cd_time - int(TimeManager.getInstance().getTime() / 1000);
         var _loc3_:int = 0;
         if(MainData.getInstance().trainHeroGroup.cd_upgrade == 0)
         {
            _loc3_ = Math.ceil((_loc1_.maxCD_num - _loc2_) / _loc1_.growCD_num);
         }
         else
         {
            _loc4_ = this.getGradeMaxCD_num();
            _loc3_ = Math.ceil((_loc4_ - _loc2_) / _loc1_.growCD_num);
         }
         if(_loc3_ < 10)
         {
            return _loc3_;
         }
         return 10;
      }
      
      public function hasEnoughGold() : Boolean
      {
         return Boolean(MainData.getInstance().userData.gold_num >= this.getRapidByGoldNeedGold());
      }
      
      public function hasEnoughExperence(param1:int = 1) : Boolean
      {
         var _loc2_:int = this.getRapidNeedExperence(param1);
         return Boolean(MainData.getInstance().userData.experience_num >= _loc2_);
      }
      
      public function getHeroLvByID(param1:int) : int
      {
         return MainData.getInstance().groupData.getHeroDataByHeroID(param1).level;
      }
      
      public function getUserLv() : int
      {
         return MainData.getInstance().groupData.roleModle.level;
      }
      
      public function getUserGold() : Number
      {
         return MainData.getInstance().userData.gold_num;
      }
      
      public function getUserBelly() : Number
      {
         return MainData.getInstance().userData.belly_num;
      }
      
      public function getCanGoldRapid() : Boolean
      {
         var _loc1_:VIPData = VIPManager.instance.getVIPDataByVIP(this.getUserVIP());
         return _loc1_.heroCanGoldRapid();
      }
      
      public function getHeroOpenTrainNeedGold(param1:int) : int
      {
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         return int(_loc2_.getHeroOpenTrainSlotNeedGold(param1));
      }
      
      public function getUserVIP() : int
      {
         return MainData.getInstance().userData.vip;
      }
      
      public function getCurTrainSlots() : int
      {
         return MainData.getInstance().trainHeroGroup.train_slots;
      }
      
      public function getMaxTrainSlots() : int
      {
         var _loc1_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         return _loc1_.getHeroMaxTrainSlot();
      }
      
      public function getTrainingHeroList() : Array
      {
         return MainData.getInstance().trainHeroGroup.trainHeroList;
      }
      
      public function getHeroList() : Array
      {
         return MainData.getInstance().groupData.list;
      }
      
      public function getModelList() : Array
      {
         var _loc1_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc1_.getUserTrainModelListByVip(MainData.getInstance().userData.vip);
      }
      
      public function getTimeList() : Array
      {
         var _loc1_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc1_.getUserTrainTimeByVIP(MainData.getInstance().userData.vip);
      }
      
      public function updateHeroTrainMode(param1:int, param2:Number, param3:Number, param4:int) : void
      {
         var _loc5_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(param1);
         this.updateTrainHero(_loc5_,param2,param3,param4);
      }
      
      public function heroInTrainList(param1:int) : Boolean
      {
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(param1);
         return Boolean(_loc2_ != null);
      }
      
      public function addTrainHero(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:TrainingHeroData = new TrainingHeroData({"id":param1});
         _loc5_.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(param1);
         this.updateTrainHero(_loc5_,param2,param3,param4);
         MainData.getInstance().trainHeroGroup.addTrainHero(_loc5_);
      }
      
      private function updateTrainHero(param1:TrainingHeroData, param2:Number, param3:int, param4:Number) : void
      {
         var _loc5_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         MainData.getInstance().trainHeroGroup.updateTrainHero(param1,_loc5_.getExpRateByModel(param2),_loc5_.getTrainTimeByTimeModel(param3),param4);
         var _loc6_:UserData = MainData.getInstance().userData;
         var _loc7_:Object = _loc5_.getTrainTimeCostByModel(param3);
         _loc6_.belly_num -= _loc7_.belly;
         _loc6_.gold_num -= _loc7_.gold + _loc5_.getTrainModelCostByModel(param2);
      }
      
      public function getTrainModelNeedGold(param1:int) : int
      {
         var _loc2_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc2_.getTrainModelCostByModel(param1);
      }
      
      public function getTrainTimeNeedBelly(param1:int) : int
      {
         var _loc2_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         var _loc3_:Object = _loc2_.getTrainTimeCostByModel(param1);
         return _loc3_.belly;
      }
      
      public function getTrainTimeNeedGold(param1:int) : int
      {
         var _loc2_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         var _loc3_:Object = _loc2_.getTrainTimeCostByModel(param1);
         return _loc3_.gold;
      }
      
      public function getTrianLastTimeByTime(param1:int) : int
      {
         var _loc2_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc2_.getTrainTimeByTimeModel(param1);
      }
      
      public function getHeroTrainModelName(param1:int) : String
      {
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(param1);
         if(_loc2_)
         {
            return _loc2_.getCurTrainModelName();
         }
         return "";
      }
      
      public function getHeroTranMode(param1:int) : int
      {
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(param1);
         var _loc3_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         if(_loc2_)
         {
            return _loc3_.getTrainModelByTrainRate(_loc2_.train_mode);
         }
         return 0;
      }
      
      public function getExpRateByModel(param1:int) : String
      {
         var _loc2_:TrainRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRAIN_ROOM) as TrainRoom;
         return _loc2_.getExpRateByModel(param1) * 100 + "%";
      }
      
      public function getHeroTrainTime(param1:int) : Number
      {
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(param1);
         if(_loc2_)
         {
            return _loc2_.train_last_time / 3600;
         }
         return 0;
      }
   }
}

