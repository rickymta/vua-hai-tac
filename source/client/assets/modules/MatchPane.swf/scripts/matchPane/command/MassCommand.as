package matchPane.command
{
   import matchPane.proxy.MassProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MassCommand extends SimpleCommand
   {
      
      public function MassCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:MassProxy = facade.retrieveProxy(MassProxy.NAME) as MassProxy;
         _loc2_.getInfo();
      }
   }
}

