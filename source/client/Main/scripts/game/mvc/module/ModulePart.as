package game.mvc.module
{
   import game.mvc.module.events.ModuleEvent;
   import mmo.ui.control.UISprite;
   
   public class ModulePart extends UISprite implements IModulePart
   {
      
      private var _isLive:Boolean = true;
      
      public function ModulePart()
      {
         super();
      }
      
      override public function set isLive(param1:Boolean) : void
      {
         this._isLive = param1;
      }
      
      override public function get isLive() : Boolean
      {
         return this._isLive;
      }
      
      public function show(param1:Object) : void
      {
         this.visible = true;
         this.dispatchEvent(new ModuleEvent(param1,ModuleEvent.modulePart_Show));
      }
      
      public function get isShow() : Boolean
      {
         return this.parent;
      }
      
      public function close() : void
      {
         this.dispatchEvent(new ModuleEvent(null,ModuleEvent.modulePart_Close));
      }
      
      override public function dispose() : void
      {
         this.dispatchEvent(new ModuleEvent(null,ModuleEvent.modulePart_Dispose));
         super.dispose();
      }
   }
}

