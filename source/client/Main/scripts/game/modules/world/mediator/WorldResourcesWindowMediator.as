package game.modules.world.mediator
{
   import game.modules.world.view.WorldResourcesWindow;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WorldResourcesWindowMediator extends Mediator
   {
      
      public static const NAME:String = "WordResourcesWindowMediator";
      
      private var _view:WorldResourcesWindow;
      
      public function WorldResourcesWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as WorldResourcesWindow;
      }
      
      override public function onRemove() : void
      {
         this._view = null;
      }
   }
}

