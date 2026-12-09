package game.xmlParsers.cardActivity
{
   import game.Environment;
   import util.Globalization;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class CardActivityAct
   {
      
      private var _data:XML;
      
      public function CardActivityAct(param1:XML)
      {
         super();
         this._data = param1;
      }
      
      public function get id() : int
      {
         return int(this._data.@id);
      }
      
      public function get introduce() : String
      {
         return this._data.@introduce;
      }
      
      public function get timeInfo() : String
      {
         return this._data.@timeinfo;
      }
      
      public function get cardSetId() : String
      {
         return this._data.@cardSetId;
      }
      
      public function get openLevel() : int
      {
         return this._data.@openLevel;
      }
      
      public function get timeInfo2() : String
      {
         var _loc1_:String = this._data.@startTime;
         var _loc2_:Date = new Date(_loc1_.slice(0,4),int(_loc1_.slice(4,6)) - 1,_loc1_.slice(6,8),_loc1_.slice(8,10),_loc1_.slice(10,12),_loc1_.slice(12,14));
         var _loc3_:String = this._data.@endTime;
         var _loc4_:Date = new Date(_loc3_.slice(0,4),int(_loc3_.slice(4,6)) - 1,_loc3_.slice(6,8),_loc3_.slice(8,10),_loc3_.slice(10,12),_loc3_.slice(12,14));
         return this.formatTime(_loc2_.fullYear) + Globalization.getString("openprize.5") + this.formatTime(int(_loc2_.month + 1)) + Globalization.getString("openprize.6") + this.formatTime(_loc2_.date) + Globalization.getString("openprize.7") + " " + this.formatTime(_loc2_.hours) + ":" + this.formatTime(_loc2_.minutes) + "---" + this.formatTime(_loc4_.fullYear) + Globalization.getString("openprize.5") + this.formatTime(int(_loc4_.month + 1)) + Globalization.getString("openprize.6") + this.formatTime(_loc4_.date) + Globalization.getString("openprize.7") + " " + this.formatTime(_loc4_.hours) + ":" + this.formatTime(_loc4_.minutes);
      }
      
      private function formatTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      public function isActive() : Boolean
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime());
         if(!this.checkTime(_loc1_))
         {
            return false;
         }
         return true;
      }
      
      public function surplusTime() : Number
      {
         var _loc1_:String = this._data.@startTime;
         var _loc2_:Date = new Date(_loc1_.slice(0,4),int(_loc1_.slice(4,6)) - 1,_loc1_.slice(6,8),_loc1_.slice(8,10),_loc1_.slice(10,12),_loc1_.slice(12,14));
         var _loc3_:String = this._data.@endTime;
         var _loc4_:Date = new Date(_loc3_.slice(0,4),int(_loc3_.slice(4,6)) - 1,_loc3_.slice(6,8),_loc3_.slice(8,10),_loc3_.slice(10,12),_loc3_.slice(12,14));
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         if(_loc2_ < _loc5_ && _loc4_ > _loc5_)
         {
            return (_loc4_.time - _loc5_.time) / 1000;
         }
         return 0;
      }
      
      private function checkTime(param1:Date) : Boolean
      {
         var _loc7_:Number = NaN;
         var _loc2_:String = this._data.@startTime;
         var _loc3_:Date = new Date(_loc2_.slice(0,4),int(_loc2_.slice(4,6)) - 1,_loc2_.slice(6,8),_loc2_.slice(8,10),_loc2_.slice(10,12),_loc2_.slice(12,14));
         var _loc4_:String = this._data.@endTime;
         var _loc5_:Date = new Date(_loc4_.slice(0,4),int(_loc4_.slice(4,6)) - 1,_loc4_.slice(6,8),_loc4_.slice(8,10),_loc4_.slice(10,12),_loc4_.slice(12,14));
         var _loc6_:Number = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split("-"));
         _loc7_ = ModelUtilities.timeStringToNumber(String(this._data.@needOpenTime));
         if(_loc6_ <= _loc7_)
         {
            if(_loc3_ < param1 && _loc5_ > param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function isCheckActiveTimes(param1:Number) : Boolean
      {
         if(!this.checkActTime(param1))
         {
            return false;
         }
         return true;
      }
      
      private function checkActTime(param1:Number) : Boolean
      {
         var _loc2_:String = this._data.@startTime;
         var _loc3_:Date = new Date(_loc2_.slice(0,4),int(_loc2_.slice(4,6)) - 1,_loc2_.slice(6,8),_loc2_.slice(8,10),_loc2_.slice(10,12),_loc2_.slice(12,14));
         var _loc4_:String = this._data.@endTime;
         var _loc5_:Date = new Date(_loc4_.slice(0,4),int(_loc4_.slice(4,6)) - 1,_loc4_.slice(6,8),_loc4_.slice(8,10),_loc4_.slice(10,12),_loc4_.slice(12,14));
         if(_loc3_.time < param1 * 1000 && _loc5_.time > param1 * 1000)
         {
            return true;
         }
         return false;
      }
   }
}

