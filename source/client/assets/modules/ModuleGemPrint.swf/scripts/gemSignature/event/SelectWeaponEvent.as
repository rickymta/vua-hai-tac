package gemSignature.event
{
   import flash.events.Event;
   import game.items.framework.items.Item;
   
   public class SelectWeaponEvent extends Event
   {
      
      public static const SELECT_WEAPON:String = "selectWeapon";
      
      public var item:Item;
      
      public function SelectWeaponEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

