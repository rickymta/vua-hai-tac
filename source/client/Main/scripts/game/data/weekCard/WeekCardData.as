package game.data.weekCard
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class WeekCardData extends BindableData
   {
      
      public var leftDays:int;
      
      public function WeekCardData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_WEEK_CARD_INFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.leftDays = param1.left;
      }
   }
}

