package game.modules.vassal.commands
{
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ConquerCommand extends SimpleCommand
   {
      
      public function ConquerCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ConquerVassalProxy = ConquerVassalProxy(facade.retrieveProxy(ConquerVassalProxy.NAME));
         _loc2_.conquer(int(param1.getBody()));
      }
   }
}

