package game.rooms
{
   public class RoomsLib
   {
      
      public static const CAPTAIN_ROOM:int = 1;
      
      public static const KITCHEN_ROOM:int = 2;
      
      public static const TRAIN_ROOM:int = 3;
      
      public static const PET_ROOM:int = 4;
      
      public static const TRADE_ROOM:int = 5;
      
      public static const STUDY_ROOM:int = 6;
      
      public static const HOSPITAL_ROOM:int = 7;
      
      public static const GOLD_ROOM:int = 8;
      
      public static const SAILOR_ROOM:int = 9;
      
      public static const MAXSAILOR_ROOM:int = 23;
      
      public static const ROOM_NOTICE:String = "openRoom_";
      
      public function RoomsLib()
      {
         super();
      }
      
      public static function getNoticeName(param1:int) : String
      {
         return ROOM_NOTICE + param1;
      }
   }
}

