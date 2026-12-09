package game.behavior
{
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class AbstractBehabior implements IBehavior
   {
      
      private var _targetDic:Dictionary;
      
      public function AbstractBehabior()
      {
         super();
      }
      
      public function addBehaviorAt(param1:Object, ... rest) : void
      {
         if(this.checkUsed())
         {
            throw new Error("该行为已经被应用");
         }
         this._targetDic = new Dictionary(true);
         this._targetDic[param1] = rest;
      }
      
      public function removeBehavior() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this._targetDic)
         {
            delete this._targetDic[_loc1_];
         }
         this._targetDic = null;
      }
      
      public function checkUsed() : Boolean
      {
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         var _loc3_:* = this._targetDic;
         for(_loc1_ in _loc3_)
         {
            return true;
         }
         return false;
      }
      
      public function getTarget() : Object
      {
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         var _loc3_:* = this._targetDic;
         for(_loc1_ in _loc3_)
         {
            return _loc1_;
         }
         return null;
      }
      
      public function getArgs() : Array
      {
         return this._targetDic[this.getTarget()];
      }
      
      public function toString() : String
      {
         return "[" + getQualifiedClassName(this) + "  args:" + this.getArgs() + "]";
      }
   }
}

