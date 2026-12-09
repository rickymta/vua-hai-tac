package game.modules.loading.view
{
   import game.mvc.module.ModuleManager;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class LoadingPanel extends UISprite
   {
      
      private static var _instance:LoadingPanel;
      
      public var count:int = 0;
      
      public function LoadingPanel(param1:PrivateClass)
      {
         super();
         ModuleManager.instance.addEventListener(ModuleEvent.moduleLoaded,this.loadComplete);
         ModuleManager.instance.addEventListener(ModuleEvent.moduleLoadError,this.loadComplete);
         ModuleManager.instance.addEventListener(ModuleEvent.moduleLoadProgress,this.loadingProgress);
         ModuleManager.instance.addEventListener(ModuleEvent.moduleStartLoad,this.startLoad);
      }
      
      public static function getInstance() : LoadingPanel
      {
         return _instance = _instance || new LoadingPanel(new PrivateClass());
      }
      
      private function startLoad(param1:ModuleEvent) : void
      {
         this.start();
      }
      
      private function start() : void
      {
         this.count += 1;
         if(Core.loadingPanel.parent == null)
         {
            Core.loadingView.visible = true;
            Core.loadingView.addChild(Core.loadingPanel);
            Core.loadingPanel.x = (Core.stgW - Core.loadingPanel.width) / 2;
            Core.loadingPanel.y = (Core.stgH - Core.loadingPanel.height) / 2;
         }
         this.setLoadingProgress(0,Globalization.getString("loading.1"));
      }
      
      private function loadingProgress(param1:ModuleEvent) : void
      {
         this.setLoadingProgress(int(param1.data.pro),Globalization.getString("loading.1"));
      }
      
      private function setLoadingProgress(param1:int, param2:String) : void
      {
         Core.loadingPanel.setLoadingProgress(param1,param2);
      }
      
      private function loaded() : void
      {
         --this.count;
         if(this.count == 0 && Core.loadingPanel.parent != null)
         {
            Core.loadingView.visible = false;
            Core.loadingView.removeChild(Core.loadingPanel);
         }
      }
      
      private function loadComplete(param1:ModuleEvent) : void
      {
         this.loaded();
      }
   }
}

class PrivateClass
{
   
   public function PrivateClass()
   {
      super();
   }
}
