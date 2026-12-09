package game.rooms.framework.rooms
{
   import game.rooms.framework.templates.Template_PetRoom;
   import game.xmlParsers.user.VIPManager;
   
   public class PetRoom extends Room
   {
      
      public function PetRoom(param1:*)
      {
         super(param1);
      }
      
      public function get rapidNeedBelly() : int
      {
         return Template_PetRoom(templete).rapid_needResourceBase[0];
      }
      
      public function get rapidNeedExperence() : int
      {
         return Template_PetRoom(templete).rapid_needResourceBase[1];
      }
      
      public function get rapidNeedGold() : int
      {
         return Template_PetRoom(templete).rapid_needResourceBase[2];
      }
      
      public function getOpenSlotNeedGoldBySlotNum(param1:int, param2:int) : int
      {
         var _loc3_:Array = VIPManager.instance.getVIPDataByVIP(param1).openSlotneed;
         return _loc3_[param2 - Template_PetRoom(templete).initSlots].split("|")[1];
      }
      
      public function getPetTrainSlotNum() : int
      {
         var _loc1_:int = Template_PetRoom(templete).initTrainSlots;
         var _loc2_:uint = 0;
         var _loc3_:int = int(Template_PetRoom(templete).nextTrainSlotneed[_loc2_]);
         while(level >= _loc3_)
         {
            _loc1_ += 1;
            _loc2_++;
            if(!Template_PetRoom(templete).nextTrainSlotneed[_loc2_])
            {
               break;
            }
            _loc3_ = int(Template_PetRoom(templete).nextTrainSlotneed[_loc2_]);
         }
         return _loc1_;
      }
      
      public function getFeedPetFishs() : Array
      {
         return Template_PetRoom(templete).strengthFishitems.split(",");
      }
   }
}

