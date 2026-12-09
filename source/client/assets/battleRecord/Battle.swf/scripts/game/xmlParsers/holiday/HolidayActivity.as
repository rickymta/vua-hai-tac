package game.xmlParsers.holiday
{
   import util.Globalization;
   import util.time.TimeManager;
   
   public class HolidayActivity
   {
      
      private var _data:XML;
      
      public function HolidayActivity(param1:XML)
      {
         super();
         this._data = param1;
      }
      
      public function get kaiqi() : Boolean
      {
         return Boolean(int(this._data.@kaiqi));
      }
      
      public function get drop() : Boolean
      {
         return String(this._data.@arena_view) != "" || String(this._data.@rob_view) != "" || String(this._data.@copy_view) != "";
      }
      
      public function get id() : int
      {
         return int(this._data.@id);
      }
      
      public function get discribe() : String
      {
         return this._data.@discribe;
      }
      
      public function get introduce() : String
      {
         return this._data.@introduce;
      }
      
      public function get icon() : String
      {
         return this._data.@icon;
      }
      
      public function get xunlian() : int
      {
         return int(this._data.@xunlian);
      }
      
      public function get tufei() : int
      {
         return int(this._data.@tufei);
      }
      
      public function get lilian() : int
      {
         return int(this._data.@lilian);
      }
      
      public function get zhizuo() : int
      {
         return int(this._data.@zhizuo);
      }
      
      public function get xunbao() : int
      {
         return int(this._data.@xunbao);
      }
      
      public function get zhizuo_red() : int
      {
         return int(this._data.@zhizuo_red);
      }
      
      public function get xunbao_red() : int
      {
         return int(this._data.@xunbao_red);
      }
      
      public function get timeInfo() : String
      {
         return this._data.@timeinfo;
      }
      
      public function get xunbao_drop() : String
      {
         return String(this._data.@rob_view);
      }
      
      public function get area_drop() : String
      {
         return String(this._data.@arena_view);
      }
      
      public function get copy_drop() : String
      {
         return String(this._data.@copy_view);
      }
      
      public function get res_kaiqi() : Boolean
      {
         return Boolean(int(this._data.@res_kaiqi));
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
         var _loc2_:String = this._data.@startTime;
         var _loc3_:Date = new Date(_loc2_.slice(0,4),int(_loc2_.slice(4,6)) - 1,_loc2_.slice(6,8),_loc2_.slice(8,10),_loc2_.slice(10,12),_loc2_.slice(12,14));
         var _loc4_:String = this._data.@endTime;
         var _loc5_:Date = new Date(_loc4_.slice(0,4),int(_loc4_.slice(4,6)) - 1,_loc4_.slice(6,8),_loc4_.slice(8,10),_loc4_.slice(10,12),_loc4_.slice(12,14));
         if(_loc3_ < param1 && _loc5_ > param1)
         {
            return true;
         }
         return false;
      }
   }
}

