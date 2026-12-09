package game.data.closeNoticeData
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class CloseGoldNoticeData extends BindableData
   {
      
      private const STEP:int = 32;
      
      private var _data:Array;
      
      public function CloseGoldNoticeData()
      {
         super();
         this._data = [];
      }
      
      public function get data() : Array
      {
         return this._data;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_GOLDNOTICE;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            this._data[int(_loc2_)] = param1[_loc2_];
         }
      }
      
      public function updateNoticeData(param1:Array) : void
      {
         this._data = param1;
      }
      
      public function isCloseGoldNotice(param1:int) : Boolean
      {
         var _loc2_:int = int((param1 - 1) / 32);
         var _loc3_:int = (param1 - 1) % 32;
         if(this._data == null)
         {
            return false;
         }
         return Boolean(this._data[_loc2_] >> _loc3_ & 1);
      }
      
      public function setCloseGoldNotic(param1:int, param2:Boolean) : Array
      {
         return this.setDataCloseGoldNotic(param1,param2,this._data.slice());
      }
      
      public function setDataCloseGoldNotic(param1:int, param2:Boolean, param3:Array) : Array
      {
         var _loc4_:int = int((param1 - 1) / 32);
         var _loc5_:int = (param1 - 1) % 32;
         if(!param3[_loc4_])
         {
            param3[_loc4_] = 0;
         }
         param3[_loc4_] = this.setValueAtPosition(param3[_loc4_],_loc5_,param2);
         return param3;
      }
      
      private function setValueAtPosition(param1:int, param2:uint, param3:Boolean) : uint
      {
         if(param3)
         {
            return param1 | 1 << param2;
         }
         return param1 & ~(1 << param2);
      }
   }
}

