package game.behavior.effects
{
   import com.greensock.*;
   import com.greensock.easing.*;
   import com.greensock.plugins.*;
   import flash.display.Sprite;
   
   public class GlowBehavior extends TweenMaxBehavior
   {
      
      private var durationOn:Number;
      
      private var durationOff:Number;
      
      private var _glowMaxFilter:Object;
      
      private var _glowMinFilter:Object;
      
      public function GlowBehavior()
      {
         super();
      }
      
      override public function addBehaviorAt(param1:Object, ... rest) : void
      {
         super.addBehaviorAt.apply(null,[param1].concat(rest));
         TweenPlugin.activate([GlowFilterPlugin]);
         var _loc3_:Array = this.getArgs();
         var _loc4_:Object = new Object();
         var _loc5_:Object = new Object();
         _loc4_ = _loc3_[0];
         _loc3_[0] && (_loc4_);
         _loc5_ = _loc3_[1];
         _loc3_[1] && (_loc5_);
         this.durationOn = _loc4_.duration ? Number(_loc4_.duration) : 0.5;
         this.durationOff = _loc5_.duration ? Number(_loc5_.duration) : 0.5;
         this._glowMaxFilter = _loc4_.glowMaxFilter ? _loc4_.glowMaxFilter : new Object();
         this._glowMinFilter = _loc5_.glowMinFilter ? _loc5_.glowMinFilter : new Object();
         this._glowMaxFilter.blurX = this._glowMaxFilter.blurX ? this._glowMaxFilter.blurX : 15;
         this._glowMaxFilter.blurY = this._glowMaxFilter.blurY ? this._glowMaxFilter.blurY : 15;
         this._glowMaxFilter.strength = this._glowMaxFilter.strength ? this._glowMaxFilter.strength : 1;
         this._glowMaxFilter.quality = this._glowMaxFilter.quality ? this._glowMaxFilter.quality : 2;
         this._glowMaxFilter.alpha = this._glowMaxFilter.alpha ? this._glowMaxFilter.alpha : 1;
         this._glowMaxFilter.color = this._glowMaxFilter.color ? this._glowMaxFilter.color : 16763904;
         this._glowMinFilter.blurX = this._glowMinFilter.blurX ? this._glowMinFilter.blurX : 15;
         this._glowMinFilter.blurY = this._glowMinFilter.blurY ? this._glowMinFilter.blurY : 15;
         this._glowMinFilter.strength = this._glowMinFilter.strength ? this._glowMinFilter.strength : 1;
         this._glowMinFilter.quality = this._glowMinFilter.quality ? this._glowMinFilter.quality : 2;
         this._glowMinFilter.alpha = this._glowMinFilter.alpha ? this._glowMinFilter.alpha : 0.2;
         this._glowMinFilter.color = this._glowMinFilter.color ? this._glowMinFilter.color : 16763904;
         this.glowOn();
      }
      
      override public function removeBehavior() : void
      {
         (getTarget() as Sprite).filters = [];
         super.removeBehavior();
      }
      
      private function glowOn() : void
      {
         TweenMax.to(getTarget(),this.durationOn,{
            "onComplete":this.glowOff,
            "glowFilter":this._glowMaxFilter
         });
      }
      
      private function glowOff() : void
      {
         TweenMax.to(getTarget(),this.durationOff,{
            "onComplete":this.glowOn,
            "glowFilter":this._glowMinFilter
         });
      }
   }
}

