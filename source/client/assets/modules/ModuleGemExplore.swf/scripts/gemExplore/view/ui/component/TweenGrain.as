package gemExplore.view.ui.component
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   
   public class TweenGrain extends EventDispatcher
   {
      
      public static const GRAIN_MOVE_COMPLETE:String = "GrainMoveComplete";
      
      private var _tweenArr:Array = [];
      
      private var _moveNum:int;
      
      public function TweenGrain()
      {
         super();
      }
      
      private function expBallComplete(param1:UISkin) : void
      {
         param1.parent && param1.parent.removeChild(param1);
         param1.dispose();
         --this._moveNum;
         if(this._moveNum <= 0)
         {
            this.dispatchEvent(new Event(GRAIN_MOVE_COMPLETE));
         }
      }
      
      public function grainMove(param1:Point, param2:Point, param3:Number) : void
      {
         var _loc5_:UISkin = null;
         this._moveNum = Math.ceil(Math.random() * 4);
         var _loc4_:int = 0;
         while(_loc4_ < this._moveNum)
         {
            _loc5_ = UIManager.getUISkin("grainYellow");
            _loc5_.x = param1.x;
            _loc5_.y = param1.y;
            TweenMax.to(_loc5_,param3,{
               "x":param2.x + Math.random() * 40,
               "y":param2.y,
               "scaleX":0.3,
               "scaleY":0.3,
               "delay":_loc4_ * 0.02,
               "onComplete":this.expBallComplete,
               "onCompleteParams":[_loc5_]
            });
            Core.topView.addChild(_loc5_);
            _loc4_++;
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:TweenMax = null;
         for each(_loc1_ in this._tweenArr)
         {
            _loc1_.kill();
            UISkin(_loc1_.target).dispose();
            _loc1_.vars = null;
            _loc1_ = null;
         }
         this._tweenArr = null;
      }
   }
}

