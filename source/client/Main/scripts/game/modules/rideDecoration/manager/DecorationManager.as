package game.modules.rideDecoration.manager
{
   import game.manager.XmlManager;
   
   public class DecorationManager
   {
      
      public static const POSITION_NUM:int = 6;
      
      public static const LIST_SUIT_MAX_NUM:int = 2;
      
      public function DecorationManager()
      {
         super();
      }
      
      public static function getDecorationSuitInfoById(param1:int) : DecorationSuitInfo
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("HorseDecorationSuit").children().(@id == id)[0];
         if(!xml)
         {
            return null;
         }
         return new DecorationSuitInfo(xml);
      }
      
      public static function getDecorationInfoById(param1:int) : DecorationInfo
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("HorseDecorationItem").children().(@id == id)[0];
         if(!xml)
         {
            return null;
         }
         return new DecorationInfo(xml);
      }
      
      public static function getPositionInfoById(param1:int) : EquipPositionInfo
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.getXml("HorseDecorationLevel").children().(@id == id)[0];
         if(!xml)
         {
            return null;
         }
         return new EquipPositionInfo(xml);
      }
      
      public static function getPropertyNameById(param1:int, param2:int) : String
      {
         switch(param1)
         {
            case 1:
               return "";
            default:
               return "";
         }
      }
   }
}

