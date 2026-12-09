package equipment.command
{
   import equipment.proxy.EquipmentProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EquipmentCommand extends SimpleCommand
   {
      
      public function EquipmentCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         _loc2_.handlerCommand(param1.getName(),param1.getBody());
      }
   }
}

