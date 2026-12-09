package allBlue.view.component
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class FishMove extends Sprite
   {
      
      public var lastX:Number;
      
      public var lastY:Number;
      
      private var _fishMc:MovieClip;
      
      private var _isDispose:Boolean = true;
      
      private var _initX:Number;
      
      private var _initY:Number;
      
      private var _spaceX:Number;
      
      private var _spaceY:Number;
      
      public function FishMove(param1:MovieClip, param2:Number, param3:Number, param4:Number, param5:Number, param6:Boolean = true)
      {
         super();
         this._fishMc = param1;
         this._fishMc.stop();
         this._isDispose = param6;
         this._initX = param2;
         this._initY = param3;
         this._spaceX = param4;
         this._spaceY = param5;
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this._fishMc.cacheAsBitmap = true;
      }
      
      public function add() : void
      {
         this.addChild(this._fishMc);
         this._fishMc.play();
      }
      
      public function move() : void
      {
         var _loc1_:Number = this._initX + Math.random() * this._spaceX;
         var _loc2_:Number = this._initY + Math.random() * this._spaceY;
         this._fishMc.x = this.lastX;
         this._fishMc.y = this.lastY;
         if(this.lastX > _loc1_)
         {
            this._fishMc.rotation = Math.atan2(_loc2_ - this.lastY,_loc1_ - this.lastX);
            this._fishMc.scaleX = -1;
         }
         else
         {
            this._fishMc.rotation = -Math.atan2(_loc2_ - this.lastY,_loc1_ - this.lastX);
            this._fishMc.scaleX = 1;
         }
         var _loc3_:Number = Math.abs(_loc1_ - this.lastX);
         var _loc4_:Number = Math.abs(_loc2_ - this.lastY);
         var _loc5_:Number = Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
         var _loc6_:Number = Math.abs(10 * (_loc5_ / 600));
         TweenMax.to(this._fishMc,_loc6_,{
            "x":_loc1_,
            "y":_loc2_,
            "onComplete":this.move
         });
         this.lastX = _loc1_;
         this.lastY = _loc2_;
      }
      
      public function remove() : void
      {
         TweenMax.killTweensOf(this._fishMc);
         this._fishMc.stop();
         this._fishMc.parent && this._fishMc.parent.removeChild(this._fishMc);
         if(this._isDispose)
         {
            this._fishMc = null;
         }
      }
   }
}

