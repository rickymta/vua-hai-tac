package game.behavior
{
   import flash.utils.Dictionary;
   import game.clientTrace;
   
   public class BehaviorManager
   {
      
      private static var _instance:BehaviorManager;
      
      private var _targetMap:Dictionary;
      
      public function BehaviorManager(param1:Singlton)
      {
         super();
         if(!param1)
         {
            throw new Error("Singlton");
         }
         this.init();
      }
      
      public static function getInstance() : BehaviorManager
      {
         return _instance = _instance || new BehaviorManager(new Singlton());
      }
      
      private function init() : void
      {
         this._targetMap = new Dictionary(true);
      }
      
      public function addBehaviorAt(param1:Class, param2:Object, ... rest) : void
      {
         this._targetMap[param2] = this._targetMap[param2] || Vector.<IBehavior>([]);
         var _loc4_:Vector.<IBehavior> = this._targetMap[param2];
         if(this.hasBehavior(_loc4_,param1))
         {
            clientTrace("已经给此对象添加该行为");
            return;
         }
         var _loc5_:IBehavior = new param1();
         _loc5_.addBehaviorAt.apply(null,[param2].concat(rest));
         _loc4_.push(_loc5_);
      }
      
      public function removeBehavior(param1:Class, param2:Object) : void
      {
         var _loc6_:IBehavior = null;
         this._targetMap[param2] = this._targetMap[param2] || Vector.<IBehavior>([]);
         var _loc3_:Vector.<IBehavior> = this._targetMap[param2];
         var _loc4_:uint = _loc3_.length;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_];
            if(_loc6_ is param1)
            {
               _loc6_.removeBehavior();
               _loc3_.splice(_loc5_,1);
               return;
            }
            _loc5_++;
         }
         clientTrace("此对象未添加该行为");
      }
      
      public function listBehaviors(param1:Object) : Vector.<IBehavior>
      {
         if(!this._targetMap[param1])
         {
            return Vector.<IBehavior>([]);
         }
         return this._targetMap[param1];
      }
      
      private function hasBehavior(param1:Vector.<IBehavior>, param2:Class) : Boolean
      {
         var _loc3_:IBehavior = null;
         for each(_loc3_ in param1)
         {
            if(_loc3_ is param2)
            {
               return true;
            }
         }
         return false;
      }
   }
}

class Singlton
{
   
   public function Singlton()
   {
      super();
   }
}
