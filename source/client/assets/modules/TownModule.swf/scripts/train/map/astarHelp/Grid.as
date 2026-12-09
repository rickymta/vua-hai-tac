package train.map.astarHelp
{
   public class Grid
   {
      
      private var _startNode:Node;
      
      private var _endNode:Node;
      
      private var _nodes:Object;
      
      private var _numCols:int;
      
      private var _numRows:int;
      
      private var _hinder:Object;
      
      public function Grid()
      {
         super();
      }
      
      public function initData(param1:Object, param2:int, param3:int) : void
      {
         this._nodes = new Array();
         this._hinder = param1;
         this._numCols = param2;
         this._numRows = param3;
         this.initNodes();
      }
      
      private function initNodes() : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Node = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._numCols)
         {
            !this._nodes[_loc1_] && (this._nodes[_loc1_] = new Array());
            _loc2_ = 0;
            while(_loc2_ < this._numRows)
            {
               _loc3_ = _loc1_ + "," + _loc2_;
               _loc4_ = new Node(_loc1_,_loc2_);
               this._hinder[_loc3_] && (_loc4_.walkable = false);
               this._nodes[_loc1_][_loc2_] = _loc4_;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function getNode(param1:int, param2:int) : Node
      {
         return this._nodes[param1][param2];
      }
      
      public function initStartToEnd(param1:int, param2:int, param3:int, param4:int) : void
      {
         this.setStartNode(param1,param2);
         this.setEndNode(param3,param4);
      }
      
      public function setEndNode(param1:int, param2:int) : void
      {
         this._endNode = this.getNode(param1,param2) as Node;
      }
      
      public function setStartNode(param1:int, param2:int) : void
      {
         this._startNode = this.getNode(param1,param2) as Node;
      }
      
      public function get startNode() : Node
      {
         return this._startNode;
      }
      
      public function get endNode() : Node
      {
         return this._endNode;
      }
      
      public function get numCols() : int
      {
         return this._numCols;
      }
      
      public function get numRows() : int
      {
         return this._numRows;
      }
      
      public function checkNode(param1:int, param2:int) : Boolean
      {
         if(param1 < 0 || param2 < 0 || param1 >= this._numCols || param2 >= this._numRows)
         {
            return false;
         }
         return true;
      }
   }
}

