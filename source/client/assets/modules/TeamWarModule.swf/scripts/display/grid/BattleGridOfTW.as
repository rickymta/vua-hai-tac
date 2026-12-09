package display.grid
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   
   public class BattleGridOfTW extends GridOfTW
   {
      
      public function BattleGridOfTW()
      {
         super();
      }
      
      public function reset() : void
      {
         var _loc1_:uint = this.boardList.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            this.boardList[_loc2_].resetPlayerData();
            _loc2_++;
         }
      }
      
      public function indexAttackPosition(param1:ParallelogramOfTW) : ParallelogramOfTW
      {
         var _loc2_:ParallelogramOfTW = null;
         if(param1.teamid == 1)
         {
            _loc2_ = this.getRight(param1.xIndex,param1.yIndex);
         }
         else
         {
            _loc2_ = this.getLeft(param1.xIndex,param1.yIndex);
         }
         return _loc2_;
      }
      
      public function hasBehandPostion(param1:ParallelogramOfTW) : Boolean
      {
         var _loc2_:Point = null;
         if(param1.teamid == 1)
         {
            _loc2_ = this.getLeftIndex(param1.xIndex,param1.yIndex);
         }
         else
         {
            _loc2_ = this.getRightIndex(param1.xIndex,param1.yIndex);
         }
         return this.hasParallelogram(_loc2_.x,_loc2_.y);
      }
      
      public function indexBehandPostion(param1:ParallelogramOfTW) : ParallelogramOfTW
      {
         var _loc2_:ParallelogramOfTW = null;
         if(param1.teamid == 1)
         {
            _loc2_ = this.getLeft(param1.xIndex,param1.yIndex);
         }
         else
         {
            _loc2_ = this.getRight(param1.xIndex,param1.yIndex);
         }
         return _loc2_;
      }
      
      public function centerPoint(param1:ParallelogramOfTW) : ParallelogramOfTW
      {
         if(param1.teamid == 1)
         {
            return this.index(3,param1.yIndex);
         }
         return this.index(4,param1.yIndex);
      }
      
      public function sameLineArmyFixed(param1:ParallelogramOfTW, param2:ParallelogramOfTW) : ParallelogramOfTW
      {
         if(param1.teamid == 1)
         {
            return this.index(4,param2.yIndex);
         }
         return this.index(3,param2.yIndex);
      }
      
      public function getLineBoardsFromLeftToRight(param1:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc2_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         if(param1 < this._yNumber)
         {
            _loc2_ = new Vector.<ParallelogramOfTW>();
            _loc3_ = param1 * _xNumber;
            _loc4_ = 0;
            while(_loc4_ < this._xNumber)
            {
               _loc2_.push(this.boardList[_loc4_ + _loc3_]);
               _loc4_++;
            }
            return _loc2_;
         }
         throw new Error("Grid::getLineBoards 越界");
      }
      
      public function getLineBoardsFromRightToLeft(param1:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc2_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         if(param1 < this._yNumber)
         {
            _loc2_ = new Vector.<ParallelogramOfTW>();
            _loc3_ = (param1 + 1) * _xNumber - 1;
            _loc4_ = 0;
            while(_loc4_ < _xNumber - 1)
            {
               _loc2_.push(this.boardList[_loc3_ - _loc4_]);
               _loc4_++;
            }
            return _loc2_;
         }
         throw new Error("Grid::getLineBoards 越界");
      }
      
      public function getTeamALine(param1:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc2_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         if(param1 < this._yNumber)
         {
            _loc2_ = new Vector.<ParallelogramOfTW>();
            _loc3_ = param1 * _xNumber - 1 + 3;
            _loc4_ = 0;
            while(_loc4_ <= 2)
            {
               _loc2_.push(this.boardList[_loc3_ - _loc4_]);
               _loc4_++;
            }
            return _loc2_;
         }
         throw new Error("Grid::getLineBoards 越界");
      }
      
      public function getTeamBLine(param1:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc2_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         if(param1 < this._yNumber)
         {
            _loc2_ = new Vector.<ParallelogramOfTW>();
            _loc3_ = param1 * _xNumber - 1 + 6;
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc2_.push(this.boardList[_loc3_ + _loc4_]);
               _loc4_++;
            }
            return _loc2_;
         }
         throw new Error("Grid::getLineBoards 越界");
      }
      
      public function getCrossAt(param1:uint, param2:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc4_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:Vector.<ParallelogramOfTW> = new Vector.<ParallelogramOfTW>();
         var _loc5_:ParallelogramOfTW = this.index(param1,param2);
         var _loc6_:uint = 0;
         var _loc7_:uint = this._yNumber;
         var _loc8_:uint = _loc5_.xIndex < 3 ? 0 : 5;
         var _loc9_:uint = _loc5_.xIndex < 3 ? 2 : this._yNumber;
         _loc3_.push(_loc5_);
         _loc4_ = this.getDirection(_loc5_,3,1);
         if((Boolean(_loc4_)) && _loc4_.length > 0)
         {
            _loc3_ = _loc3_.concat(_loc4_);
         }
         _loc4_ = this.getDirection(_loc5_,3,2);
         if((Boolean(_loc4_)) && _loc4_.length > 0)
         {
            _loc3_ = _loc3_.concat(_loc4_);
         }
         _loc4_ = this.getDirection(_loc5_,3,3);
         if((Boolean(_loc4_)) && _loc4_.length > 0)
         {
            _loc3_ = _loc3_.concat(_loc4_);
         }
         _loc4_ = this.getDirection(_loc5_,3,4);
         if((Boolean(_loc4_)) && _loc4_.length > 0)
         {
            _loc3_ = _loc3_.concat(_loc4_);
         }
         return _loc3_;
      }
      
      public function getObliqueRightLine(param1:uint, param2:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc4_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:ParallelogramOfTW = this.index(param1,param2);
         var _loc5_:uint = 0;
         var _loc6_:uint = 2;
         var _loc7_:uint = _loc3_.xIndex < 3 ? 0 : 5;
         var _loc8_:uint = _loc3_.xIndex < 3 ? 2 : uint(this._xNumber - 1);
         var _loc9_:uint = uint(_loc3_.xIndex);
         var _loc10_:uint = uint(_loc3_.yIndex);
         var _loc11_:Boolean = true;
         if(_loc3_)
         {
            _loc4_ = new Vector.<ParallelogramOfTW>();
            while(_loc11_)
            {
               if(this.isOnPlayersArea(param1 - 1,param2 - 1))
               {
                  _loc4_.push(this.index(param1 - 1,param2 - 1));
               }
               if(this.isOnPlayersArea(param1 + 1,param2 + 1))
               {
                  _loc4_.push(this.index(param1 + 1,param2 + 1));
               }
            }
         }
         return _loc4_;
      }
      
      public function indexByGridid(param1:uint) : ParallelogramOfTW
      {
         if(param1 > 8)
         {
            return this.indexTeamBInfo(param1 - 8);
         }
         return this.indexTeamAInfo(param1);
      }
      
      private function getDirection(param1:ParallelogramOfTW, param2:uint, param3:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc4_:Vector.<ParallelogramOfTW> = new Vector.<ParallelogramOfTW>();
         var _loc5_:uint = 0;
         var _loc6_:uint = 2;
         var _loc7_:uint = param1.xIndex < 3 ? 0 : 5;
         var _loc8_:uint = param1.xIndex < 3 ? 2 : uint(this._xNumber - 1);
         var _loc9_:uint = uint(param1.xIndex);
         var _loc10_:uint = uint(param1.yIndex);
         var _loc11_:Boolean = true;
         while(_loc11_)
         {
            switch(param3)
            {
               case 1:
                  if(_loc10_ - 1 >= _loc5_)
                  {
                     _loc10_--;
                     _loc4_.push(this.index(_loc9_,_loc10_));
                  }
                  else
                  {
                     _loc11_ = false;
                  }
                  break;
               case 2:
                  if(_loc9_ + 1 <= _loc8_)
                  {
                     _loc9_ += 1;
                     _loc4_.push(this.index(_loc9_,_loc10_));
                  }
                  else
                  {
                     _loc11_ = false;
                  }
                  break;
               case 3:
                  if(_loc10_ + 1 <= _loc6_)
                  {
                     _loc10_ += 1;
                     _loc4_.push(this.index(_loc9_,_loc10_));
                  }
                  else
                  {
                     _loc11_ = false;
                  }
                  break;
               case 4:
                  if(_loc9_ - 1 >= _loc7_)
                  {
                     _loc9_--;
                     _loc4_.push(this.index(_loc9_,_loc10_));
                  }
                  else
                  {
                     _loc11_ = false;
                  }
                  break;
               default:
                  _loc11_ = false;
            }
         }
         return _loc4_;
      }
      
      public function getRowBoardsFromUpToDown(param1:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc2_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         if(param1 < this._xNumber)
         {
            _loc2_ = new Vector.<ParallelogramOfTW>();
            _loc3_ = 0;
            while(_loc3_ < this._yNumber)
            {
               _loc4_ = param1 + _loc3_ * _xNumber;
               _loc2_.push(this.boardList[_loc4_]);
               _loc3_++;
            }
            return _loc2_;
         }
         throw new Error("Grid::getLineBoards 越界");
      }
      
      public function getRowBoardsFromDownToUp(param1:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc2_:Vector.<ParallelogramOfTW> = null;
         var _loc3_:* = 0;
         var _loc4_:uint = 0;
         if(param1 < this._xNumber)
         {
            _loc2_ = new Vector.<ParallelogramOfTW>();
            _loc3_ = int(_yNumber - 1);
            while(_loc3_ >= 0)
            {
               _loc4_ = param1 + _loc3_ * _xNumber;
               _loc2_.push(this.boardList[_loc4_]);
               _loc3_--;
            }
            return _loc2_;
         }
         throw new Error("Grid::getLineBoards 越界");
      }
      
      public function getFourPointAt(param1:uint, param2:uint) : Vector.<ParallelogramOfTW>
      {
         var _loc3_:Vector.<ParallelogramOfTW> = null;
         if(this.isOnPlayersArea(param1,param2))
         {
            _loc3_ = new Vector.<ParallelogramOfTW>();
            if(this.isOnPlayersAreaWithPoint(getLeftUpIndex(param1,param2)))
            {
               _loc3_.push(this.getLeftUp(param1,param2));
            }
            if(this.isOnPlayersAreaWithPoint(getRightUpIndex(param1,param2)))
            {
               _loc3_.push(this.getRightUp(param1,param2));
            }
            if(this.isOnPlayersAreaWithPoint(getRightDownIndex(param1,param2)))
            {
               _loc3_.push(this.getRightDown(param1,param2));
            }
            if(this.isOnPlayersAreaWithPoint(getLeftDownIndex(param1,param2)))
            {
               _loc3_.push(this.getLeftDown(param1,param2));
            }
         }
         return _loc3_;
      }
      
      public function isOnPlayersArea(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         if(hasParallelogram(param1,param2))
         {
            _loc3_ = 0;
            _loc4_ = 2;
            _loc5_ = param1 < 3 ? 0 : 5;
            _loc6_ = param1 < 3 ? 2 : uint(this._xNumber - 1);
            if(param1 >= _loc5_ && param1 <= _loc6_ && param2 >= _loc3_ && param2 <= _loc4_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function isOnPlayersAreaWithPoint(param1:Point) : Boolean
      {
         return this.isOnPlayersArea(param1.x,param1.y);
      }
      
      public function indexTeamBInfo(param1:uint) : ParallelogramOfTW
      {
         var _loc2_:int = -1;
         var _loc3_:int = -1;
         switch(param1)
         {
            case 0:
               _loc2_ = 5;
               _loc3_ = 0;
               break;
            case 1:
               _loc2_ = 5;
               _loc3_ = 1;
               break;
            case 2:
               _loc2_ = 5;
               _loc3_ = 2;
               break;
            case 3:
               _loc2_ = 6;
               _loc3_ = 0;
               break;
            case 4:
               _loc2_ = 6;
               _loc3_ = 1;
               break;
            case 5:
               _loc2_ = 6;
               _loc3_ = 2;
               break;
            case 6:
               _loc2_ = 7;
               _loc3_ = 0;
               break;
            case 7:
               _loc2_ = 7;
               _loc3_ = 1;
               break;
            case 8:
               _loc2_ = 7;
               _loc3_ = 2;
         }
         return this.index(_loc2_,_loc3_);
      }
      
      public function get teamACenterPoint() : ParallelogramOfTW
      {
         return this.index(1,1);
      }
      
      public function get teamBCenterPoint() : ParallelogramOfTW
      {
         return this.index(6,1);
      }
      
      public function indexTeamAInfo(param1:uint) : ParallelogramOfTW
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         switch(param1)
         {
            case 0:
               _loc2_ = 2;
               _loc3_ = 0;
               break;
            case 1:
               _loc2_ = 2;
               _loc3_ = 1;
               break;
            case 2:
               _loc2_ = 2;
               _loc3_ = 2;
               break;
            case 3:
               _loc2_ = 1;
               _loc3_ = 0;
               break;
            case 4:
               _loc2_ = 1;
               _loc3_ = 1;
               break;
            case 5:
               _loc2_ = 1;
               _loc3_ = 2;
               break;
            case 6:
               _loc2_ = 0;
               _loc3_ = 0;
               break;
            case 7:
               _loc2_ = 0;
               _loc3_ = 1;
               break;
            case 8:
               _loc2_ = 0;
               _loc3_ = 2;
         }
         return this.index(_loc2_,_loc3_);
      }
      
      public function GridIndexToTeamBIndex(param1:uint, param2:uint) : uint
      {
         if(param1 == 5 && param2 == 0)
         {
            return 0;
         }
         if(param1 == 5 && param2 == 1)
         {
            return 1;
         }
         if(param1 == 5 && param2 == 2)
         {
            return 2;
         }
         if(param1 == 6 && param2 == 0)
         {
            return 3;
         }
         if(param1 == 6 && param2 == 1)
         {
            return 4;
         }
         if(param1 == 6 && param2 == 2)
         {
            return 5;
         }
         if(param1 == 7 && param2 == 0)
         {
            return 6;
         }
         if(param1 == 7 && param2 == 1)
         {
            return 7;
         }
         if(param1 == 7 && param2 == 2)
         {
            return 8;
         }
         return 99999;
      }
      
      public function getTeamBPosion(param1:ParallelogramOfTW) : uint
      {
         return this.GridIndexToTeamBIndex(param1.xIndex,param1.yIndex);
      }
      
      override public function drawBoard(param1:ParallelogramOfTW, param2:Sprite, param3:uint = 0) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Vector.<Point> = param1.drawingLinePointList;
         param2.graphics.lineStyle(1,16777215);
         if(param3 > 0)
         {
            param2.graphics.beginFill(param3);
         }
         param2.graphics.moveTo(_loc4_[0].x,_loc4_[0].y);
         param2.graphics.lineTo(_loc4_[1].x,_loc4_[1].y);
         param2.graphics.lineTo(_loc4_[2].x,_loc4_[2].y);
         param2.graphics.lineTo(_loc4_[3].x,_loc4_[3].y);
         param2.graphics.lineTo(_loc4_[0].x,_loc4_[0].y);
         param2.graphics.endFill();
         param2.graphics.moveTo(0,0);
         param2.graphics.beginFill(param3);
         param2.graphics.drawRect(param1.centerPoint.x,param1.centerPoint.y,1,1);
         param2.graphics.endFill();
         var _loc5_:TextField = new TextField();
         param2.addChild(_loc5_);
         _loc5_.text = "x:" + param1.xIndex + ",y:" + param1.yIndex + ",\n";
         if(param1.teamid <= 1)
         {
            _loc6_ = int(this.getTeamAPosion(param1));
            if(_loc6_ < 9999)
            {
               _loc5_.appendText("index:" + _loc6_);
            }
         }
         else
         {
            _loc6_ = int(this.getTeamBPosion(param1));
            if(_loc6_ < 9999)
            {
               _loc5_.appendText("index:" + _loc6_);
            }
         }
         _loc5_.textColor = 65280;
         _loc5_.x = param1.centerPoint.x;
         _loc5_.y = param1.centerPoint.y;
         _loc5_.mouseEnabled = false;
         _loc5_.mouseWheelEnabled = false;
         _loc5_.selectable = false;
      }
      
      public function getTeamAPosion(param1:ParallelogramOfTW) : uint
      {
         return this.GridIndexToTeamAIndex(param1.xIndex,param1.yIndex);
      }
      
      public function GridIndexToTeamAIndex(param1:uint, param2:uint) : uint
      {
         if(param1 == 2 && param2 == 0)
         {
            return 0;
         }
         if(param1 == 2 && param2 == 1)
         {
            return 1;
         }
         if(param1 == 2 && param2 == 2)
         {
            return 2;
         }
         if(param1 == 1 && param2 == 0)
         {
            return 3;
         }
         if(param1 == 1 && param2 == 1)
         {
            return 4;
         }
         if(param1 == 1 && param2 == 2)
         {
            return 5;
         }
         if(param1 == 0 && param2 == 0)
         {
            return 6;
         }
         if(param1 == 0 && param2 == 1)
         {
            return 7;
         }
         if(param1 == 0 && param2 == 2)
         {
            return 8;
         }
         return 99999;
      }
   }
}

