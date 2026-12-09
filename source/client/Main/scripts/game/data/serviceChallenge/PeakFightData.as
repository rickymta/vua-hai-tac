package game.data.serviceChallenge
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class PeakFightData extends BindableData
   {
      
      private var _divisionId:int;
      
      private var _hasSignnedUp:Boolean;
      
      private var _isAdvanceSign:Boolean;
      
      private var _isPromotion:Boolean;
      
      private var _lastUpdateTime:Number;
      
      private var _restCheerNum:int;
      
      private var _id:int = 1;
      
      private var _restAdvanceNum:int;
      
      public var peakFightSpaceTimeStartDic:Dictionary = new Dictionary();
      
      public function PeakFightData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_WORLDFIGHT_GETUSER_PEAKINFO;
      }
      
      public function resetAvailable() : void
      {
         _available = false;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.setData(param1);
      }
      
      private function setData(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         this._divisionId = param1.division_id;
         this._hasSignnedUp = param1.has_signed_up;
         this._isAdvanceSign = param1.is_advance_sign;
         this._isPromotion = param1.is_promotion;
         this._lastUpdateTime = param1.last_update_time;
         this._restCheerNum = param1.rest_cheer_num;
         this._id = param1.session;
         this._restAdvanceNum = param1.rest_advance_num;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get restCheerNum() : int
      {
         return this._restCheerNum;
      }
      
      public function get lastUpdateTime() : Number
      {
         return this._lastUpdateTime;
      }
      
      public function get isPromotion() : Boolean
      {
         return this._isPromotion;
      }
      
      public function get hasSignnedUp() : Boolean
      {
         return this._hasSignnedUp;
      }
      
      public function get divisionId() : int
      {
         return this._divisionId;
      }
      
      public function get isAdvanceSign() : Boolean
      {
         return this._isAdvanceSign;
      }
      
      public function get restAdvanceNum() : int
      {
         return this._restAdvanceNum;
      }
   }
}

