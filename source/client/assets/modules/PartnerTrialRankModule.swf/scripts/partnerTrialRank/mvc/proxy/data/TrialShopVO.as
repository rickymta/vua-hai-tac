package partnerTrialRank.mvc.proxy.data
{
   public class TrialShopVO
   {
      
      private var _id:int;
      
      private var _itemTempId:int;
      
      private var _getNum:int;
      
      private var _consumeScore:int;
      
      private var _needLevel:int;
      
      private var _limitTime:int;
      
      private var _canBatch:int;
      
      public function TrialShopVO()
      {
         super();
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get itemTempId() : int
      {
         return this._itemTempId;
      }
      
      public function set itemTempId(param1:int) : void
      {
         this._itemTempId = param1;
      }
      
      public function get getNum() : int
      {
         return this._getNum;
      }
      
      public function set getNum(param1:int) : void
      {
         this._getNum = param1;
      }
      
      public function get consumeScore() : int
      {
         return this._consumeScore;
      }
      
      public function set consumeScore(param1:int) : void
      {
         this._consumeScore = param1;
      }
      
      public function get needLevel() : int
      {
         return this._needLevel;
      }
      
      public function set needLevel(param1:int) : void
      {
         this._needLevel = param1;
      }
      
      public function get limitTime() : int
      {
         return this._limitTime;
      }
      
      public function set limitTime(param1:int) : void
      {
         this._limitTime = param1;
      }
      
      public function get canBatch() : int
      {
         return this._canBatch;
      }
      
      public function set canBatch(param1:int) : void
      {
         this._canBatch = param1;
      }
   }
}

