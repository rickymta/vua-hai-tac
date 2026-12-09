package
{
   import flash.display.Sprite;
   import game.modules.union.proxys.UnionProxy;
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   
   [SWF(width="1000",height="500",backgroundColor="#ffffff",frameRate="30")]
   public class UnionModule extends Sprite implements IModule
   {
      
      public function UnionModule()
      {
         super();
      }
      
      public function dispose() : void
      {
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new UnionProxy());
      }
   }
}

