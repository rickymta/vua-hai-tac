package train.map.astarHelp
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class AStar
   {
      
      private var _openHeap:BinaryHeap;
      
      private var _open:Array;
      
      private var _closed:Array;
      
      private var _grid:Grid;
      
      private var _startNode:Node;
      
      private var _endNode:Node;
      
      private var _path:Array;
      
      private var _heuristicFunc:Function;
      
      private var _cost:Number = 10;
      
      private var _offsetCost:Number = 14;
      
      private var _openDic:Dictionary;
      
      private var _closedDic:Dictionary;
      
      public function AStar()
      {
         this._heuristicFunc = this.euclidaion;
         super();
      }
      
      public function get Path() : Array
      {
         return this._path;
      }
      
      public function initGrid(param1:Grid) : void
      {
         this._grid = param1;
      }
      
      public function findPath(param1:int, param2:int, param3:int, param4:int, param5:Boolean = false, param6:int = 0) : Array
      {
         this._grid.initStartToEnd(param1,param2,param3,param4);
         this._openHeap = new BinaryHeap();
         this._open = new Array();
         this._closedDic = new Dictionary();
         this._openDic = new Dictionary();
         this._startNode = this._grid.startNode;
         this._endNode = this._grid.endNode;
         this._startNode.g = 0;
         this._startNode.h = this._heuristicFunc(this._startNode);
         this._startNode.f = this._startNode.g + this._startNode.h;
         return this.search(param5,param6);
      }
      
      public function search(param1:Boolean, param2:int = 0) : Array
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Node = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc3_:Node = this._startNode;
         var _loc4_:int = 0;
         while(_loc3_ != this._endNode)
         {
            _loc5_ = 0 > _loc3_.x - 1 ? 0 : int(_loc3_.x - 1);
            _loc6_ = 0 > _loc3_.y - 1 ? 0 : int(_loc3_.y - 1);
            _loc7_ = this._grid.numCols - 1 < _loc3_.x + 1 ? int(this._grid.numCols - 1) : int(_loc3_.x + 1);
            _loc8_ = this._grid.numRows - 1 < _loc3_.y + 1 ? int(this._grid.numRows - 1) : int(_loc3_.y + 1);
            _loc9_ = _loc5_;
            while(_loc9_ <= _loc7_)
            {
               _loc10_ = _loc6_;
               while(_loc10_ <= _loc8_)
               {
                  _loc11_ = this._grid.getNode(_loc9_,_loc10_);
                  if(!(_loc11_ == _loc3_ || !param1 && (!_loc11_.walkable || !this.testRadius(param2,_loc11_) || !this._grid.getNode(_loc11_.x,_loc3_.y).walkable || !this._grid.getNode(_loc3_.x,_loc11_.y).walkable)))
                  {
                     _loc12_ = this._cost;
                     if(_loc3_.x != _loc11_.x || _loc3_.y != _loc11_.y)
                     {
                        _loc12_ = this._offsetCost;
                     }
                     _loc13_ = _loc3_.g + _loc12_ * _loc11_.costMultiplier;
                     _loc14_ = this._heuristicFunc(_loc11_);
                     _loc15_ = _loc13_ + _loc14_;
                     if(this.isInnerList(this._openDic,_loc11_))
                     {
                        if(_loc11_.f > _loc15_)
                        {
                           _loc11_.f = _loc15_;
                           _loc11_.h = _loc14_;
                           _loc11_.g = _loc13_;
                           _loc11_.parent = _loc3_;
                        }
                     }
                     else if(!this.isInnerList(this._closedDic,_loc11_))
                     {
                        _loc11_.f = _loc15_;
                        _loc11_.h = _loc14_;
                        _loc11_.g = _loc13_;
                        _loc11_.parent = _loc3_;
                        this._openHeap.ins(_loc11_);
                        this._openDic[_loc11_] = true;
                     }
                  }
                  _loc10_++;
               }
               _loc9_++;
            }
            this._closedDic[_loc3_] = true;
            if(this._openHeap.a.length == 1)
            {
               return null;
            }
            _loc3_ = this._openHeap.pop() as Node;
            delete this._openDic[_loc3_];
            _loc4_++;
         }
         this.buildPath();
         return this._path;
      }
      
      public function testRadius(param1:int, param2:Node) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 == 0)
         {
            return true;
         }
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            _loc4_ = param2.x + _loc3_ + 1;
            if(_loc4_ >= this._grid.numCols)
            {
               return false;
            }
            if(!this._grid.getNode(_loc4_,param2.y).walkable)
            {
               return false;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            _loc4_ = param2.x - _loc3_ - 1;
            if(_loc4_ < 0)
            {
               return false;
            }
            if(!this._grid.getNode(_loc4_,param2.y).walkable)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public function correct(param1:int, param2:int, param3:int = 0) : Point
      {
         var _loc5_:Point = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(this.testRadius(param3,new Node(_loc6_,_loc7_)))
         {
            return null;
         }
         var _loc4_:int = int.MAX_VALUE;
         _loc6_ = 0;
         while(_loc6_ < this._grid.numCols)
         {
            _loc7_ = 0;
            while(_loc7_ < this._grid.numRows)
            {
               if(this.testRadius(param3,new Node(_loc6_,_loc7_)))
               {
                  _loc8_ = Math.pow(_loc6_ - param1,2) + Math.pow(_loc7_ - param2,2);
                  if(_loc8_ < _loc4_)
                  {
                     _loc4_ = _loc8_;
                     _loc5_ = new Point();
                     _loc5_ || _loc5_;
                     _loc5_.x = _loc6_;
                     _loc5_.y = _loc7_;
                  }
               }
               _loc7_++;
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function isInnerArr(param1:Array, param2:Object) : Boolean
      {
         return param1.indexOf(param2) != -1;
      }
      
      public function isInnerList(param1:Object, param2:Object) : Boolean
      {
         return param1[param2];
      }
      
      private function buildPath() : void
      {
         var _loc1_:Node = this._endNode;
         this._path = new Array();
         while(_loc1_ != this._startNode)
         {
            this._path.unshift(_loc1_);
            _loc1_ = _loc1_.parent;
         }
      }
      
      private function manhattan(param1:Node) : Number
      {
         return (Math.abs(this._endNode.x - param1.x) + Math.abs(this._endNode.y - param1.y)) * this._cost;
      }
      
      private function euclidaion(param1:Node) : Number
      {
         var _loc2_:Number = this._endNode.x - param1.x;
         var _loc3_:Number = this._endNode.y - param1.y;
         return Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_) * this._offsetCost;
      }
      
      private function diagonal(param1:Node) : Number
      {
         var _loc2_:Number = Math.abs(param1.x - this._endNode.x);
         var _loc3_:Number = Math.abs(param1.y - this._endNode.y);
         var _loc4_:Number = Math.min(_loc2_,_loc3_);
         var _loc5_:Number = _loc2_ + _loc3_;
         return this._cost * _loc4_ + this._offsetCost * (_loc5_ - _loc4_ * 2);
      }
   }
}

