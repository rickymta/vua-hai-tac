package game.data
{
   import flash.events.Event;
   import game.data.openSwitch.OpenSwitchData;
   import game.ns.hpq_ns;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.array.deleteTheSameElementInArray;
   
   public class PirateMediator extends Mediator
   {
      
      private var _numUnavailable:int;
      
      private var _callback:Function;
      
      public function PirateMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      protected function checkDataAvialable(param1:Function) : void
      {
         var _loc3_:BindableData = null;
         var _loc2_:Array = this.filterDateSourceByOpenSwitch(this.getDataSource());
         if(this._numUnavailable)
         {
            return;
         }
         for each(_loc3_ in _loc2_)
         {
            if(!_loc3_.available)
            {
               ++this._numUnavailable;
               _loc3_.addEventListener(BindableData.AVAILABLE,this.onAvailable,false,0,true);
               _loc3_.hpq_ns::initData();
            }
         }
         if(this._numUnavailable > 0)
         {
            this._callback = param1;
         }
         else
         {
            param1();
         }
      }
      
      private function filterDateSourceByOpenSwitch(param1:Array) : Array
      {
         var _loc3_:BindableData = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            if(this.checkOpenSwitchEnum(_loc3_))
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      private function checkOpenSwitchEnum(param1:BindableData) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:OpenSwitchData = MainData.getInstance().openSwitchData;
         var _loc3_:Array = param1.getOpenSwitchEnums();
         for each(_loc4_ in _loc3_)
         {
            if(!_loc2_.isAlreadyOpen(_loc4_))
            {
               return false;
            }
         }
         return true;
      }
      
      private function onAvailable(param1:Event) : void
      {
         param1.target.removeEventListener(BindableData.AVAILABLE,this.onAvailable);
         sendNotification(BindableData(param1.target).availableNotificationName);
         if(--this._numUnavailable == 0)
         {
            this._callback();
            this._callback = null;
         }
      }
      
      protected function dataSource() : Array
      {
         return [];
      }
      
      private function getDataSource() : Array
      {
         var _loc1_:Array = this.dataSource();
         _loc1_ = deleteTheSameElementInArray(_loc1_);
         return this.checkDataDepends(_loc1_,_loc1_);
      }
      
      private function checkDataDepends(param1:Array, param2:Array) : Array
      {
         var _loc4_:BindableData = null;
         var _loc7_:Array = null;
         var _loc3_:Array = [];
         for each(_loc4_ in param2)
         {
            _loc7_ = _loc4_.dependsDataList();
            if(_loc7_.length)
            {
               _loc3_ = _loc3_.concat(_loc7_);
            }
         }
         if(_loc3_.length > 1)
         {
            _loc3_ = deleteTheSameElementInArray(_loc3_);
         }
         var _loc5_:int;
         var _loc6_:* = _loc5_ = int(_loc3_.length);
         while(_loc6_ > 0)
         {
            if(param1.indexOf(_loc3_[_loc6_ - 1]) != -1)
            {
               _loc3_.splice(_loc6_ - 1,1);
            }
            _loc6_--;
         }
         if(_loc3_.length)
         {
            return this.checkDataDepends(param1.concat(_loc3_),_loc3_);
         }
         return param1;
      }
   }
}

