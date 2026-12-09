package game.modules.charity.manager
{
   import game.Environment;
   import util.time.TimeManager;
   
   public class Charity
   {
      
      private var _xml:XML;
      
      private var _received:Boolean;
      
      public function Charity(param1:XML)
      {
         super();
         this._xml = param1;
      }
      
      public function get received() : Boolean
      {
         return this._received;
      }
      
      public function set received(param1:Boolean) : void
      {
         this._received = param1;
      }
      
      public function get id() : int
      {
         return int(this._xml.@id);
      }
      
      public function get rechargegold() : int
      {
         return int(this._xml.@rechargegold);
      }
      
      public function get belly() : int
      {
         return int(this._xml.@belly);
      }
      
      public function get experience() : int
      {
         return int(this._xml.@experience);
      }
      
      public function get prestige() : int
      {
         return int(this._xml.@prestige);
      }
      
      public function get item() : Array
      {
         return String(this._xml.@item).split(",");
      }
      
      public function get prize_num() : int
      {
         return int(this._xml.@prize_num);
      }
      
      public function get startdate() : String
      {
         return String(this._xml.@startdate);
      }
      
      public function get enddate() : String
      {
         return String(this._xml.@enddate);
      }
      
      public function get receivedate() : String
      {
         return String(this._xml.@receivedate);
      }
      
      public function get sddate() : String
      {
         return String(this._xml.@sddate);
      }
      
      public function get order() : int
      {
         return int(this._xml.@order);
      }
      
      public function get isActive() : Boolean
      {
         var _loc1_:int = parseInt(this.startdate.slice(0,4));
         var _loc2_:int = int(this.startdate.slice(4,6)) - 1;
         var _loc3_:int = parseInt(this.startdate.slice(6,8));
         var _loc4_:int = parseInt(this.startdate.slice(8,10));
         var _loc5_:int = parseInt(this.startdate.slice(10,12));
         var _loc6_:int = parseInt(this.startdate.slice(12,14));
         var _loc7_:Date = new Date(_loc1_,_loc2_,_loc3_,_loc4_,_loc5_,_loc6_);
         var _loc8_:int = parseInt(this.enddate.slice(0,4));
         var _loc9_:int = parseInt(this.enddate.slice(4,6)) - 1;
         var _loc10_:int = parseInt(this.enddate.slice(6,8));
         var _loc11_:int = parseInt(this.enddate.slice(8,10));
         var _loc12_:int = parseInt(this.enddate.slice(10,12));
         var _loc13_:int = parseInt(this.enddate.slice(12,14));
         var _loc14_:Date = new Date(_loc8_,_loc9_,_loc10_,_loc11_,_loc12_,_loc13_);
         var _loc15_:Array = String(Environment.loadingParams.openDateTime).split("-");
         var _loc16_:int = parseInt(_loc15_[0]);
         var _loc17_:int = parseInt(_loc15_[1]) - 1;
         var _loc18_:int = parseInt(_loc15_[2]);
         var _loc19_:int = parseInt(_loc15_[3]);
         var _loc20_:int = parseInt(_loc15_[4]);
         var _loc21_:int = parseInt(_loc15_[5]);
         var _loc22_:Date = new Date(_loc16_,_loc17_,_loc18_,_loc19_,_loc20_,_loc21_);
         var _loc23_:int = parseInt(this.sddate.slice(0,4));
         var _loc24_:int = parseInt(this.sddate.slice(4,6)) - 1;
         var _loc25_:int = parseInt(this.sddate.slice(6,8));
         var _loc26_:int = parseInt(this.sddate.slice(8,10));
         var _loc27_:int = parseInt(this.sddate.slice(10,12));
         var _loc28_:int = parseInt(this.sddate.slice(12,14));
         var _loc29_:Date = new Date(_loc23_,_loc24_,_loc25_,_loc26_,_loc27_,_loc28_);
         var _loc30_:Date = new Date(TimeManager.getInstance().getTime());
         if(_loc7_.time <= _loc30_.time && _loc30_.time < _loc14_.time && _loc22_.time <= _loc29_.time)
         {
            return true;
         }
         return false;
      }
      
      public function get canReceive() : Boolean
      {
         var _loc1_:int = parseInt(this.startdate.slice(0,4));
         var _loc2_:int = int(this.startdate.slice(4,6)) - 1;
         var _loc3_:int = parseInt(this.startdate.slice(6,8));
         var _loc4_:int = parseInt(this.startdate.slice(8,10));
         var _loc5_:int = parseInt(this.startdate.slice(10,12));
         var _loc6_:int = parseInt(this.startdate.slice(12,14));
         var _loc7_:Date = new Date(_loc1_,_loc2_,_loc3_,_loc4_,_loc5_,_loc6_);
         var _loc8_:int = parseInt(this.receivedate.slice(0,4));
         var _loc9_:int = parseInt(this.receivedate.slice(4,6)) - 1;
         var _loc10_:int = parseInt(this.receivedate.slice(6,8));
         var _loc11_:int = parseInt(this.receivedate.slice(8,10));
         var _loc12_:int = parseInt(this.receivedate.slice(10,12));
         var _loc13_:int = parseInt(this.receivedate.slice(12,14));
         var _loc14_:Date = new Date(_loc8_,_loc9_,_loc10_,_loc11_,_loc12_,_loc13_);
         var _loc15_:Array = String(Environment.loadingParams.openDateTime).split("-");
         var _loc16_:int = parseInt(_loc15_[0]);
         var _loc17_:int = parseInt(_loc15_[1]) - 1;
         var _loc18_:int = parseInt(_loc15_[2]);
         var _loc19_:int = parseInt(_loc15_[3]);
         var _loc20_:int = parseInt(_loc15_[4]);
         var _loc21_:int = parseInt(_loc15_[5]);
         var _loc22_:Date = new Date(_loc16_,_loc17_,_loc18_,_loc19_,_loc20_,_loc21_);
         var _loc23_:int = parseInt(this.sddate.slice(0,4));
         var _loc24_:int = parseInt(this.sddate.slice(4,6)) - 1;
         var _loc25_:int = parseInt(this.sddate.slice(6,8));
         var _loc26_:int = parseInt(this.sddate.slice(8,10));
         var _loc27_:int = parseInt(this.sddate.slice(10,12));
         var _loc28_:int = parseInt(this.sddate.slice(12,14));
         var _loc29_:Date = new Date(_loc23_,_loc24_,_loc25_,_loc26_,_loc27_,_loc28_);
         var _loc30_:Date = new Date(TimeManager.getInstance().getTime());
         if(_loc7_.time <= _loc30_.time && _loc30_.time < _loc14_.time && _loc22_.time <= _loc29_.time)
         {
            return true;
         }
         return false;
      }
      
      public function surplusReceiveTime() : Number
      {
         var _loc1_:int = parseInt(this.receivedate.slice(0,4));
         var _loc2_:int = int(this.receivedate.slice(4,6)) - 1;
         var _loc3_:int = parseInt(this.receivedate.slice(6,8));
         var _loc4_:int = parseInt(this.receivedate.slice(8,10));
         var _loc5_:int = parseInt(this.receivedate.slice(10,12));
         var _loc6_:int = parseInt(this.receivedate.slice(12,14));
         var _loc7_:Date = new Date(_loc1_,_loc2_,_loc3_,_loc4_,_loc5_,_loc6_);
         var _loc8_:Date = new Date(TimeManager.getInstance().getTime());
         if(!this.canReceive)
         {
            return 0;
         }
         return (_loc7_.time - _loc8_.time) / 1000;
      }
      
      public function getSurplusReceiveData() : Date
      {
         var _loc1_:int = parseInt(this.receivedate.slice(0,4));
         var _loc2_:int = int(this.receivedate.slice(4,6)) - 1;
         var _loc3_:int = parseInt(this.receivedate.slice(6,8));
         var _loc4_:int = parseInt(this.receivedate.slice(8,10));
         var _loc5_:int = parseInt(this.receivedate.slice(10,12));
         var _loc6_:int = parseInt(this.receivedate.slice(12,14));
         return new Date(_loc1_,_loc2_,_loc3_,_loc4_,_loc5_,_loc6_);
      }
      
      public function surplusTime() : Number
      {
         var _loc1_:int = parseInt(this.enddate.slice(0,4));
         var _loc2_:int = int(this.enddate.slice(4,6)) - 1;
         var _loc3_:int = parseInt(this.enddate.slice(6,8));
         var _loc4_:int = parseInt(this.enddate.slice(8,10));
         var _loc5_:int = parseInt(this.enddate.slice(10,12));
         var _loc6_:int = parseInt(this.enddate.slice(12,14));
         var _loc7_:Date = new Date(_loc1_,_loc2_,_loc3_,_loc4_,_loc5_,_loc6_);
         var _loc8_:Date = new Date(TimeManager.getInstance().getTime());
         if(!this.isActive)
         {
            return 0;
         }
         return (_loc7_.time - _loc8_.time) / 1000;
      }
   }
}

