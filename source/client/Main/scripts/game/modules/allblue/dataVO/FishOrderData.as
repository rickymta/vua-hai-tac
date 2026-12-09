package game.modules.allblue.dataVO
{
   import mmo.utils.CountTimer;
   
   public class FishOrderData
   {
      
      public var isOpen:Boolean;
      
      public var status:int;
      
      public var endTime:int;
      
      public var orderTimer:CountTimer;
      
      public function FishOrderData()
      {
         super();
      }
   }
}

