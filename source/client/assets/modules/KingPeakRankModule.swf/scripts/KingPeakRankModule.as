package
{
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import kingPeakRank.mvc.proxy.RankDataProxy;
   import kingPeakRank.mvc.proxy.RankNetProxy;
   import mmo.ui.control.UISprite;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class KingPeakRankModule extends UISprite implements IModule
   {
      
      public function KingPeakRankModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new RankDataProxy());
         AppFacade.instance.registerProxy(new RankNetProxy());
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeProxy(RankDataProxy.NAME);
         AppFacade.instance.removeProxy(RankNetProxy.NAME);
      }
   }
}

