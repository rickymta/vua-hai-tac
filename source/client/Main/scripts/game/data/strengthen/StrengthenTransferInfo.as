package game.data.strengthen
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class StrengthenTransferInfo extends BindableData
   {
      
      public var transfer_time:int;
      
      public var transfer_max_gold:int;
      
      public var transfer_inc_gold:int;
      
      public function StrengthenTransferInfo()
      {
         super();
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_FORGE_GETTRANSFERINFO;
      }
   }
}

