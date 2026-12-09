package
{
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   import partnerTrialRank.mvc.proxy.DataProxy;
   import partnerTrialRank.mvc.proxy.NetProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class PartnerTrialRankModule extends UISprite implements IModule
   {
      
      public function PartnerTrialRankModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new DataProxy());
         AppFacade.instance.registerProxy(new NetProxy());
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeProxy(DataProxy.NAME);
         AppFacade.instance.removeProxy(NetProxy.NAME);
      }
   }
}

