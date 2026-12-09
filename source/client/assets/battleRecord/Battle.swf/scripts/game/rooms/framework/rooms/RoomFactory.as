package game.rooms.framework.rooms
{
   import game.rooms.RoomManager;
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.interfaces.ICaptainRoomInterface;
   import game.rooms.framework.interfaces.IHospitalRoomInterface;
   import game.rooms.framework.interfaces.IKitchenRoomInterface;
   import game.rooms.framework.interfaces.IPetRoomInterface;
   import game.rooms.framework.interfaces.ITradeRoomInterface;
   import game.rooms.framework.interfaces.ITrainRoomInterface;
   
   public class RoomFactory
   {
      
      public function RoomFactory()
      {
         super();
      }
      
      public static function creatRoom(param1:Object) : Room
      {
         if(!param1)
         {
            return null;
         }
         return _creatItem(param1);
      }
      
      private static function _creatItem(param1:Object) : Room
      {
         var _loc2_:IBasicRoomInterface = RoomManager.instance.getRoomTemplate(param1.id);
         if(_loc2_ is IPetRoomInterface)
         {
            return new PetRoom(param1);
         }
         if(_loc2_ is ICaptainRoomInterface)
         {
            return new CaptainRoom(param1);
         }
         if(_loc2_ is ITrainRoomInterface)
         {
            return new TrainRoom(param1);
         }
         if(_loc2_ is IKitchenRoomInterface)
         {
            return new KitchenRoom(param1);
         }
         if(_loc2_ is ITradeRoomInterface)
         {
            return new TradeRoom(param1);
         }
         if(_loc2_ is IHospitalRoomInterface)
         {
            return new MedicineRoom(param1);
         }
         return new Room(param1);
      }
   }
}

