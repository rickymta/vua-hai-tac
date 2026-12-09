package game.data.openSwitch
{
   import game.clientTrace;
   import game.data.BindableData;
   import game.net.NetConst;
   import game.ns.hpq_ns;
   
   public class OpenSwitchData extends BindableData
   {
      
      private var dicAlreadyOpen:Object = {};
      
      public var isopenAll:Boolean = false;
      
      public function OpenSwitchData()
      {
         super();
      }
      
      public function isAlreadyOpen(param1:int) : Boolean
      {
         return this.isopenAll || Boolean(this.dicAlreadyOpen[param1]);
      }
      
      public function get allOpenStep() : Array
      {
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         for(_loc2_ in this.dicAlreadyOpen)
         {
            _loc1_.push(int(_loc2_));
         }
         return _loc1_;
      }
      
      public function openStep(param1:int) : void
      {
         this.dicAlreadyOpen[param1] = true;
      }
      
      public function send() : void
      {
         this.hpq_ns::initData();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_USER_GETSWITCH;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:Object = null;
         for each(_loc2_ in param1)
         {
            this.dicAlreadyOpen[int(_loc2_)] = true;
         }
         clientTrace(param1);
      }
   }
}

