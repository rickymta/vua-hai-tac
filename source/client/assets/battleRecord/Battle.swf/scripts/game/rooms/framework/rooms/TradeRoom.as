package game.rooms.framework.rooms
{
   import game.rooms.framework.templates.Template_TradeRoom;
   
   public class TradeRoom extends Room
   {
      
      public function TradeRoom(param1:*)
      {
         super(param1);
      }
      
      public function getSailRateBelly() : Number
      {
         return Template_TradeRoom(templete).sail_rateBelly / 10000;
      }
      
      public function getSail() : Number
      {
         return Template_TradeRoom(templete).kitchen_rateBelly / 10000;
      }
   }
}

