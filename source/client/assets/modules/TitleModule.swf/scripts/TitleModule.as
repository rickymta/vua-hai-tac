package
{
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   
   [SWF(width="1000",height="500",backgroundColor="#ffffff",frameRate="30")]
   public class TitleModule extends UISprite implements IModule
   {
      
      public function TitleModule()
      {
         super();
      }
      
      public function init() : void
      {
      }
   }
}

