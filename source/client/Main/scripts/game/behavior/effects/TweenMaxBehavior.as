package game.behavior.effects
{
   import com.greensock.TweenMax;
   import game.behavior.AbstractBehabior;
   
   public class TweenMaxBehavior extends AbstractBehabior
   {
      
      public function TweenMaxBehavior()
      {
         super();
      }
      
      override public function removeBehavior() : void
      {
         TweenMax.killTweensOf(getTarget());
         super.removeBehavior();
      }
   }
}

