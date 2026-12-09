package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import happybigwheelmodule.mvc.model.HappyBigWheelProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class HappyBigWheelModule extends Sprite implements IModule
   {
      
      public function HappyBigWheelModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new HappyBigWheelProxy());
      }
      
      public function dispose() : void
      {
      }
   }
}

