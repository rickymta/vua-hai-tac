package
{
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   import pet.mvc.proxy.CabinRoomProxy;
   import pet.mvc.proxy.DeputyPetProxy;
   import pet.mvc.proxy.PetDataProxy;
   import pet.mvc.proxy.PetNetProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class PetModule extends UISprite implements IModule
   {
      
      public function PetModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new PetDataProxy());
         AppFacade.instance.registerProxy(new CabinRoomProxy());
         AppFacade.instance.registerProxy(new PetNetProxy());
         AppFacade.instance.registerProxy(new DeputyPetProxy());
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeProxy(PetDataProxy.NAME);
         AppFacade.instance.removeProxy(CabinRoomProxy.NAME);
         AppFacade.instance.removeProxy(CabinRoomProxy.NAME);
      }
   }
}

