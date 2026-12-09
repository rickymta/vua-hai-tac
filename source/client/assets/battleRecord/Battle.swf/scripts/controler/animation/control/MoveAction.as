package controler.animation.control
{
   import display.AbBaseRenderItem;
   import display.IRenderAble;
   import flash.geom.Point;
   import util.TransFormToolOfBattleNineGrid;
   
   public class MoveAction implements IRenderAble
   {
      
      private var _role:AbBaseRenderItem;
      
      private var _startPoint:Point;
      
      private var _endPoint:Point;
      
      private var _currentPoint:Point;
      
      private var _totalTime:uint = 6;
      
      private var _xStepMove:Number;
      
      private var _yStepMove:Number;
      
      private var _addon:Number = 0;
      
      private var _runningPercent:Number = 0;
      
      private var _endRecallFunction:Function;
      
      private var _moveList:Vector.<AbBaseRenderItem>;
      
      public function MoveAction(param1:Point, param2:Point, param3:Vector.<AbBaseRenderItem>, param4:Boolean, param5:Function)
      {
         super();
         this._startPoint = param1;
         this._endPoint = param2;
         this._xStepMove = (this._endPoint.x - this._startPoint.x) / 5;
         this._yStepMove = (this._endPoint.y - this._startPoint.y) / 5;
         this._moveList = param3;
         this._role = param3[0];
         this._totalTime = this._role.totalFrames;
         if(this._totalTime < 11)
         {
            this._totalTime = 11;
         }
         if(param4)
         {
            TransFormToolOfBattleNineGrid.flop(this._role);
         }
         this._endRecallFunction = param5;
      }
      
      public function upDate() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         ++this._runningPercent;
         if(this._runningPercent < this._totalTime)
         {
            _loc1_ = this._moveList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               if(this._runningPercent > 5 && this._runningPercent < 11)
               {
                  this._moveList[_loc2_].x += this._xStepMove;
                  this._moveList[_loc2_].y += this._yStepMove;
               }
               this._moveList[_loc2_].upDate();
               _loc2_++;
            }
         }
         else
         {
            if(this._role)
            {
               _loc3_ = this._moveList.length;
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  this._moveList[_loc4_].x = this._endPoint.x;
                  this._moveList[_loc4_].y = this._endPoint.y;
                  _loc4_++;
               }
            }
            if(this._endRecallFunction != null)
            {
               this._endRecallFunction();
            }
            this.dispose();
         }
      }
      
      public function dispose() : void
      {
         if(this._role)
         {
            this._role.filters = [];
            this._role = null;
         }
         this._moveList = null;
         this._startPoint = null;
         this._endPoint = null;
         this._endRecallFunction = null;
      }
   }
}

