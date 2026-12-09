package game.rooms.framework.rooms
{
   import game.rooms.framework.templates.Template_HospitalRoom;
   
   public class MedicineRoom extends Room
   {
      
      public function MedicineRoom(param1:*)
      {
         super(param1);
      }
      
      public function getMaxBloodRate() : int
      {
         return Template_HospitalRoom(templete).maxBloodRate;
      }
   }
}

