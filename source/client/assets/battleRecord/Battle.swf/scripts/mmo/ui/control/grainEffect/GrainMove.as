package mmo.ui.control.grainEffect
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import mmo.Core;
   import mmo.ui.control.grainEffect.grain.AGrain;
   import mmo.ui.control.grainEffect.grain.Gravity;
   import mmo.ui.control.grainEffect.grain.RadiateGrain;
   
   public class GrainMove extends Sprite
   {
      
      public static const PLAY_COMPLETE:String = "playComplete";
      
      public static const TICK_RATE:int = 30;
      
      private var timer:Timer;
      
      private var smallBallContainer:Sprite;
      
      private var bigBallContainer:Sprite;
      
      private var gSourcePoint:Point = new Point();
      
      private var block:Sprite = new Sprite();
      
      private var _direction:int = 0;
      
      private var _grainName:String = "";
      
      private var _scale:Number;
      
      public function GrainMove(param1:int, param2:String = "grainYellow", param3:Number = 0.7)
      {
         super();
         this._direction = param1;
         this._grainName = param2;
         this.smallBallContainer = new Sprite();
         this.bigBallContainer = new Sprite();
         this._scale = param3;
         this.block.graphics.beginFill(65280,0);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1 == 0)
         {
            _loc4_ = Core.stgW;
            _loc5_ = 12;
         }
         else if(param1 == 1)
         {
            _loc4_ = 12;
            _loc5_ = Core.stgH;
         }
         this.block.graphics.drawRect(0,0,_loc4_,_loc5_);
         this.block.graphics.endFill();
      }
      
      public function setGrain(param1:Point, param2:Point, param3:int = 12, param4:int = 14, param5:int = 2, param6:int = 0, param7:int = 0, param8:int = 30) : void
      {
         var _loc9_:RadiateGrain = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         this.timer = this.timer || new Timer(param8);
         this.timer.start();
         Core.topView.addChild(this.bigBallContainer);
         Core.topView.addChild(this.smallBallContainer);
         Core.topView.addChild(this.block);
         if(this._direction == 0)
         {
            this.block.x = 0;
            this.block.y = param2.y;
         }
         else if(this._direction == 1)
         {
            this.block.x = param2.x - 10;
            this.block.y = 0;
         }
         this.gSourcePoint.x = param2.x;
         this.gSourcePoint.y = param2.y;
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimer);
         var _loc12_:uint = 0;
         while(_loc12_ < param3)
         {
            _loc10_ = param1.x + Math.random() * param6;
            _loc11_ = param1.y - Math.random() * param7;
            _loc9_ = new RadiateGrain(0.7,this.getGM(_loc10_,_loc11_),param4,Math.random() * Math.PI * 2,param5,this._grainName,this._scale);
            _loc9_.x = _loc10_;
            _loc9_.y = _loc11_;
            this.bigBallContainer.addChild(_loc9_);
            _loc12_++;
         }
      }
      
      private function getGM(param1:Number, param2:Number) : Gravity
      {
         var _loc3_:Number = Math.atan((this.gSourcePoint.y - param2) / (this.gSourcePoint.x - param1));
         if(this.gSourcePoint.x - param1 == 0)
         {
            _loc3_ = Math.PI / 2;
         }
         var _loc4_:Number = this.getQuadrant(this.gSourcePoint.x - param1,this.gSourcePoint.y - param2);
         return new Gravity(_loc4_,_loc3_);
      }
      
      private function getQuadrant(param1:Number, param2:Number) : int
      {
         if(param1 > 0 && param2 > 0)
         {
            return 1;
         }
         if(param1 > 0 && param2 < 0)
         {
            return 4;
         }
         if(param1 < 0 && param2 > 0)
         {
            return 2;
         }
         if(param1 < 0 && param2 < 0)
         {
            return 3;
         }
         if(param1 > 0 && param2 == 0)
         {
            return 11;
         }
         if(param1 < 0 && param2 == 0)
         {
            return 33;
         }
         if(param1 == 0 && param2 < 0)
         {
            return 44;
         }
         if(param1 == 0 && param2 > 0)
         {
            return 22;
         }
         return 0;
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         var _loc2_:RadiateGrain = null;
         var _loc3_:AGrain = null;
         var _loc4_:uint = 0;
         while(_loc4_ < this.smallBallContainer.numChildren)
         {
            _loc3_ = this.smallBallContainer.getChildAt(_loc4_) as AGrain;
            _loc3_.move();
            if(_loc3_.alpha == 0)
            {
               this.smallBallContainer.removeChild(_loc3_);
               _loc3_ = null;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.bigBallContainer.numChildren)
         {
            _loc2_ = this.bigBallContainer.getChildAt(_loc4_) as RadiateGrain;
            _loc2_.move();
            _loc2_.gm = this.getGM(_loc2_.x,_loc2_.y);
            _loc3_ = _loc2_.shot(this._grainName) as AGrain;
            if(_loc2_.hitTestObject(this.block))
            {
               this.bigBallContainer.removeChild(_loc2_);
               _loc2_ = null;
            }
            if(_loc3_)
            {
               this.smallBallContainer.addChild(_loc3_);
            }
            _loc4_++;
         }
         if(this.bigBallContainer.numChildren == 0 && this.smallBallContainer.numChildren == 0)
         {
            this.timer.removeEventListener(TimerEvent.TIMER,this.onTimer);
            this.timer.reset();
            Core.topView && Core.topView.removeChild(this.bigBallContainer);
            Core.topView && Core.topView.removeChild(this.smallBallContainer);
            Core.topView && Core.topView.removeChild(this.block);
            this.dispatchEvent(new Event(GrainMove.PLAY_COMPLETE));
         }
      }
   }
}

