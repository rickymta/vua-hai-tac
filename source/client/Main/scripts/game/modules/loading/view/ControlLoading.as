package game.modules.loading.view
{
   import game.modules.loading.mediator.ControlLoadingMediator;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class ControlLoading extends UISprite
   {
      
      public function ControlLoading()
      {
         super();
         AppFacade.instance.registerMediator(new ControlLoadingMediator(this));
      }
      
      public function start() : void
      {
         if(Core.controlLoading.parent == null)
         {
            Core.loadingView.visible = true;
            Core.loadingView.addChild(Core.controlLoading);
            Core.controlLoading.x = (Core.stgW - Core.controlLoading.width) / 2;
            Core.controlLoading.y = (Core.stgH - Core.controlLoading.height) / 2;
         }
         this.setLoadingProgress(0,Globalization.getString("loading.1"));
      }
      
      public function setLoadingProgress(param1:int, param2:String) : void
      {
         Core.controlLoading.setLoadingProgress(param1,param2);
      }
      
      public function loaded() : void
      {
         if(Core.controlLoading.parent != null)
         {
            Core.loadingView.removeChild(Core.controlLoading);
            Core.loadingView.visible = false;
         }
      }
      
      public function setContext(param1:Array) : void
      {
         this.setLoadingProgress(param1[0],param1[1]);
      }
   }
}

