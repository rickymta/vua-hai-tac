package pet.mvc.proxy
{
   import game.data.MainData;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.templates.Template_PetRoom;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CabinRoomProxy extends Proxy
   {
      
      public static const NAME:String = "CabinRoomProxy";
      
      public function CabinRoomProxy()
      {
         super(NAME);
      }
      
      public function getLvperKnowPoints() : int
      {
         return Template_PetRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM).templete).LvperKnowPoints;
      }
      
      public function getLockNeedGoldByLockNum(param1:int) : int
      {
         var _loc2_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         return _loc2_.getLockNeedGoldByLockNum(param1);
      }
      
      public function getMaxLockSkillLen() : int
      {
         return VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getLockNum();
      }
      
      public function getPetRebornLv() : int
      {
         return Template_PetRoom(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM).templete).rebornLv;
      }
      
      public function getPetHeritageNeedGold(param1:int) : int
      {
         if(param1 == 0)
         {
            return Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).cost_gold;
         }
         return Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).cost_gold2;
      }
      
      public function getPetHeritageNeedItem(param1:int) : Array
      {
         var _loc2_:String = "";
         if(param1 == 0)
         {
            _loc2_ = Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).costItems_heritage;
         }
         else
         {
            _loc2_ = Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).costItems_heritage2;
         }
         return _loc2_.split("|");
      }
   }
}

