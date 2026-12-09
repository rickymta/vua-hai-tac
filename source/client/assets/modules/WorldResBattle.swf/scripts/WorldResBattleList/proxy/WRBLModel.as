package WorldResBattleList.proxy
{
   public class WRBLModel
   {
      
      private var _resId:int;
      
      private var _resName:String;
      
      private var _resLv:int;
      
      private var _battleRoundArray:Vector.<WRBLRoundModel> = new Vector.<WRBLRoundModel>();
      
      public function WRBLModel()
      {
         super();
      }
      
      public function get resId() : int
      {
         return this._resId;
      }
      
      public function set resId(param1:int) : void
      {
         this._resId = param1;
      }
      
      public function get resName() : String
      {
         return this._resName;
      }
      
      public function set resName(param1:String) : void
      {
         this._resName = param1;
      }
      
      public function get resLv() : int
      {
         return this._resLv;
      }
      
      public function set resLv(param1:int) : void
      {
         this._resLv = param1;
      }
      
      public function get battleRoundArray() : Vector.<WRBLRoundModel>
      {
         return this._battleRoundArray;
      }
      
      public function set battleRoundArray(param1:Vector.<WRBLRoundModel>) : void
      {
         this._battleRoundArray = param1;
      }
   }
}

