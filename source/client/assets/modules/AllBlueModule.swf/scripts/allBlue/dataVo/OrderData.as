package allBlue.dataVo
{
   public class OrderData
   {
      
      public var isOpen:Boolean;
      
      public var status:int;
      
      public var openTimes:int;
      
      public var fishId:int;
      
      public var isFirstEnter:Boolean;
      
      public var surGetNum:int;
      
      public var cdTime:int;
      
      public var endTime:int;
      
      public var isProtected:Boolean;
      
      public var catchTimes:int;
      
      public var isSteal:Boolean;
      
      public var isWilled:Boolean;
      
      public var wishedTimes:int;
      
      public var surWishedTimes:int;
      
      public var wishTotalTimes:int;
      
      public var surStealedTimes:int;
      
      public var stealTotalTimes:int;
      
      public var prepareFishid:int;
      
      public var tankFishIds:Array = [];
      
      public var multiple:int;
      
      public function OrderData()
      {
         super();
      }
   }
}

