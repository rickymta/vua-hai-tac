package application.view.window
{
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public final class BattleDataConfigWindowMediator extends Mediator implements IMediator
   {
      
      public static const NAME:String = "BattleDataConfigWindowMediator";
      
      public function BattleDataConfigWindowMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
   }
}

