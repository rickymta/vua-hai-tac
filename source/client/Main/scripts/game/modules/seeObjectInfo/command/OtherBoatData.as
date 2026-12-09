package game.modules.seeObjectInfo.command
{
   import game.data.ship.ShipData;
   
   public class OtherBoatData extends ShipData
   {
      
      public function OtherBoatData()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         super.parseProtoData(param1);
      }
      
      override public function get bindalbeProperties() : Array
      {
         return [];
      }
      
      override protected function getRemoteMethod() : String
      {
         return null;
      }
   }
}

