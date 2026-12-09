package train.com.extra.moveUtils
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import mmo.Core;
   
   public class MoveMax
   {
      
      private static var _shape:Shape;
      
      private static var _instance:MoveMax;
      
      private static var _lastTime:int;
      
      private static var _curFrame:uint;
      
      private static var _addDic:Dictionary;
      
      private static var _delDic:Dictionary;
      
      public static var runDic:Dictionary;
      
      MoveMax.startRun();
      
      public function MoveMax()
      {
         super();
      }
      
      private static function startRun() : void
      {
         if(!_shape)
         {
            _shape = new Shape();
            Core.frameCenter.frameSource.addEventListener(Event.ENTER_FRAME,heartbeatHandler);
            runDic = new Dictionary();
            _lastTime = getTimer();
            _curFrame = 0;
            _delDic = new Dictionary();
            _addDic = new Dictionary();
         }
      }
      
      private static function stopRun() : void
      {
         if(_shape)
         {
            Core.frameCenter.frameSource.removeEventListener(Event.ENTER_FRAME,heartbeatHandler);
            _shape = null;
         }
      }
      
      private static function heartbeatHandler(param1:Event) : void
      {
         var _loc4_:BaseHandler = null;
         var _loc5_:Object = null;
         var _loc6_:BaseHandler = null;
         var _loc2_:Number = getTimer();
         var _loc3_:Number = _loc2_ - _lastTime;
         _lastTime = _loc2_;
         for each(_loc4_ in _addDic)
         {
            runDic[_loc4_.target] = _loc4_;
         }
         for(_loc5_ in _delDic)
         {
            delete runDic[_loc5_];
         }
         _addDic = new Dictionary();
         _delDic = new Dictionary();
         for each(_loc6_ in runDic)
         {
            _loc6_.runHandler(_loc3_);
         }
      }
      
      public static function killTweensOf(param1:Object, param2:Boolean = false) : void
      {
         if(_delDic[param1])
         {
            return;
         }
         var _loc3_:BaseHandler = _addDic[param1];
         _loc3_ = runDic[param1];
         !_loc3_ && (_loc3_);
         if(!_loc3_)
         {
            return;
         }
         if(param2)
         {
            _loc3_.complete();
         }
         else
         {
            _loc3_.stop();
         }
      }
      
      public static function to(param1:Object, param2:int, param3:Number, param4:Number, param5:Function = null, param6:Function = null) : BaseHandler
      {
         killTweensOf(param1);
         var _loc7_:MoveHandler = new MoveHandler();
         _loc7_.target = param1;
         _loc7_.fromX = param1.x >> 0;
         _loc7_.fromY = param1.y >> 0;
         _loc7_.toX = param3;
         _loc7_.toY = param4;
         _loc7_.times = param2;
         _loc7_.onCompleteFun = param6;
         _loc7_.onUpdateFun = param5;
         _loc7_.start();
         addHandler(_loc7_);
         return _loc7_;
      }
      
      public static function delHandler(param1:BaseHandler) : void
      {
         delete _addDic[param1.target];
         _delDic[param1.target] = param1;
      }
      
      public static function addHandler(param1:BaseHandler) : void
      {
         _addDic[param1.target] = param1;
         delete _delDic[param1.target];
      }
   }
}

