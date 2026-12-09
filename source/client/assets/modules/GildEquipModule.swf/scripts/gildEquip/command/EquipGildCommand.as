package gildEquip.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EquipGildCommand extends SimpleCommand
   {
      
      public function EquipGildCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:EquipGildProxy = facade.retrieveProxy(EquipGildProxy.NAME) as EquipGildProxy;
         _loc2_.gildEquip(int(param1.getBody()));
      }
   }
}

