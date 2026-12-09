package controler.parser.skill
{
   import controler.BattleConstNames;
   import display.grid.Parallelogram;
   import sourceManager.SourceManager;
   
   public class BattleSkillPlayNodesParser
   {
      
      private var _nodeList:BattleSkillOrderNodeParser;
      
      private var _gridRootNode:BattleSkillGridOrderNode;
      
      private var _commandOrder:String;
      
      private var _isTeamA:Boolean;
      
      private var _centerPoint:Parallelogram;
      
      public function BattleSkillPlayNodesParser()
      {
         super();
      }
      
      public function startParse(param1:String = "Ic0D0sc0D-1sc-1D-1sc-2D0sc-2D-1sc-1D0sc-2D1sc-1D1sc0D1sc1D1sc1D0sc1D-1sc-2D2sc-1D2sc0D2sc1D2sc2D2sc2D1sc2D0sc2D-1sc2D-2sc0D-2sc1D-2sc-1D-2sc-2D-2sB", param2:Boolean = false) : void
      {
         var _loc3_:Vector.<Parallelogram> = null;
         this._isTeamA = param2;
         if(param1)
         {
            !this._nodeList && (this._nodeList = new BattleSkillOrderNodeParser());
            this._nodeList.parseCommand(param1);
            this._gridRootNode = new BattleSkillGridOrderNode();
            this.parseNextNode(this._nodeList.rootNode,this._gridRootNode);
         }
      }
      
      private function parseNextNode(param1:BattleSkillOrderNode, param2:BattleSkillGridOrderNode) : BattleSkillGridOrderNode
      {
         var _loc4_:Vector.<BattleSkillOrderNode> = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc3_:BattleSkillGridOrderNode = new BattleSkillGridOrderNode();
         if(param1.hasChild)
         {
            _loc4_ = param1.children;
            _loc5_ = _loc4_.length;
            param2.appendChild(_loc3_);
            _loc3_.nodeType = param1.nodeType;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               this.parseNextNode(_loc4_[_loc6_],_loc3_);
               _loc6_++;
            }
         }
         else if(param1.nodeType == BattleConstNames.NODE_ANIMATION)
         {
            _loc3_.nodeType = param1.nodeType;
            _loc3_.value = this.getIndexValueOnGrid(param1.value,this._isTeamA);
            param2.appendChild(_loc3_);
         }
         return this._gridRootNode;
      }
      
      private function getIndexValueOnGrid(param1:String, param2:Boolean) : uint
      {
         var _loc4_:Parallelogram = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:uint = 0;
         var _loc3_:Array = param1.split(BattleConstNames.NODE_SPLITE);
         if(!param2)
         {
            _loc4_ = SourceManager.instance.grid.teamBCenterPoint;
            _loc5_ = this._centerPoint.xIndex + int(_loc3_[0]);
            _loc6_ = this._centerPoint.yIndex + int(_loc3_[1]);
            _loc7_ = SourceManager.instance.grid.GridIndexToTeamBIndex(_loc5_,_loc6_);
         }
         else
         {
            _loc4_ = SourceManager.instance.grid.teamACenterPoint;
            _loc5_ = this._centerPoint.xIndex + this.flopX(int(_loc3_[0]));
            _loc6_ = this._centerPoint.yIndex + this.flopY(int(_loc3_[1]));
            _loc7_ = SourceManager.instance.grid.gridIndexToTeamAIndex(_loc5_,_loc6_);
         }
         if(!SourceManager.instance.grid.hasParallelogram(_loc5_,_loc6_))
         {
            _loc7_ = BattleConstNames.NULL_NODE;
         }
         return _loc7_;
      }
      
      private function flopX(param1:int) : int
      {
         return -param1;
      }
      
      private function flopY(param1:int) : int
      {
         return param1;
      }
      
      public function get gridRootNode() : BattleSkillGridOrderNode
      {
         return this._gridRootNode;
      }
      
      public function set centerPoint(param1:Parallelogram) : void
      {
         this._centerPoint = param1;
      }
   }
}

