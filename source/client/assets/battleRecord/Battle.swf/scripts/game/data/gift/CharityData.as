package game.data.gift
{
   import game.CheckIsToday;
   import game.data.BindableData;
   import game.net.NetConst;
   import util.time.TimeManager;
   
   public class CharityData extends BindableData
   {
      
      public var salary_time:Number;
      
      public var prestige_time:Number;
      
      private var _prize_id:String;
      
      public var gold_record:int;
      
      public var isReceived:Boolean;
      
      public var isPrestigeReceived:Boolean;
      
      public var leftDay:int;
      
      private var _receivedAward:Array = [];
      
      public function CharityData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GIFT_GETCHARITYINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.prize_id = int(param1.prize_id).toString(2);
         this.salary_time = TimeManager.setTimezoneOffset(param1.salary_time * 1000).time;
         this.isReceived = CheckIsToday.isTodayUse(this.salary_time);
         this.receivedAward = Array(param1.va_charity_info.val_ret);
         this.prestige_time = TimeManager.setTimezoneOffset(param1.prestige_salary_time * 1000).time;
         this.isPrestigeReceived = CheckIsToday.isTodayUse(this.prestige_time);
      }
      
      public function set receivedAward(param1:Array) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1[0])
         {
            this._receivedAward.push(_loc2_);
         }
      }
      
      public function get receivedAward() : Array
      {
         return this._receivedAward;
      }
      
      public function get prize_id() : String
      {
         return this._prize_id;
      }
      
      public function set prize_id(param1:String) : void
      {
         var _loc2_:int = param1.length - 1;
         this._prize_id = "";
         var _loc3_:* = _loc2_;
         while(_loc3_ >= 0)
         {
            this._prize_id += param1.charAt(_loc3_);
            _loc3_--;
         }
      }
   }
}

