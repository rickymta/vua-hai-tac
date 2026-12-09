package splitEquip.commands
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import splitEquip.proxy.SplitEquipProxy;
   
   public class GetExchangeItemInfoCommand extends SimpleCommand
   {
      
      public function GetExchangeItemInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SplitEquipProxy = facade.retrieveProxy(SplitEquipProxy.NAME) as SplitEquipProxy;
         _loc2_.getExchangeItemInfo();
      }
   }
}

