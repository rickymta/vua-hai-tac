package bloodwar.event
{
   import game.manager.ParaEvent;
   
   public class BloodWarEvent extends ParaEvent
   {
      
      public static const BLOOD_SELECT_ITEM_CLICK:String = "BLOOD_SELECT_ITEM_CLICK";
      
      public static const BLOOD_ALLOCA_ITEM_CLICK:String = "BLOOD_ALLOCA_ITEM_CLICK";
      
      public function BloodWarEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

