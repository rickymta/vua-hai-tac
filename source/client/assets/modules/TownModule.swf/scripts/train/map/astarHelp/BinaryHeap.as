package train.map.astarHelp
{
   public class BinaryHeap
   {
      
      public var a:Array;
      
      public var justMinFun:Function;
      
      public function BinaryHeap(param1:Function = null)
      {
         super();
         this.a = [];
         this.justMinFun = function(param1:Object, param2:Object):Boolean
         {
            return param1.f < param2.f;
         };
         this.a.push(-1);
         if(param1 != null)
         {
            this.justMinFun = param1;
         }
      }
      
      public function insert(param1:Node) : void
      {
         var _loc2_:Node = null;
         var _loc3_:int = int(this.a.length);
         this.a[_loc3_] = param1;
         var _loc4_:int = _loc3_ >> 1;
         while(_loc3_ > 1 && Boolean(this.justMinFun(this.a[_loc3_],this.a[_loc4_])))
         {
            _loc2_ = this.a[_loc3_];
            this.a[_loc3_] = this.a[_loc4_];
            this.a[_loc4_] = _loc2_;
            _loc3_ = _loc4_;
            _loc4_ = _loc3_ >> 1;
         }
      }
      
      public function ins(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = int(this.a.length);
         this.a[_loc3_] = param1;
         var _loc4_:int = _loc3_ >> 1;
         while(_loc3_ > 1 && Boolean(this.justMinFun(this.a[_loc3_],this.a[_loc4_])))
         {
            _loc2_ = this.a[_loc3_];
            this.a[_loc3_] = this.a[_loc4_];
            this.a[_loc4_] = _loc2_;
            _loc3_ = _loc4_;
            _loc4_ = _loc3_ >> 1;
         }
      }
      
      public function popMin() : Object
      {
         var _loc1_:Object = this.a[1];
         this.a[1] = this.a[this.a.length - 1];
         this.a.pop();
         return _loc1_;
      }
      
      public function pop() : Object
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Object = this.a[1];
         this.a[1] = this.a[this.a.length - 1];
         this.a.pop();
         var _loc4_:int = 1;
         var _loc5_:int = int(this.a.length);
         var _loc6_:int = _loc4_ << 1;
         var _loc7_:int = (_loc4_ << 1) + 1;
         while(_loc6_ < _loc5_)
         {
            if(_loc7_ < _loc5_)
            {
               _loc1_ = this.justMinFun(this.a[_loc7_],this.a[_loc6_]) ? _loc7_ : _loc6_;
            }
            else
            {
               _loc1_ = _loc6_;
            }
            if(!this.justMinFun(this.a[_loc1_],this.a[_loc4_]))
            {
               break;
            }
            _loc2_ = this.a[_loc4_];
            this.a[_loc4_] = this.a[_loc1_];
            this.a[_loc1_] = _loc2_;
            _loc4_ = _loc1_;
            _loc6_ = _loc4_ << 1;
            _loc7_ = _loc6_ + 1;
         }
         return _loc3_;
      }
   }
}

