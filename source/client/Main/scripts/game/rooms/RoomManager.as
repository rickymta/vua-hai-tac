package game.rooms
{
   import flash.utils.Dictionary;
   import game.rooms.framework.interfaces.IBasicRoomInterface;
   import game.rooms.framework.templates.AbstractRoomTemplate;
   import game.rooms.framework.templates.Template_CaptainRoom;
   import game.rooms.framework.templates.Template_GoldRoom;
   import game.rooms.framework.templates.Template_HospitalRoom;
   import game.rooms.framework.templates.Template_KitchenRoom;
   import game.rooms.framework.templates.Template_PetRoom;
   import game.rooms.framework.templates.Template_SailorRoom;
   import game.rooms.framework.templates.Template_StudyRoom;
   import game.rooms.framework.templates.Template_TradeRoom;
   import game.rooms.framework.templates.Template_TrainRoom;
   
   public class RoomManager
   {
      
      private static var _instance:RoomManager;
      
      private var _instanceMap:Dictionary;
      
      public function RoomManager()
      {
         super();
         this._instanceMap = new Dictionary();
      }
      
      public static function get instance() : RoomManager
      {
         _instance = _instance || new RoomManager();
         return _instance;
      }
      
      public function initRoomData(param1:XML) : void
      {
         this.creatRoomProto(param1.items[0]);
      }
      
      private function creatRoomProto(param1:XML) : void
      {
         var _loc2_:XML = null;
         for each(_loc2_ in param1.children())
         {
            this._instanceMap[int(_loc2_.id)] = this.creatProtoItem(_loc2_);
         }
      }
      
      private function creatProtoItem(param1:XML) : AbstractRoomTemplate
      {
         var _loc2_:AbstractRoomTemplate = this.getTemplete(param1.roomClass);
         _loc2_.xml = param1;
         return _loc2_;
      }
      
      private function getTemplete(param1:int) : AbstractRoomTemplate
      {
         var _loc2_:AbstractRoomTemplate = null;
         switch(param1)
         {
            case RoomsLib.PET_ROOM:
               _loc2_ = new Template_PetRoom();
               break;
            case RoomsLib.CAPTAIN_ROOM:
               _loc2_ = new Template_CaptainRoom();
               break;
            case RoomsLib.TRAIN_ROOM:
               _loc2_ = new Template_TrainRoom();
               break;
            case RoomsLib.KITCHEN_ROOM:
               _loc2_ = new Template_KitchenRoom();
               break;
            case RoomsLib.TRADE_ROOM:
               _loc2_ = new Template_TradeRoom();
               break;
            case RoomsLib.STUDY_ROOM:
               _loc2_ = new Template_StudyRoom();
               break;
            case RoomsLib.GOLD_ROOM:
               _loc2_ = new Template_GoldRoom();
               break;
            case RoomsLib.HOSPITAL_ROOM:
               _loc2_ = new Template_HospitalRoom();
               break;
            case RoomsLib.SAILOR_ROOM:
               _loc2_ = new Template_SailorRoom();
               break;
            default:
               throw new Error("舱室" + param1 + "不存在");
         }
         return _loc2_;
      }
      
      public function getRoomTemplate(param1:int) : IBasicRoomInterface
      {
         if(this._instanceMap[param1])
         {
            return this._instanceMap[param1];
         }
         if(param1 <= RoomsLib.MAXSAILOR_ROOM && param1 > RoomsLib.SAILOR_ROOM)
         {
            return this._instanceMap[RoomsLib.SAILOR_ROOM];
         }
         return null;
      }
   }
}

