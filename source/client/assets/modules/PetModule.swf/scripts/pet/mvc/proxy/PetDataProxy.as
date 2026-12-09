package pet.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IFishInterface;
   import game.items.framework.items.Fish;
   import game.items.framework.items.Item;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.PetRoom;
   import game.rooms.framework.rooms.Room;
   import game.rooms.framework.templates.Template_PetRoom;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.time.TimeManager;
   
   public class PetDataProxy extends Proxy
   {
      
      public static const NAME:String = "PetDataProxy";
      
      public function PetDataProxy()
      {
         super(NAME);
      }
      
      public function getRapidByGoldNeedGold() : int
      {
         var _loc1_:Template_PetRoom = RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM) as Template_PetRoom;
         return (_loc1_.basegold_num + _loc1_.growgold_num * MainData.getInstance().petGroupData.rapid_times) * 10;
      }
      
      public function getRapidGetExp() : int
      {
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         var _loc2_:Template_PetRoom = RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM) as Template_PetRoom;
         return _loc2_.rapid_getExpBase * _loc1_.level;
      }
      
      public function getRapidNeedExperence() : int
      {
         var _loc1_:PetRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM) as PetRoom;
         return _loc1_.rapidNeedExperence * _loc1_.level;
      }
      
      public function removeCDNeedGold() : int
      {
         var _loc1_:Template_PetRoom = Template_PetRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM).templete);
         var _loc2_:int = MainData.getInstance().petGroupData.cd_time - TimeManager.getInstance().getTime() / 1000;
         return Math.ceil(_loc2_ / _loc1_.timepergold);
      }
      
      public function addCDTime() : void
      {
         var _loc1_:Template_PetRoom = Template_PetRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM).templete);
         var _loc2_:Number = MainData.getInstance().petGroupData.cd_time - int(TimeManager.getInstance().getTime() / 1000);
         if(_loc2_ <= 0)
         {
            MainData.getInstance().petGroupData.cd_time = int(TimeManager.getInstance().getTime() / 1000) + _loc1_.growCD_num;
         }
         else
         {
            MainData.getInstance().petGroupData.cd_time = MainData.getInstance().petGroupData.cd_time + _loc1_.growCD_num;
         }
         _loc2_ = MainData.getInstance().petGroupData.cd_time - int(TimeManager.getInstance().getTime() / 1000);
         if(_loc2_ >= _loc1_.maxCD_num)
         {
            MainData.getInstance().petGroupData.cd_status = "B";
         }
      }
      
      public function getCDTime() : int
      {
         return MainData.getInstance().petGroupData.cd_time;
      }
      
      public function canRapid() : Boolean
      {
         return !MainData.getInstance().petGroupData.isFreeze();
      }
      
      public function hasEnoughGold() : Boolean
      {
         return Boolean(MainData.getInstance().userData.gold_num >= this.getRapidByGoldNeedGold());
      }
      
      public function hasEnoughExperence() : Boolean
      {
         return Boolean(MainData.getInstance().userData.experience_num >= this.getRapidNeedExperence());
      }
      
      public function getPetLv(param1:int) : int
      {
         return MainData.getInstance().petGroupData.getPetDataByPetID(String(param1)).lv;
      }
      
      public function getUserHeroLv() : int
      {
         return MainData.getInstance().groupData.roleModle.level;
      }
      
      public function getCanGoldRapid() : Boolean
      {
         var _loc1_:VIPData = VIPManager.instance.getVIPDataByVIP(this.getUserVIP());
         return _loc1_.petCanGoldRapid();
      }
      
      public function getUserVIP() : int
      {
         return MainData.getInstance().userData.vip;
      }
      
      public function getCurSlots() : int
      {
         return MainData.getInstance().petGroupData.pet_slots;
      }
      
      public function getCurDepotSlots() : int
      {
         return MainData.getInstance().petGroupData.warehouse_slots;
      }
      
      public function getMaxSlots() : int
      {
         var _loc1_:Array = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).openSlotneed;
         return _loc1_.length;
      }
      
      public function getMaxDepotSlots() : int
      {
         return int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).depotSlotOpenNum);
      }
      
      public function getOpenDepotSlotNeedGold() : int
      {
         var _loc1_:int = int(MainData.getInstance().petGroupData.warehouse_slots);
         var _loc2_:Template_PetRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM).templete as Template_PetRoom;
         return int(_loc2_.depot_initOpenGold + (_loc1_ - _loc2_.depot_freeSlotNum) * _loc2_.depot_riseOpenGold);
      }
      
      public function getTrainingPetList() : Array
      {
         return MainData.getInstance().petGroupData.getTrainingPetsData();
      }
      
      public function getTrainSlots() : int
      {
         return MainData.getInstance().petGroupData.train_slots;
      }
      
      public function isTraining(param1:String) : Boolean
      {
         return MainData.getInstance().petGroupData.getPetDataByPetID(param1).train_start_time > 0;
      }
      
      public function getTakePetList() : Array
      {
         return MainData.getInstance().petGroupData.petList.filter(this.filterPetFun);
      }
      
      private function filterPetFun(param1:PetData, param2:int, param3:Array) : Boolean
      {
         return !param1.in_warehouse;
      }
      
      public function getAllPetList() : Array
      {
         return MainData.getInstance().petGroupData.petList;
      }
      
      public function getDepotPetList() : Array
      {
         return MainData.getInstance().petGroupData.petList.filter(this.filterDepotFun);
      }
      
      private function filterDepotFun(param1:PetData, param2:int, param3:Array) : Boolean
      {
         return param1.in_warehouse;
      }
      
      public function getPetDic() : Dictionary
      {
         var _loc1_:Dictionary = new Dictionary();
         var _loc2_:Array = this.getTakePetList();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_[PetData(_loc2_[_loc4_]).id] = _loc2_[_loc4_];
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function createPet() : Object
      {
         return {};
      }
      
      public function getPetOpenTrainNeedGold(param1:int) : int
      {
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         return int(_loc2_.getPetOpenSlotNeedGold(param1));
      }
      
      public function getReinforceFishes() : Array
      {
         var _loc5_:int = 0;
         var _loc6_:IBasicInterface = null;
         var _loc1_:Array = [];
         var _loc2_:Array = PetRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM)).getFeedPetFishs();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(MainData.getInstance().bagData.userBag.numItems(_loc2_[_loc4_]));
            _loc6_ = ItemManager.getInstance().getItemTemplate(_loc2_[_loc4_]);
            _loc1_.push({
               "itemTemplateID":_loc2_[_loc4_],
               "item_num":_loc5_,
               "name":_loc6_.name,
               "info":_loc6_.info
            });
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function getItemNumByTempID(param1:int) : int
      {
         return MainData.getInstance().bagData.userBag.numItems(param1);
      }
      
      public function getFishesByType(param1:int) : Array
      {
         var _loc5_:Item = null;
         var _loc6_:int = 0;
         var _loc2_:Array = MainData.getInstance().bagData.userBag.getItemsByCondition(this.conditionFun);
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         for each(_loc5_ in _loc2_)
         {
            if(Fish(_loc5_).type == param1)
            {
               _loc6_ = _loc3_.indexOf(_loc5_.itemTemplateID);
               if(_loc6_ != -1)
               {
                  _loc4_[_loc6_].item_num += _loc5_.item_num;
               }
               else
               {
                  _loc3_.push(_loc5_.itemTemplateID);
                  _loc4_.push({
                     "itemTemplateID":_loc5_.itemTemplateID,
                     "item_num":_loc5_.item_num,
                     "name":_loc5_.name
                  });
               }
            }
         }
         return _loc4_;
      }
      
      private function conditionFun(param1:Item) : Boolean
      {
         return param1.template is IFishInterface;
      }
   }
}

