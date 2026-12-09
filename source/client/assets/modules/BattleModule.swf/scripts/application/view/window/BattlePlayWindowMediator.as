package application.view.window
{
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public final class BattlePlayWindowMediator extends Mediator implements IMediator
   {
      
      public static const NAME:String = "BattlePlayWindowMediator";
      
      public function BattlePlayWindowMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
   }
}

