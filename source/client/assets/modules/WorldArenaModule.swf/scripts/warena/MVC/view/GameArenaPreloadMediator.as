package warena.MVC.view
{
   import game.mvc.AppFacade;
   import game.ui.uiloader.UIloader;
   import mmo.utils.DataLoader;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.arenaConst.ArenaConst;
   
   public class GameArenaPreloadMediator extends Mediator
   {
      
      public static const NAME:String = "GameArenaPreloadMediator";
      
      private var uiloader:UIloader;
      
      private var dataLoader:DataLoader;
      
      public function GameArenaPreloadMediator()
      {
         super(NAME);
      }
      
      public function start(param1:Boolean = true) : void
      {
         if(param1)
         {
            this.loadUI();
         }
         else
         {
            this.loadSource();
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         if(this.dataLoader)
         {
            this.dataLoader.disposeAllData();
            this.dataLoader = null;
         }
      }
      
      private function loadUI() : void
      {
         this.uiloader = new UIloader(this.onUILoadComplete);
         this.uiloader.start();
      }
      
      private function onUILoadComplete() : void
      {
         this.loadSource();
      }
      
      private function onUIloadError() : void
      {
         throw new Error("亲 ui加载失败啦");
      }
      
      private function loadSource() : void
      {
         this.dataLoader = new DataLoader();
         this.dataLoader.load(["bitmaps/arena/arena.jpg"],this.onSourceLoadComplete);
      }
      
      private function onSourceLoadComplete() : void
      {
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_ != null)
         {
            _loc1_.backgroundImg = this.dataLoader.getImg("bitmaps/arena/arena.jpg");
         }
         this.sendNotification(ArenaConst.ARENA_PRELOAD_COMPLETE);
      }
   }
}

