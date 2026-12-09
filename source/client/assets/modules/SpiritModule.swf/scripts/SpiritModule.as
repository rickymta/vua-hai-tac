package
{
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.proxy.SpiritNetProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class SpiritModule extends UISprite implements IModule
   {
      
      public function SpiritModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new SpiritDataProxy());
         AppFacade.instance.registerProxy(new SpiritNetProxy());
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeProxy(SpiritDataProxy.NAME);
         AppFacade.instance.removeProxy(SpiritNetProxy.NAME);
      }
   }
}

