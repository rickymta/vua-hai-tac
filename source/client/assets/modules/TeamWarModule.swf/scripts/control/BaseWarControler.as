package control
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class BaseWarControler extends EventDispatcher
   {
      
      protected var dicEvent:Object;
      
      private var _instanceid:uint;
      
      public function BaseWarControler()
      {
         super();
         this.dicEvent = {};
         this._instanceid = IdHelper.getIntstanceid();
      }
      
      public function clearAllEvent() : void
      {
         var _loc1_:String = null;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         for(_loc1_ in this.dicEvent)
         {
            _loc2_ = this.dicEvent[_loc1_];
            for(_loc3_ in _loc2_.useCap)
            {
               delete _loc2_.useCap[_loc3_];
               super.removeEventListener(_loc1_,_loc3_ as Function,true);
            }
            for(_loc4_ in _loc2_.noCap)
            {
               delete _loc2_.noCap[_loc4_];
               super.removeEventListener(_loc1_,_loc4_ as Function,false);
            }
            delete this.dicEvent[_loc1_];
         }
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:Dictionary = null;
         if(!this.dicEvent[param1])
         {
            this.dicEvent[param1] = {
               "useCap":new Dictionary(),
               "noCap":new Dictionary()
            };
         }
         _loc6_ = param3 ? this.dicEvent[param1].useCap : this.dicEvent[param1].noCap;
         _loc6_[param2] = true;
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         if(!this.dicEvent[param1])
         {
            return;
         }
         var _loc4_:Dictionary = param3 ? this.dicEvent[param1].useCap : this.dicEvent[param1].noCap;
         delete _loc4_[param1];
         super.removeEventListener(param1,param2,param3);
      }
      
      public function get instanceid() : uint
      {
         return this._instanceid;
      }
   }
}

