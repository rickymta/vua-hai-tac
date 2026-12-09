package game.rooms.framework.rooms
{
   import game.rooms.framework.templates.Template_KitchenRoom;
   
   public class KitchenRoom extends Room
   {
      
      public function KitchenRoom(param1:*)
      {
         super(param1);
      }
      
      public function get kitchenInitialLevel() : int
      {
         return Template_KitchenRoom(templete).lv;
      }
      
      public function get kitchenLevel() : int
      {
         return this.level;
      }
      
      public function get kitchenBaseBelly() : int
      {
         return Template_KitchenRoom(templete).kitchen_baseBelly;
      }
      
      public function get glodMakeBaseGlod() : int
      {
         return Template_KitchenRoom(templete).basegold_num;
      }
      
      public function get goldMakeRapid() : int
      {
         return Template_KitchenRoom(templete).growgold_num;
      }
      
      public function get giveOrderNum() : int
      {
         return Template_KitchenRoom(templete).giveOrderNum;
      }
      
      public function get receiveOrderNum() : int
      {
         return Template_KitchenRoom(templete).receiveOrderNum;
      }
   }
}

