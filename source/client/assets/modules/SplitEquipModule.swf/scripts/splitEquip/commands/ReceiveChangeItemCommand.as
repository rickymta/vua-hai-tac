package splitEquip.commands
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import splitEquip.proxy.SplitEquipProxy;
   
   public class ReceiveChangeItemCommand extends SimpleCommand
   {
      
      public function ReceiveChangeItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SplitEquipProxy = facade.retrieveProxy(SplitEquipProxy.NAME) as SplitEquipProxy;
         _loc2_.receive();
      }
   }
}

