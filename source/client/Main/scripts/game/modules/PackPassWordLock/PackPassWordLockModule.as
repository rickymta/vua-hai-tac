package game.modules.PackPassWordLock
{
   import game.modules.PackPassWordLock.proxy.PackPassWordLockProxy;
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   
   public class PackPassWordLockModule implements IModule
   {
      
      public function PackPassWordLockModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new PackPassWordLockProxy());
      }
      
      public function dispose() : void
      {
      }
   }
}

