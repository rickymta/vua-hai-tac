package application.view.window
{
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   
   public class AbstractWindow extends UISprite implements IModule
   {
      
      public function AbstractWindow()
      {
         super();
         this.isLive = false;
      }
      
      public function init() : void
      {
      }
      
      public function show() : void
      {
      }
      
      public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function getClass() : Object
      {
         return null;
      }
   }
}

