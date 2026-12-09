package application.view.battleResult
{
   import application.model.BattleDataProxy;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISprite;
   import sourceManager.SourceManager;
   
   public class BattleResultScoreAnimation extends UISprite
   {
      
      private var animation:MovieClip;
      
      private var level:String;
      
      private var delayFrame:uint = 3;
      
      private var delay:uint = 0;
      
      public function BattleResultScoreAnimation(param1:String = "sss")
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function show(param1:String = "sss") : void
      {
         var _loc2_:BattleDataProxy = null;
         this.delay = 0;
         if(Boolean(this.level) && this.level != "")
         {
            this.level = param1;
         }
         else
         {
            _loc2_ = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
            if(Boolean(_loc2_) && Boolean(_loc2_.gameResult))
            {
               this.level = _loc2_.gameResult.appraisal;
            }
         }
         this.addEventListener(Event.ENTER_FRAME,this.onEnter);
      }
      
      protected function onEnter(param1:Event) : void
      {
         ++this.delay;
         if(this.delay == this.delayFrame)
         {
            this.removeEventListener(Event.ENTER_FRAME,this.onEnter);
            this.addUI();
         }
      }
      
      private function addUI() : void
      {
         var _loc1_:String = null;
         if(!this.level)
         {
            _loc1_ = "battle_sss";
         }
         else
         {
            _loc1_ = "battle_" + this.level.toLowerCase();
         }
         this.animation = SourceManager.instance.getMovieClipAnimation(_loc1_,true);
         this.animation.stop();
         if(this.animation)
         {
            this.addChild(this.animation);
         }
         this.animation.addFrameScript(this.animation.totalFrames - 1,this.onAnmationEnd);
         this.animation.gotoAndPlay(2);
      }
      
      private function removeUI() : void
      {
      }
      
      private function onAnmationEnd() : void
      {
         if(this.animation)
         {
            this.animation.stop();
            this.animation.addFrameScript(this.animation.totalFrames - 1,null);
         }
      }
   }
}

