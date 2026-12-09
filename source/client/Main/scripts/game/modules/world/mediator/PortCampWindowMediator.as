package game.modules.world.mediator
{
   import game.modules.world.view.PortCampWindow;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PortCampWindowMediator extends Mediator
   {
      
      public static const NAME:* = "PortCampWindowMediator";
      
      private var _view:PortCampWindow;
      
      public function PortCampWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
   }
}

