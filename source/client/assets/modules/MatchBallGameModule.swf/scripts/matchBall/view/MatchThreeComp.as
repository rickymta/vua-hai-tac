package matchBall.view
{
   import com.greensock.TweenLite;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.Point;
   import flash.text.*;
   import flash.ui.Mouse;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class MatchThreeComp extends MovieClip
   {
      
      private static const numPieces:uint = 7;
      
      private static const spacing:Number = 50;
      
      private static const offsetX:Number = 120;
      
      private static const offsetY:Number = 30;
      
      private var grid:Array;
      
      private var gameSprite:Sprite;
      
      public var firstPiece:Piece;
      
      private var secondPiece:Piece;
      
      private var isDropping:Boolean;
      
      private var isSwapping:Boolean;
      
      private var gameScore:int;
      
      private var rowMAX:int = 7;
      
      private var colMAX:int = 8;
      
      public var endBtn:Button;
      
      public var refreshBtn:Button;
      
      public var fullBtn:Button;
      
      private var sixSpXYArr:Array = [];
      
      private var tweenIndexKey:uint = 0;
      
      public var stepNum:int;
      
      public var leftPlayNum:int;
      
      public var elementObj:Object;
      
      private var mcIndex:int;
      
      private var matchesCompArr:Array = [];
      
      private var compBg:UISkin;
      
      public var matrixArr:Array = [];
      
      public var matrixIndex:int = 0;
      
      public var ringGrainMove:GrainMove;
      
      public var comboCount:int;
      
      public var ballCanMoveBoolen:Boolean = true;
      
      public var clearStonesArr:Array = [];
      
      public var endPoint:Point;
      
      public var mcBallPlayArr:Array = [];
      
      private var ballIndexKey:uint = 0;
      
      private var mouseIconMC:MovieClip;
      
      public var addNewGuildB:Boolean;
      
      private var isShowMouse:Boolean = true;
      
      private var addFirstMoveB:Boolean;
      
      private var addFirstMoveSp:UISprite;
      
      private var addFirstMoveBg:UISkin;
      
      private var addFirstMoveLb:Label;
      
      public var clickShowGuildTipsB:Boolean;
      
      public var batchScoreArr:Array = [];
      
      public var batchBurnMCPlayB:Boolean;
      
      public var batchBurnCD:int;
      
      public var secondPieceAddCD:int;
      
      private var secondPieceXY:Piece;
      
      private var secondPieceAddB:Boolean;
      
      private var isInFirstGuildBoolen:Boolean = false;
      
      public var endPointFinal:Point;
      
      private var tweenCollect:Object = {};
      
      private var ballCollect:Object = {};
      
      public function MatchThreeComp()
      {
         super();
      }
      
      public function startMatchThree() : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         this.grid = new Array();
         var _loc1_:int = 0;
         while(_loc1_ < this.colMAX)
         {
            this.grid.push(new Array());
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.colMAX)
         {
            _loc3_ = 0;
            while(_loc3_ < this.rowMAX)
            {
               if((_loc2_ + _loc3_) % 2 == 0)
               {
                  _loc4_ = "elementTintBg";
               }
               else
               {
                  _loc4_ = "elementDeepBg";
               }
               this.compBg = UIManager.getUISkin(_loc4_);
               addChild(this.compBg);
               this.compBg.x = _loc2_ * spacing + offsetX + 30;
               this.compBg.y = _loc3_ * spacing + offsetY + 25;
               _loc3_++;
            }
            _loc2_++;
         }
         this.setUpGrid();
         this.isDropping = false;
         this.isSwapping = false;
         this.gameScore = 0;
         addEventListener(Event.ENTER_FRAME,this.movePieces);
         Core.stg.addEventListener(MouseEvent.MOUSE_MOVE,this.moveHandler);
      }
      
      public function setUpGrid() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this.gameSprite = new Sprite();
         this.batchScoreArr = [];
         _loc1_ = 0;
         while(_loc1_ < this.colMAX)
         {
            _loc2_ = 0;
            while(_loc2_ < this.rowMAX)
            {
               this.addPiece(_loc1_,_loc2_);
               _loc2_++;
            }
            _loc1_++;
         }
         addChild(this.gameSprite);
         this.secondPieceAddB = this.addNewGuildB;
         if(this.addNewGuildB)
         {
            this.addBlackSpPiece();
         }
         if(this.mouseIconMC)
         {
            this.removeChild(this.mouseIconMC);
         }
         this.mouseIconMC = AssetManager.getMc("mouseMC");
         this.mouseIconMC.visible = false;
         this.mouseIconMC.mouseChildren = false;
         this.mouseIconMC.mouseEnabled = false;
         addChild(this.mouseIconMC);
      }
      
      public function refreshGrid() : void
      {
         while(this.gameSprite.numChildren > 0)
         {
            this.gameSprite.removeChildAt(0);
         }
         this.gameSprite = null;
         this.setUpGrid();
      }
      
      public function addPiece(param1:int, param2:int) : Piece
      {
         var _loc3_:int = int(this.elementObj[param1 + "," + param2][0]);
         var _loc4_:Piece = new Piece(_loc3_);
         _loc4_.x = param1 * spacing + offsetX;
         _loc4_.y = param2 * spacing + offsetY;
         _loc4_.col = param1;
         _loc4_.row = param2;
         _loc4_.type = this.elementObj[param1 + "," + param2][0];
         _loc4_.selectType = this.elementObj[param1 + "," + param2][1];
         this.batchScoreArr.push(_loc4_.type);
         if(_loc4_.selectType == 1)
         {
            _loc4_.selectBg.visible = true;
            this.firstPiece = _loc4_;
         }
         else
         {
            _loc4_.selectBg.visible = false;
         }
         this.gameSprite.addChild(_loc4_);
         this.grid[param1][param2] = _loc4_;
         _loc4_.addEventListener(MouseEvent.CLICK,this.clickPiece);
         _loc4_.addEventListener(MouseEvent.MOUSE_OVER,this.overHandler);
         _loc4_.addEventListener(MouseEvent.MOUSE_OUT,this.outHandler);
         return _loc4_;
      }
      
      public function batchBurnBallMC() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Piece = null;
         var _loc4_:PointBurst = null;
         this.batchBurnCD = 0;
         var _loc1_:int = 0;
         while(_loc1_ < this.colMAX)
         {
            _loc2_ = 0;
            while(_loc2_ < this.rowMAX)
            {
               if(this.gameSprite.contains(this.grid[_loc1_][_loc2_]))
               {
                  _loc3_ = Piece(this.grid[_loc1_][_loc2_]);
                  if(_loc3_.type != 7)
                  {
                     _loc4_ = new PointBurst(this,0,_loc3_.x + 50,_loc3_.y + 50,_loc3_.type);
                  }
                  this.gameSprite.removeChild(_loc3_);
                  this.grid[_loc1_][_loc2_] = null;
               }
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function addBlackSpPiece(param1:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Piece = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.colMAX)
         {
            _loc3_ = 0;
            while(_loc3_ < this.rowMAX)
            {
               _loc4_ = Piece(this.grid[_loc2_][_loc3_]);
               if(!param1)
               {
                  if(this.firstPiece.row == _loc4_.row && Math.abs(this.firstPiece.col - _loc4_.col) == 1)
                  {
                     _loc4_.filters = [];
                     _loc4_.mouseChildren = true;
                     _loc4_.mouseEnabled = true;
                     if(!this.addFirstMoveB)
                     {
                        this.secondPieceXY = _loc4_;
                     }
                  }
                  else if(this.firstPiece.col == _loc4_.col && Math.abs(this.firstPiece.row - _loc4_.row) == 1)
                  {
                     _loc4_.filters = [];
                     _loc4_.mouseChildren = true;
                     _loc4_.mouseEnabled = true;
                     if(!this.addFirstMoveB)
                     {
                        this.secondPieceXY = _loc4_;
                     }
                  }
                  else
                  {
                     _loc4_.filters = [FilterLib.enbaleFilter];
                     _loc4_.mouseChildren = false;
                     _loc4_.mouseEnabled = false;
                  }
               }
               else
               {
                  _loc4_.filters = [];
                  _loc4_.mouseChildren = true;
                  _loc4_.mouseEnabled = true;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         if(this.addNewGuildB)
         {
            this.isInFirstGuildBoolen = true;
            this.addNewGuildIcon(this.firstPiece,Globalization.getString("elementSys.26"),5);
         }
         this.firstPiece.filters = [];
         this.firstPiece.mouseChildren = true;
         this.firstPiece.mouseEnabled = true;
      }
      
      private function addNewGuildIcon(param1:Piece, param2:String, param3:int) : void
      {
         this.addFirstMoveSp = new UISprite();
         addChild(this.addFirstMoveSp);
         this.addFirstMoveSp.x = param1.x - 15;
         this.addFirstMoveSp.y = param1.y - 65;
         this.addFirstMoveBg = UIManager.getUISkin("elementGuildDown");
         this.addFirstMoveSp.addChild(this.addFirstMoveBg);
         this.addFirstMoveLb = this.addFirstMoveSp.addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this.addFirstMoveLb.width = 120;
         this.addFirstMoveLb.wordWrap = true;
         this.addFirstMoveLb.x = 9;
         this.addFirstMoveLb.y = param3;
         this.addFirstMoveLb.text = param2;
      }
      
      public function removeNewGuildIcon() : void
      {
         if(Boolean(this.addFirstMoveSp) && Boolean(this.addFirstMoveSp.parent))
         {
            this.addFirstMoveSp.parent.removeChild(this.addFirstMoveSp);
         }
      }
      
      public function setSpXY(param1:Array) : void
      {
         this.sixSpXYArr = param1;
      }
      
      public function begainMatrixArrValue() : void
      {
         if(this.matrixIndex < this.matrixArr.length)
         {
            this.elementObj = this.matrixArr[this.matrixIndex].matrix;
            this.clearStonesArr = this.matrixArr[this.matrixIndex].clearStones;
            this.findAndRemoveMatches();
            this.matrixIndex += 1;
         }
         else
         {
            this.refreshGrid();
            AppFacade.instance.sendNotification(NoticeConst.REFRESH_FINAL_ELEMENT_SCORE,this.comboCount);
            this.comboCount = 0;
            this.mcBallPlayArr = [];
         }
      }
      
      public function playAnimation(param1:Point, param2:Point, param3:int) : void
      {
         var _loc4_:Point = param2;
         var _loc5_:Number = 0.7;
         var _loc6_:Number = 0.5;
         var _loc7_:int = 4;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_ - 1)
         {
            ++this.ballIndexKey;
            if(_loc9_ == 2)
            {
               _loc8_ = true;
            }
            else
            {
               _loc8_ = false;
            }
            this.animationHandler(_loc4_,_loc5_,param1,param3,_loc8_);
            _loc6_ += _loc5_;
            _loc9_++;
         }
      }
      
      private function animationHandler(param1:Point, param2:Number, param3:Point, param4:int, param5:Boolean) : void
      {
         var lastTime:Number;
         var mc:UISkin;
         var curEndP:Point;
         var t:uint = 0;
         var point:Point = param1;
         var baseTime:Number = param2;
         var startPoint:Point = param3;
         var ballType:int = param4;
         var resetPlay:Boolean = param5;
         var playReset:Boolean = resetPlay;
         ++this.tweenIndexKey;
         t = this.tweenIndexKey;
         lastTime = 0;
         lastTime = baseTime + Math.random() * 0.5;
         mc = UIManager.getUISkin("elementRing" + ballType);
         mc.x = startPoint.x + 25;
         mc.y = startPoint.y;
         this.addChild(mc);
         curEndP = this.globalToLocal(point);
         if(playReset)
         {
            this.tweenCollect[this.tweenIndexKey] = TweenLite.to(mc,lastTime,{
               "x":curEndP.x,
               "y":curEndP.y,
               "onComplete":function onComplete():void
               {
                  var _loc1_:* = tweenCollect[t];
                  if(_loc1_)
                  {
                     if(_loc1_.target)
                     {
                        DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                     }
                     _loc1_.kill();
                  }
                  delete tweenCollect[t];
                  mcIndex += 1;
                  turnPlayBurnMc();
               }
            });
         }
         else
         {
            this.tweenCollect[this.tweenIndexKey] = TweenLite.to(mc,lastTime,{
               "x":curEndP.x,
               "y":curEndP.y,
               "onComplete":function onComplete():void
               {
                  var _loc1_:* = tweenCollect[t];
                  if(_loc1_)
                  {
                     if(_loc1_.target)
                     {
                        DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                     }
                     _loc1_.kill();
                  }
                  delete tweenCollect[t];
               }
            });
         }
      }
      
      public function totalBallPlay(param1:Point) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Number = 0.5;
         var _loc3_:Number = 1;
         var _loc4_:int = 0;
         while(_loc4_ < this.mcBallPlayArr.length)
         {
            _loc3_ = 1;
            _loc5_ = 5;
            _loc6_ = 0;
            while(_loc6_ < _loc5_ - 1)
            {
               ++this.ballIndexKey;
               this.totalBallMove(int(this.mcBallPlayArr[_loc4_]),param1,_loc3_);
               _loc3_ += _loc2_;
               _loc6_++;
            }
            this.totalBallMove(int(this.mcBallPlayArr[_loc4_]),param1,_loc3_);
            _loc4_++;
         }
      }
      
      public function totalBallMove(param1:int, param2:Point, param3:Number) : void
      {
         var curStarp:Point;
         var mc:UISkin;
         var lastTime:Number;
         var curEndP:Point;
         var t:uint = 0;
         var startP:Point = null;
         var ballType:int = param1;
         var endP:Point = param2;
         var playTime:Number = param3;
         ++this.ballIndexKey;
         t = this.ballIndexKey;
         switch(ballType)
         {
            case 1:
               startP = Point(this.sixSpXYArr[0]);
               break;
            case 2:
               startP = Point(this.sixSpXYArr[1]);
               break;
            case 3:
               startP = Point(this.sixSpXYArr[2]);
               break;
            case 4:
               startP = Point(this.sixSpXYArr[3]);
               break;
            case 5:
               startP = Point(this.sixSpXYArr[4]);
               break;
            case 6:
               startP = Point(this.sixSpXYArr[5]);
         }
         curStarp = new Point();
         curStarp.x = startP.x + 130;
         curStarp.y = startP.y - 110;
         mc = UIManager.getUISkin("elementRing" + ballType);
         mc.x = curStarp.x + 25;
         mc.y = curStarp.y;
         this.addChild(mc);
         lastTime = 0.3;
         lastTime = playTime + Math.random() * 0.5;
         curEndP = this.globalToLocal(endP);
         this.ballCollect[this.ballIndexKey] = TweenLite.to(mc,lastTime,{
            "x":curEndP.x,
            "y":curEndP.y,
            "onComplete":function onComplete():void
            {
               var _loc1_:* = ballCollect[t];
               if(_loc1_)
               {
                  if(_loc1_.target)
                  {
                     DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                  }
                  _loc1_.kill();
               }
               delete ballCollect[t];
            }
         });
      }
      
      private function ringMove(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:Point = null;
         if(param3 == 0 || param3 > 6)
         {
            param3 = 3;
         }
         var _loc5_:Point = new Point(param1,param2);
         this.playAnimation(_loc5_,this.endPointFinal,param3);
      }
      
      private function moveHandler(param1:MouseEvent) : void
      {
         this.mouseIconMC.x = mouseX;
         this.mouseIconMC.y = mouseY;
         if(param1.target is Sprite)
         {
            if(!(param1.target is Piece))
            {
               this.isShowMouse = true;
            }
         }
      }
      
      private function overHandler(param1:MouseEvent) : void
      {
         if(this.firstPiece == null)
         {
            this.isShowMouse = true;
            return;
         }
         var _loc2_:Piece = Piece(param1.currentTarget);
         if(this.firstPiece == _loc2_)
         {
            Mouse.show();
            this.isShowMouse = true;
            this.mouseIconMC.visible = false;
            return;
         }
         if(this.firstPiece.row == _loc2_.row && Math.abs(this.firstPiece.col - _loc2_.col) == 1)
         {
            Mouse.hide();
            this.mouseIconMC.visible = true;
            this.isShowMouse = false;
         }
         else if(this.firstPiece.col == _loc2_.col && Math.abs(this.firstPiece.row - _loc2_.row) == 1)
         {
            Mouse.hide();
            this.mouseIconMC.visible = true;
            this.isShowMouse = false;
         }
         else
         {
            Mouse.show();
            this.mouseIconMC.visible = false;
            this.isShowMouse = true;
         }
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         if(this.firstPiece == null)
         {
            return;
         }
         Mouse.show();
         this.mouseIconMC.visible = false;
      }
      
      public function clickPiece(param1:MouseEvent) : void
      {
         if(!this.ballCanMoveBoolen)
         {
            return;
         }
         if(this.isInFirstGuildBoolen)
         {
            return;
         }
         if(this.leftPlayNum == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.stepNum == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:Piece = Piece(param1.currentTarget);
         if(this.firstPiece == null)
         {
            if(_loc2_.selectType == 1)
            {
               this.firstPiece = _loc2_;
            }
         }
         else if(this.firstPiece == _loc2_)
         {
            this.firstPiece = _loc2_;
         }
         else
         {
            this.secondPiece = _loc2_;
            if(this.firstPiece.row == _loc2_.row && Math.abs(this.firstPiece.col - _loc2_.col) == 1)
            {
               this.clickShowGuildTipsB = this.addNewGuildB;
               this.removeNewGuildIcon();
               AppFacade.instance.sendNotification(NoticeConst.TO_MOVE_MATCH_BALL,{
                  "fir":this.firstPiece,
                  "sec":this.secondPiece
               });
            }
            else if(this.firstPiece.col == _loc2_.col && Math.abs(this.firstPiece.row - _loc2_.row) == 1)
            {
               this.clickShowGuildTipsB = this.addNewGuildB;
               this.removeNewGuildIcon();
               AppFacade.instance.sendNotification(NoticeConst.TO_MOVE_MATCH_BALL,{
                  "fir":this.firstPiece,
                  "sec":this.secondPiece
               });
            }
         }
      }
      
      public function makeSwap(param1:Piece, param2:Piece) : void
      {
         this.swapPieces(param1,param2);
         this.isSwapping = true;
      }
      
      public function swapPieces(param1:Piece, param2:Piece) : void
      {
         var _loc3_:uint = uint(param1.col);
         var _loc4_:uint = uint(param1.row);
         param1.col = param2.col;
         param1.row = param2.row;
         param2.col = _loc3_;
         param2.row = _loc4_;
         this.grid[param1.col][param1.row] = param1;
         this.grid[param2.col][param2.row] = param2;
         this.firstPiece = param1;
      }
      
      public function movePieces(param1:Event) : void
      {
         var _loc4_:int = 0;
         if(this.isShowMouse)
         {
            Mouse.show();
         }
         else
         {
            Mouse.hide();
            this.mouseIconMC.x = mouseX;
            this.mouseIconMC.y = mouseY;
         }
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         while(_loc3_ < this.colMAX)
         {
            _loc4_ = 0;
            while(_loc4_ < this.rowMAX)
            {
               if(this.grid[_loc3_][_loc4_] != null)
               {
                  if(this.grid[_loc3_][_loc4_].y < this.grid[_loc3_][_loc4_].row * spacing + offsetY)
                  {
                     this.grid[_loc3_][_loc4_].y += 25;
                     _loc2_ = true;
                  }
                  else if(this.grid[_loc3_][_loc4_].y > this.grid[_loc3_][_loc4_].row * spacing + offsetY)
                  {
                     this.grid[_loc3_][_loc4_].y -= 25;
                     _loc2_ = true;
                  }
                  else if(this.grid[_loc3_][_loc4_].x < this.grid[_loc3_][_loc4_].col * spacing + offsetX)
                  {
                     this.grid[_loc3_][_loc4_].x += 25;
                     _loc2_ = true;
                  }
                  else if(this.grid[_loc3_][_loc4_].x > this.grid[_loc3_][_loc4_].col * spacing + offsetX)
                  {
                     this.grid[_loc3_][_loc4_].x -= 25;
                     _loc2_ = true;
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
         if(this.isDropping && !_loc2_)
         {
            this.isDropping = false;
            this.begainMatrixArrValue();
         }
         else if(this.isSwapping && !_loc2_)
         {
            this.isSwapping = false;
         }
         if(this.batchBurnMCPlayB)
         {
            ++this.batchBurnCD;
            if(this.batchBurnCD >= 20)
            {
               this.refreshGrid();
               this.batchBurnMCPlayB = false;
               this.batchBurnCD = 0;
               AppFacade.instance.sendNotification(NoticeConst.ELEMENT_CHANGEBTN_CLICK);
            }
         }
         if(this.secondPieceAddB)
         {
            ++this.secondPieceAddCD;
            if(this.secondPieceAddCD >= 150)
            {
               this.removeNewGuildIcon();
               this.addNewGuildIcon(this.secondPieceXY,Globalization.getString("elementSys.28"),7);
               this.secondPieceAddB = false;
               this.isInFirstGuildBoolen = false;
            }
         }
      }
      
      public function findAndRemoveMatches() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Piece = null;
         var _loc8_:PointBurst = null;
         this.matchesCompArr = [];
         var _loc1_:Array = this.transNumArr();
         this.matchesCompArr = _loc1_;
         if(_loc1_.length > 1)
         {
            this.mcIndex = 0;
            this.matchesCompArr = _loc1_;
            this.turnPlayBurnMc();
         }
         else
         {
            this.comboCount += 1;
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc3_ = (_loc1_[_loc2_].length - 1) * 50;
               this.ringMove(_loc1_[_loc2_][1].x,_loc1_[_loc2_][1].y,_loc1_[_loc2_][1].type);
               this.addArrNum(_loc1_[_loc2_][1].type);
               _loc4_ = int(this.matchesCompArr[_loc2_][1].type);
               _loc5_ = int(this.matchesCompArr[_loc2_].length);
               this.palyComboMC(_loc1_[_loc2_][1].x,_loc1_[_loc2_][1].y);
               _loc6_ = 0;
               while(_loc6_ < _loc1_[_loc2_].length)
               {
                  if(this.gameSprite.contains(_loc1_[_loc2_][_loc6_]))
                  {
                     _loc7_ = Piece(_loc1_[_loc2_][_loc6_]);
                     _loc8_ = new PointBurst(this,_loc3_,_loc1_[_loc2_][_loc6_].x + 50,_loc1_[_loc2_][_loc6_].y + 50,_loc1_[_loc2_][_loc6_].type);
                     this.gameSprite.removeChild(_loc1_[_loc2_][_loc6_]);
                     this.grid[_loc1_[_loc2_][_loc6_].col][_loc1_[_loc2_][_loc6_].row] = null;
                     this.affectAbove(_loc1_[_loc2_][_loc6_]);
                  }
                  _loc6_++;
               }
               _loc2_++;
            }
         }
      }
      
      private function addArrNum(param1:int) : void
      {
         var _loc2_:int = this.mcBallPlayArr.indexOf(param1);
         if(_loc2_ == -1)
         {
            this.mcBallPlayArr.push(param1);
         }
      }
      
      private function transNumArr() : Array
      {
         var sortcurArr:Function;
         var curObj:Object = null;
         var curArr:Array = null;
         var idIndex:String = null;
         var arrId:Array = null;
         var reArr:Array = [];
         var i:int = 0;
         while(i < this.clearStonesArr.length)
         {
            sortcurArr = function(param1:Piece, param2:Piece):Number
            {
               var _loc3_:int = param1.col;
               var _loc4_:int = param1.row;
               var _loc5_:int = param2.col;
               var _loc6_:int = param2.row;
               if(_loc3_ == _loc5_)
               {
                  if(_loc4_ > _loc6_)
                  {
                     return 1;
                  }
                  if(_loc4_ < _loc6_)
                  {
                     return -1;
                  }
                  return 0;
               }
               if(_loc3_ > _loc5_)
               {
                  return 1;
               }
               if(_loc3_ < _loc5_)
               {
                  return -1;
               }
               return 0;
            };
            curObj = this.clearStonesArr[i];
            curArr = [];
            for(idIndex in this.clearStonesArr[i])
            {
               arrId = idIndex.split(",");
               curArr.push(this.grid[arrId[0]][arrId[1]]);
            }
            curArr.sort(sortcurArr);
            reArr.push(curArr);
            i++;
         }
         return reArr;
      }
      
      private function turnPlayBurnMc() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Piece = null;
         var _loc5_:PointBurst = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(this.matchesCompArr[this.mcIndex])
         {
            this.comboCount += 1;
            this.ringMove(this.matchesCompArr[this.mcIndex][1].x,this.matchesCompArr[this.mcIndex][1].y,this.matchesCompArr[this.mcIndex][1].type);
            this.addArrNum(this.matchesCompArr[this.mcIndex][1].type);
            _loc1_ = int(this.matchesCompArr[this.mcIndex][1].type);
            _loc2_ = int(this.matchesCompArr[this.mcIndex].length);
            this.palyComboMC(this.matchesCompArr[this.mcIndex][1].x,this.matchesCompArr[this.mcIndex][1].y);
            _loc3_ = 0;
            while(_loc3_ < this.matchesCompArr[this.mcIndex].length)
            {
               if(this.gameSprite == null)
               {
                  return;
               }
               if(this.gameSprite.contains(this.matchesCompArr[this.mcIndex][_loc3_]))
               {
                  _loc4_ = Piece(this.matchesCompArr[this.mcIndex][_loc3_]);
                  _loc5_ = new PointBurst(this,0,this.matchesCompArr[this.mcIndex][_loc3_].x + 50,this.matchesCompArr[this.mcIndex][_loc3_].y + 50,this.matchesCompArr[this.mcIndex][_loc3_].type);
                  this.gameSprite.removeChild(this.matchesCompArr[this.mcIndex][_loc3_]);
                  this.grid[this.matchesCompArr[this.mcIndex][_loc3_].col][this.matchesCompArr[this.mcIndex][_loc3_].row] = null;
               }
               _loc3_++;
            }
         }
         else
         {
            if(this.matchesCompArr.length == 0)
            {
               return;
            }
            if(this.matchesCompArr.length != 1)
            {
               --this.mcIndex;
               _loc6_ = 0;
               while(_loc6_ <= this.mcIndex)
               {
                  _loc7_ = 0;
                  while(_loc7_ < this.matchesCompArr[_loc6_].length)
                  {
                     this.affectAbove(this.matchesCompArr[_loc6_][_loc7_]);
                     _loc7_++;
                  }
                  _loc6_++;
               }
            }
            this.addNewPieces(this.elementObj);
         }
      }
      
      private function palyComboMC(param1:int, param2:int) : void
      {
         var strLen:int;
         var i:int;
         var comboMC:MovieClip = null;
         var curNum:String = null;
         var xPos:int = param1;
         var yPos:int = param2;
         var addMC:Function = function(param1:int, param2:String):void
         {
            var curNumMC:MovieClip = null;
            var pIndex:int = param1;
            var num:String = param2;
            curNumMC = AssetManager.getMc("comboMC" + num);
            curNumMC.x = comboMC.x + 40 + pIndex * 10;
            curNumMC.y = comboMC.y;
            addChild(curNumMC);
            curNumMC.addEventListener("over",function overHandler(param1:Event):void
            {
               curNumMC.stop();
               if(Boolean(curNumMC) && Boolean(curNumMC.parent))
               {
                  curNumMC.parent.removeChild(curNumMC);
               }
            });
         };
         var curComboNum:int = this.comboCount;
         if(curComboNum <= 0 || curComboNum == 1)
         {
            return;
         }
         comboMC = AssetManager.getMc("comboMC");
         comboMC.x = xPos + 25;
         comboMC.y = yPos + 45;
         comboMC.addEventListener("over",function overHandler(param1:Event):void
         {
            comboMC.stop();
            if(Boolean(comboMC) && Boolean(comboMC.parent))
            {
               comboMC.parent.removeChild(comboMC);
            }
         });
         addChild(comboMC);
         strLen = String(curComboNum).length;
         i = 0;
         while(i < strLen)
         {
            curNum = String(curComboNum).charAt(i);
            addMC(i,curNum);
            i++;
         }
      }
      
      public function lookForMatches() : Array
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc1_:Array = new Array();
         var _loc2_:int = 0;
         while(_loc2_ < this.rowMAX)
         {
            _loc3_ = 0;
            while(_loc3_ < this.colMAX)
            {
               _loc4_ = this.getMatchHoriz(_loc3_,_loc2_);
               if(_loc4_.length > 2)
               {
                  _loc1_.push(_loc4_);
                  _loc3_ += _loc4_.length - 1;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < this.colMAX)
         {
            _loc2_ = 0;
            while(_loc2_ < this.rowMAX)
            {
               _loc4_ = this.getMatchVert(_loc3_,_loc2_);
               if(_loc4_.length > 2)
               {
                  _loc1_.push(_loc4_);
                  _loc2_ += _loc4_.length - 1;
               }
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getMatchHoriz(param1:int, param2:int) : Array
      {
         var _loc3_:Array = new Array(this.grid[param1][param2]);
         var _loc4_:int = 1;
         while(param1 + _loc4_ < this.colMAX)
         {
            if(this.grid[param1][param2].type != this.grid[param1 + _loc4_][param2].type)
            {
               return _loc3_;
            }
            _loc3_.push(this.grid[param1 + _loc4_][param2]);
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getMatchVert(param1:int, param2:int) : Array
      {
         var _loc3_:Array = new Array(this.grid[param1][param2]);
         var _loc4_:int = 1;
         while(param2 + _loc4_ < this.rowMAX)
         {
            if(this.grid[param1][param2].type != this.grid[param1][param2 + _loc4_].type)
            {
               return _loc3_;
            }
            _loc3_.push(this.grid[param1][param2 + _loc4_]);
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function affectAbove(param1:Piece) : void
      {
         var _loc2_:* = int(param1.row - 1);
         while(_loc2_ >= 0)
         {
            if(this.grid == null)
            {
               return;
            }
            if(this.grid[param1.col][_loc2_] != null)
            {
               ++this.grid[param1.col][_loc2_].row;
               this.grid[param1.col][_loc2_ + 1] = this.grid[param1.col][_loc2_];
               this.grid[param1.col][_loc2_] = null;
            }
            _loc2_--;
         }
      }
      
      public function addNewPieces(param1:Object) : void
      {
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:Piece = null;
         this.elementObj = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.colMAX)
         {
            _loc3_ = 0;
            _loc4_ = int(this.rowMAX - 1);
            while(_loc4_ >= 0)
            {
               if(this.grid == null)
               {
                  return;
               }
               if(this.grid[_loc2_][_loc4_] == null)
               {
                  _loc5_ = this.addPiece(_loc2_,_loc4_);
                  _loc5_.y = offsetY - spacing - spacing * _loc3_++;
                  this.isDropping = true;
               }
               _loc4_--;
            }
            _loc2_++;
         }
      }
      
      public function lookForPossibles() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         while(_loc1_ < this.colMAX)
         {
            _loc2_ = 0;
            while(_loc2_ < this.rowMAX)
            {
               if(this.matchPattern(_loc1_,_loc2_,[[1,0]],[[-2,0],[-1,-1],[-1,1],[2,-1],[2,1],[3,0]]))
               {
                  return true;
               }
               if(this.matchPattern(_loc1_,_loc2_,[[2,0]],[[1,-1],[1,1]]))
               {
                  return true;
               }
               if(this.matchPattern(_loc1_,_loc2_,[[0,1]],[[0,-2],[-1,-1],[1,-1],[-1,2],[1,2],[0,3]]))
               {
                  return true;
               }
               if(this.matchPattern(_loc1_,_loc2_,[[0,2]],[[-1,1],[1,1]]))
               {
                  return true;
               }
               _loc2_++;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function matchPattern(param1:uint, param2:uint, param3:Array, param4:Array) : Boolean
      {
         var _loc5_:int = int(this.grid[param1][param2].type);
         var _loc6_:int = 0;
         while(_loc6_ < param3.length)
         {
            if(!this.matchType(param1 + param3[_loc6_][0],param2 + param3[_loc6_][1],_loc5_))
            {
               return false;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < param4.length)
         {
            if(this.matchType(param1 + param4[_loc6_][0],param2 + param4[_loc6_][1],_loc5_))
            {
               return true;
            }
            _loc6_++;
         }
         return false;
      }
      
      public function matchType(param1:int, param2:int, param3:int) : Boolean
      {
         if(param1 < 0 || param1 > int(this.colMAX - 1) || param2 < 0 || param2 > int(this.rowMAX - 1))
         {
            return false;
         }
         return this.grid[param1][param2].type == param3;
      }
      
      public function addScore(param1:int) : void
      {
         this.gameScore += param1;
      }
      
      public function endGame() : void
      {
      }
      
      public function cleanUp() : void
      {
         this.grid = null;
         if(Boolean(this.gameSprite) && Boolean(this.gameSprite.parent))
         {
            this.gameSprite.parent.removeChild(this.gameSprite);
         }
         this.gameSprite = null;
         Core.stg.removeEventListener(MouseEvent.MOUSE_MOVE,this.moveHandler);
         removeEventListener(Event.ENTER_FRAME,this.movePieces);
      }
   }
}

