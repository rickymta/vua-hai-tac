package allBlue.command
{
   import allBlue.proxy.MaterialProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AllBlueCommand extends SimpleCommand
   {
      
      public function AllBlueCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:MaterialProxy = facade.retrieveProxy(MaterialProxy.NAME) as MaterialProxy;
         _loc2_.handlerNotice(param1.getName(),param1.getBody());
      }
   }
}

