package WorldResBattleList.proxy
{
   public class BFChallengeModel
   {
      
      public static const AWIN:String = "W";
      
      public static const E:String = "E";
      
      public static const ALOSE:String = "F";
      
      private var _attackName:String;
      
      private var _defendName:String;
      
      private var _result:String;
      
      private var _replayId:int;
      
      private var _recordId:int;
      
      public function BFChallengeModel(param1:String = "", param2:String = "", param3:String = "", param4:int = -1, param5:int = -1)
      {
         super();
      }
      
      public function get attackName() : String
      {
         return this._attackName;
      }
      
      public function set attackName(param1:String) : void
      {
         this._attackName = param1;
      }
      
      public function get defendName() : String
      {
         return this._defendName;
      }
      
      public function set defendName(param1:String) : void
      {
         this._defendName = param1;
      }
      
      public function get result() : String
      {
         return this._result;
      }
      
      public function set result(param1:String) : void
      {
         this._result = param1;
      }
      
      public function get recordId() : int
      {
         return this._recordId;
      }
      
      public function set recordId(param1:int) : void
      {
         this._recordId = param1;
      }
   }
}

