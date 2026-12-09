package game.data
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import game.clientTrace;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.ns.hpq_ns;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   
   use namespace hpq_ns;
   
   public class BindableData extends EventDispatcher
   {
      
      private static const CHANGEWATCHER_PROPERTY_MAP:Array = [];
      
      private static const CHANGEWATCHER_SETTER_MAP:Array = [];
      
      private static const CHANGEWATCHER_MAP:Dictionary = new Dictionary();
      
      public static const AVAILABLE:String = "available";
      
      protected var $protoData:Object;
      
      protected var _available:Boolean = false;
      
      private var _isLoading:Boolean;
      
      public function BindableData()
      {
         super(this);
      }
      
      private static function checkRepeat(param1:Array, param2:Object) : Boolean
      {
         var fun:Function = null;
         var arr:Array = param1;
         var testOb:Object = param2;
         fun = function(param1:*, param2:int, param3:Array):Boolean
         {
            var _loc4_:String = null;
            for(_loc4_ in testOb)
            {
               if(param1[_loc4_] != testOb[_loc4_])
               {
                  return false;
               }
            }
            return true;
         };
         if(arr.length == 0)
         {
            return false;
         }
         return arr.some(fun);
      }
      
      private static function getObjectIndex(param1:Array, param2:Object) : int
      {
         var _loc3_:* = undefined;
         var _loc4_:Boolean = false;
         var _loc5_:String = null;
         for(_loc3_ in param1)
         {
            _loc4_ = true;
            for(_loc5_ in param2)
            {
               if(param1[_loc3_][_loc5_] != param2[_loc5_])
               {
                  _loc4_ = false;
                  break;
               }
               _loc4_ = true;
            }
            if(_loc4_)
            {
               return _loc3_;
            }
         }
         return -1;
      }
      
      public function get available() : Boolean
      {
         return this._available;
      }
      
      hpq_ns function initData() : void
      {
         if(this._isLoading)
         {
            return;
         }
         var _loc1_:String = getQualifiedClassName(this);
         BabelTimeSocket.getInstance().regCallback(_loc1_,this.getData);
         BabelTimeSocket.getInstance().sendMessage(this.getRemoteMethod(),new SocketCallback(_loc1_));
         this._isLoading = true;
      }
      
      public function bindProperty(param1:String, param2:Object, param3:String) : void
      {
         if(this.bindalbeProperties.indexOf(param1) == -1)
         {
            clientTrace("类:" + getQualifiedClassName(this) + "的属性" + param1 + "无法绑定");
            return;
         }
         var _loc4_:Object = {
            "thisProperty":param1,
            "target":param2,
            "targetProperty":param3
         };
         if(checkRepeat(CHANGEWATCHER_PROPERTY_MAP,_loc4_))
         {
            clientTrace("重复绑定.");
         }
         else
         {
            CHANGEWATCHER_PROPERTY_MAP.push(_loc4_);
            CHANGEWATCHER_MAP[_loc4_] = BindingUtils.bindProperty(param2,param3,this,param1);
         }
      }
      
      public function bindSetter(param1:String, param2:Function) : void
      {
         if(this.bindalbeProperties.indexOf(param1) == -1)
         {
            clientTrace("类:" + getQualifiedClassName(this) + "的属性" + param1 + "无法绑定");
            return;
         }
         var _loc3_:Object = {
            "setter":param2,
            "thisProperty":param1
         };
         if(checkRepeat(CHANGEWATCHER_SETTER_MAP,_loc3_))
         {
            clientTrace("重复绑定.");
         }
         else
         {
            CHANGEWATCHER_SETTER_MAP.push(_loc3_);
            CHANGEWATCHER_MAP[_loc3_] = BindingUtils.bindSetter(param2,this,param1);
         }
      }
      
      public function unBindProperty(param1:String, param2:Object, param3:String) : void
      {
         var _loc4_:int = getObjectIndex(CHANGEWATCHER_PROPERTY_MAP,{
            "thisProperty":param1,
            "target":param2,
            "targetProperty":param3
         });
         if(_loc4_ == -1)
         {
            clientTrace("试图解绑定未绑定数据:" + param1);
            return;
         }
         var _loc5_:Object = CHANGEWATCHER_PROPERTY_MAP.splice(_loc4_,1)[0];
         var _loc6_:ChangeWatcher = CHANGEWATCHER_MAP[_loc5_];
         delete CHANGEWATCHER_MAP[_loc5_];
         _loc6_ && _loc6_.unwatch();
      }
      
      public function unBindSetter(param1:String, param2:Function) : void
      {
         var _loc3_:int = getObjectIndex(CHANGEWATCHER_SETTER_MAP,{
            "thisProperty":param1,
            "setter":param2
         });
         if(_loc3_ == -1)
         {
            clientTrace("试图解绑定未绑定数据:" + param1);
            return;
         }
         var _loc4_:Object = CHANGEWATCHER_SETTER_MAP.splice(_loc3_,1)[0];
         var _loc5_:ChangeWatcher = CHANGEWATCHER_MAP[_loc4_];
         delete CHANGEWATCHER_MAP[_loc4_];
         _loc5_ && _loc5_.unwatch();
      }
      
      public function unBindAll() : void
      {
         var _loc1_:Object = null;
         for(_loc1_ in CHANGEWATCHER_MAP)
         {
            ChangeWatcher(CHANGEWATCHER_MAP[_loc1_]).unwatch();
            delete CHANGEWATCHER_MAP[_loc1_];
         }
         CHANGEWATCHER_PROPERTY_MAP.length = 0;
         CHANGEWATCHER_SETTER_MAP.length = 0;
      }
      
      private function getData(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(param1.type,this.getData);
         this.$protoData = param1.data;
         this.parseProtoData(this.$protoData);
         this._available = true;
         this._isLoading = false;
         dispatchEvent(new Event(AVAILABLE));
      }
      
      protected function getRemoteMethod() : String
      {
         return null;
      }
      
      protected function parseProtoData(param1:Object) : void
      {
      }
      
      public function get bindalbeProperties() : Array
      {
         return [];
      }
      
      internal function get availableNotificationName() : String
      {
         return getQualifiedClassName(this) + "_available";
      }
      
      public function getOpenSwitchEnums() : Array
      {
         return [];
      }
      
      public function dependsDataList() : Array
      {
         return [];
      }
   }
}

