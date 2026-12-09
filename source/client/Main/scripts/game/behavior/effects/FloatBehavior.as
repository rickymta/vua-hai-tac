package game.behavior.effects
{
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   
   public class FloatBehavior extends TweenMaxBehavior
   {
      
      private var duration:Number = 1;
      
      private var offsetX:Number = 0;
      
      private var offsetY:Number = 10;
      
      private var maxX:Number;
      
      private var maxY:Number;
      
      private var minX:Number;
      
      private var minY:Number;
      
      private var originalX:Number;
      
      private var originalY:Number;
      
      public function FloatBehavior()
      {
         super();
      }
      
      override public function addBehaviorAt(param1:Object, ... rest) : void
      {
         super.addBehaviorAt.apply(null,[param1].concat(rest));
         var _loc3_:Array = getArgs();
         var _loc4_:Sprite = getTarget() as Sprite;
         _loc3_[0] && (this.duration = _loc3_[0]);
         _loc3_[1] && (this.offsetX = _loc3_[1]);
         _loc3_[2] && (this.offsetY = _loc3_[2]);
         this.originalX = _loc4_.x;
         this.originalY = _loc4_.y;
         this.minX = _loc4_.x - this.offsetX;
         this.minY = _loc4_.y - this.offsetY;
         this.maxX = _loc4_.x + this.offsetX;
         this.maxY = _loc4_.y + this.offsetY;
         _loc4_.x = this.minX;
         _loc4_.y = this.minY;
         this.moveMax();
      }
      
      override public function removeBehavior() : void
      {
         var _loc1_:Sprite = getTarget() as Sprite;
         _loc1_.x = this.originalX;
         _loc1_.y = this.originalY;
         super.removeBehavior();
      }
      
      private function moveMax() : void
      {
         TweenMax.to(getTarget(),this.duration,{
            "x":this.maxX,
            "y":this.maxY,
            "onComplete":this.moveMin
         });
      }
      
      private function moveMin() : void
      {
         TweenMax.to(getTarget(),this.duration,{
            "x":this.minX,
            "y":this.minY,
            "onComplete":this.moveMax
         });
      }
   }
}

