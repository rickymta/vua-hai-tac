package astrolabe.events
{
   import flash.events.Event;
   
   public class AstrolabeEvent extends Event
   {
      
      public static const LEVEUP_DOWERSTAR:String = "AstrolabeEvent.leveup_dowerStar";
      
      public static const LEVEUP_MIANSTAR:String = "AstrolabeEvent.leveup_mianstar";
      
      private var _para:Object;
      
      public function AstrolabeEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this; //unpopped
         this._para = param2;
      }
      
      public function get para() : Object
      {
         return this._para;
      }
      
      override public function clone() : Event
      {
         return new AstrolabeEvent(type,this._para,bubbles,cancelable);
      }
   }
}

