package game.modules.loading.view
{
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import game.modules.loading.mediator.LoadingWindowMediator;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class LoadingWindow extends UISprite
   {
      
      private var lastByte:int = 0;
      
      private var currentByte:int = 0;
      
      private var lbs:String = "";
      
      private var text:String = "";
      
      private var sprit1:Sprite;
      
      public function LoadingWindow()
      {
         super();
         this.sprit1 = new Sprite();
         AppFacade.instance.registerMediator(new LoadingWindowMediator(this));
      }
      
      private function removeTimer() : void
      {
         this.lastByte = 0;
         this.currentByte = 0;
         this.lbs = "";
         this.text = "";
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         this.currentByte = Core.dataLib.nowBytes;
         this.lbs = Core.dataLib.proPercent + "% " + (this.currentByte - this.lastByte >> 0) / 100 + "kb/s";
         this.lastByte = this.currentByte;
      }
      
      public function start() : void
      {
         var _loc1_:XML = Core.tipsXml;
         if(_loc1_ != null)
         {
            Core.loadingScene.tip = Core.tipsXml.tips[Math.random() * Core.tipsXml.children().length() >> 0].@text;
         }
         Core.loadingScene.render(Globalization.getString("loading.1") + "  " + this.lbs,Core.dataLib.proPercent);
         Core.popContainer.addChild(this.sprit1);
         this.sprit1.graphics.clear();
         this.sprit1.graphics.beginFill(0,1);
         this.sprit1.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         this.sprit1.graphics.endFill();
         Core.loadingScene.x = (Core.stgW - Core.loadingScene.width) / 2;
         Core.loadingScene.y = (Core.stgH - Core.loadingScene.height) / 2;
         Core.popContainer.addChild(Core.loadingScene);
      }
      
      public function loaded() : void
      {
         if(Core.loadingScene.parent != null)
         {
            Core.loadingScene.parent.removeChild(Core.loadingScene);
            if(this.sprit1.parent != null)
            {
               this.sprit1.parent.removeChild(this.sprit1);
            }
         }
         Core.loadingView.visible = false;
         this.removeTimer();
      }
      
      public function setContext(param1:Array) : void
      {
         this.text = param1[0];
         Core.loadingScene.render(param1[0] + this.lbs,param1[1]);
      }
   }
}

