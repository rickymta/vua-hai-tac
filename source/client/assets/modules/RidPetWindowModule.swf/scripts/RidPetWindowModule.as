package
{
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class RidPetWindowModule extends UISprite implements IModule
   {
      
      public function RidPetWindowModule()
      {
         super();
      }
      
      public function init() : void
      {
      }
      
      override public function dispose() : void
      {
      }
   }
}

